/* Runs many indicators over one set of prices in a single call.
 * Hand written: it uses TA-Lib's abstract API, so new functions need no change here. */
#include "erl_nif.h"
#include "util.h"
#include "ta_libc.h"
#include "funcs.h"
#include <math.h>
#include <stdint.h>
#include <string.h>

#define MAX_INPUTS 16
#define MAX_OUTPUTS 16

enum result_mode
{
    MODE_LIST,
    MODE_BINARY,
    MODE_LAST
};

typedef struct
{
    const double *data;
    double *owned; /* set when the prices had to be copied */
} series_st;

static void release(void *memory)
{
    if (memory != NULL)
        enif_free(memory);
}

static ERL_NIF_TERM fail(ErlNifEnv *env, talib_st *atoms, int call, const char *message)
{
    return enif_make_tuple3(env, atoms->atom_error, enif_make_int(env, call),
                            enif_make_string(env, message, ERL_NIF_LATIN1));
}

/* Accepts a list of numbers, or a binary of native 64-bit floats, which is read in place */
static int read_series(ErlNifEnv *env, ERL_NIF_TERM term, series_st *series, unsigned *len)
{
    ErlNifBinary bin;
    ERL_NIF_TERM head;
    unsigned i;

    if (enif_inspect_binary(env, term, &bin))
    {
        if (bin.size % sizeof(double) != 0)
            return 0;

        *len = bin.size / sizeof(double);
        if ((uintptr_t)bin.data % sizeof(double) == 0)
        {
            series->data = (const double *)bin.data;
            return 1;
        }

        series->owned = enif_alloc(bin.size);
        if (series->owned == NULL)
            return 0;
        memcpy(series->owned, bin.data, bin.size);
        series->data = series->owned;
        return 1;
    }

    if (!enif_get_list_length(env, term, len) || *len == 0)
        return 0;

    series->owned = enif_alloc(*len * sizeof(double));
    if (series->owned == NULL)
        return 0;
    series->data = series->owned;

    for (i = 0; enif_get_list_cell(env, term, &head, &term); i++)
    {
        if (!get_number(env, head, &series->owned[i]))
            return 0;
    }
    return 1;
}

static ERL_NIF_TERM make_value(ErlNifEnv *env, talib_st *atoms, int is_integer, const void *out, int i)
{
    if (is_integer)
        return enif_make_int(env, ((const int *)out)[i]);

    double value = ((const double *)out)[i];
    return isfinite(value) ? enif_make_double(env, value) : atoms->atom_nan;
}

/* `out` holds `count` values, the first of which belongs to candle `begin` */
static ERL_NIF_TERM make_output(ErlNifEnv *env, talib_st *atoms, enum result_mode mode, int is_integer,
                                const void *out, int begin, int count, int len, ERL_NIF_TERM *terms)
{
    int i;

    if (mode == MODE_LAST)
    {
        i = len - 1 - begin;
        return i >= 0 && i < count ? make_value(env, atoms, is_integer, out, i) : atoms->atom_nan;
    }

    if (mode == MODE_BINARY)
    {
        ERL_NIF_TERM result;
        double *values = (double *)enif_make_new_binary(env, len * sizeof(double), &result);
        for (i = 0; i < len; i++)
        {
            if (i < begin || i - begin >= count)
                values[i] = NAN;
            else
                values[i] = is_integer ? ((const int *)out)[i - begin] : ((const double *)out)[i - begin];
        }
        return result;
    }

    for (i = 0; i < len; i++)
    {
        terms[i] = i < begin || i - begin >= count ? atoms->atom_nan
                                                  : make_value(env, atoms, is_integer, out, i - begin);
    }
    return enif_make_list_from_array(env, terms, len);
}

static int next_series(ErlNifEnv *env, ERL_NIF_TERM *inputs, const series_st *series, unsigned total,
                       const double **data)
{
    ERL_NIF_TERM head;
    unsigned index;

    if (!enif_get_list_cell(env, *inputs, &head, inputs) || !enif_get_uint(env, head, &index) || index >= total)
        return 0;
    *data = series[index].data;
    return 1;
}

static int set_inputs(ErlNifEnv *env, const TA_FuncHandle *handle, const TA_FuncInfo *info, TA_ParamHolder *params,
                      ERL_NIF_TERM inputs, const series_st *series, unsigned total)
{
    /* The order the Elixir functions list their prices in */
    static const int flags[] = {TA_IN_PRICE_OPEN, TA_IN_PRICE_HIGH, TA_IN_PRICE_LOW,
                                TA_IN_PRICE_CLOSE, TA_IN_PRICE_VOLUME, TA_IN_PRICE_OPENINTEREST};
    unsigned i, f;

    for (i = 0; i < info->nbInput; i++)
    {
        const TA_InputParameterInfo *input;
        const double *data = NULL;

        if (TA_GetInputParameterInfo(handle, i, &input) != TA_SUCCESS)
            return 0;

        if (input->type == TA_Input_Price)
        {
            const double *price[6] = {NULL};
            for (f = 0; f < 6; f++)
            {
                if ((input->flags & flags[f]) && !next_series(env, &inputs, series, total, &price[f]))
                    return 0;
            }
            if (TA_SetInputParamPricePtr(params, i, price[0], price[1], price[2], price[3], price[4], price[5]) != TA_SUCCESS)
                return 0;
        }
        else if (input->type != TA_Input_Real || !next_series(env, &inputs, series, total, &data) ||
                 TA_SetInputParamRealPtr(params, i, data) != TA_SUCCESS)
        {
            return 0;
        }
    }
    return enif_is_empty_list(env, inputs);
}

static int set_options(ErlNifEnv *env, talib_st *atoms, const TA_FuncHandle *handle, const TA_FuncInfo *info,
                       TA_ParamHolder *params, ERL_NIF_TERM options)
{
    unsigned i;

    for (i = 0; i < info->nbOptInput; i++)
    {
        const TA_OptInputParameterInfo *option;
        ERL_NIF_TERM head;
        TA_RetCode code;

        if (TA_GetOptInputParameterInfo(handle, i, &option) != TA_SUCCESS ||
            !enif_get_list_cell(env, options, &head, &options))
            return 0;

        if (option->type == TA_OptInput_RealRange || option->type == TA_OptInput_RealList)
        {
            double value;
            if (!get_number(env, head, &value))
                return 0;
            code = TA_SetOptInputParamReal(params, i, value);
        }
        else
        {
            int value;
            if (enif_is_atom(env, head))
            {
                TA_MAType type;
                load_moving_average_type(head, atoms, &type);
                value = type;
            }
            else if (!enif_get_int(env, head, &value))
                return 0;
            code = TA_SetOptInputParamInteger(params, i, value);
        }

        if (code != TA_SUCCESS)
            return 0;
    }
    return enif_is_empty_list(env, options);
}

/* Returns 1 and the list of outputs, or 0 and a message */
static int run_call(ErlNifEnv *env, talib_st *atoms, ERL_NIF_TERM call, enum result_mode mode,
                    const series_st *series, unsigned total, int len, double **outs, ERL_NIF_TERM *terms,
                    ERL_NIF_TERM *result, const char **message)
{
    const ERL_NIF_TERM *parts;
    int arity, begin = 0, count = 0, ok = 0;
    unsigned i;
    char name[64];
    const TA_FuncHandle *handle;
    const TA_FuncInfo *info;
    TA_ParamHolder *params = NULL;
    int is_integer[MAX_OUTPUTS];
    ERL_NIF_TERM results[MAX_OUTPUTS];

    *message = "invalid call";
    if (!enif_get_tuple(env, call, &arity, &parts) || arity != 3 ||
        enif_get_string(env, parts[0], name, sizeof(name), ERL_NIF_LATIN1) <= 0)
        return 0;

    *message = "unknown function";
    if (TA_GetFuncHandle(name, &handle) != TA_SUCCESS || TA_GetFuncInfo(handle, &info) != TA_SUCCESS)
        return 0;

    *message = "not supported by compute";
    if (info->nbOutput > MAX_OUTPUTS || info->nbInput > MAX_INPUTS)
        return 0;

    *message = "out of memory";
    if (TA_ParamHolderAlloc(handle, &params) != TA_SUCCESS)
        return 0;

    *message = "invalid inputs";
    if (!set_inputs(env, handle, info, params, parts[1], series, total))
        goto done;

    *message = "invalid options";
    if (!set_options(env, atoms, handle, info, params, parts[2]))
        goto done;

    for (i = 0; i < info->nbOutput; i++)
    {
        const TA_OutputParameterInfo *output;
        TA_RetCode code;

        *message = "invalid outputs";
        if (TA_GetOutputParameterInfo(handle, i, &output) != TA_SUCCESS)
            goto done;

        *message = "out of memory";
        if (outs[i] == NULL && (outs[i] = enif_alloc(len * sizeof(double))) == NULL)
            goto done;

        is_integer[i] = output->type == TA_Output_Integer;
        code = is_integer[i] ? TA_SetOutputParamIntegerPtr(params, i, (int *)outs[i])
                             : TA_SetOutputParamRealPtr(params, i, outs[i]);
        *message = "invalid outputs";
        if (code != TA_SUCCESS)
            goto done;
    }

    TA_RetCode code = TA_CallFunc(params, 0, len - 1, &begin, &count);
    if (code != TA_SUCCESS)
    {
        TA_RetCodeInfo details;
        TA_SetRetCodeInfo(code, &details);
        *message = details.infoStr; /* static text */
        goto done;
    }

    for (i = 0; i < info->nbOutput; i++)
        results[i] = make_output(env, atoms, mode, is_integer[i], outs[i], begin, count, len, terms);

    *result = enif_make_list_from_array(env, results, info->nbOutput);
    ok = 1;

done:
    TA_ParamHolderFree(params);
    return ok;
}

/* nif_compute(series, calls, mode)
 *   series: [list | binary], all of the same length
 *   calls:  [{function_name, [series_index], [option]}]
 *   mode:   0 lists, 1 binaries, 2 only the last value
 *   returns {ok, [[output]]} or {error, call_index, message}; index -1 is the prices */
ERL_NIF_TERM
ex_compute(ErlNifEnv *env, int argc, const ERL_NIF_TERM argv[])
{
    talib_st *atoms = enif_priv_data(env);
    ERL_NIF_TERM head, list, result;
    ERL_NIF_TERM *terms = NULL, *results = NULL;
    double *outs[MAX_OUTPUTS] = {NULL};
    series_st *series = NULL;
    unsigned total, calls, len = 0, this_len, i;
    int mode;

    if (argc != 3 || !enif_get_list_length(env, argv[0], &total) || total == 0 ||
        !enif_get_list_length(env, argv[1], &calls) || !enif_get_int(env, argv[2], &mode))
        return enif_make_badarg(env);

    result = fail(env, atoms, -1, "out of memory");
    series = enif_alloc(total * sizeof(series_st));
    if (series == NULL)
        return result;
    memset(series, 0, total * sizeof(series_st));

    list = argv[0];
    for (i = 0; enif_get_list_cell(env, list, &head, &list); i++)
    {
        if (!read_series(env, head, &series[i], &this_len) || this_len == 0 || this_len > INT32_MAX)
        {
            result = fail(env, atoms, -1, "prices should be non-empty lists of numbers or binaries of 64-bit floats");
            goto done;
        }
        if (i > 0 && this_len != len)
        {
            result = fail(env, atoms, -1, "prices have different lengths");
            goto done;
        }
        len = this_len;
    }

    results = enif_alloc((calls + 1) * sizeof(ERL_NIF_TERM));
    if (mode == MODE_LIST)
        terms = enif_alloc(len * sizeof(ERL_NIF_TERM));
    if (results == NULL || (mode == MODE_LIST && terms == NULL))
        goto done;

    list = argv[1];
    for (i = 0; enif_get_list_cell(env, list, &head, &list); i++)
    {
        const char *message;
        if (!run_call(env, atoms, head, mode, series, total, len, outs, terms, &results[i], &message))
        {
            result = fail(env, atoms, i, message);
            goto done;
        }
    }
    result = enif_make_tuple2(env, atoms->atom_ok, enif_make_list_from_array(env, results, calls));

done:
    for (i = 0; i < total; i++)
        release(series[i].owned);
    for (i = 0; i < MAX_OUTPUTS; i++)
        release(outs[i]);
    release(series);
    release(terms);
    release(results);
    return result;
}
