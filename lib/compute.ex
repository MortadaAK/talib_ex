defmodule TalibEx.Compute do
  @moduledoc false
  alias TalibEx.{Executer, FunctionDef, Nif}

  @modes %{list: 0, binary: 1, last: 2}

  @functions Map.new(FunctionDef.mapping(), fn %{name: name, inputs: inputs} = function ->
               {prices, options} = Enum.split_with(inputs, &(&1.type == :double_array))

               {String.to_atom(name),
                %{
                  target: function.target |> String.replace_prefix("TA_", "") |> to_charlist(),
                  prices: Enum.map(prices, & &1.name),
                  options:
                    Enum.map(options, &{&1.name, &1.type, Map.take(&1, [:min, :max, :default])}),
                  outputs: Enum.map(function.outputs, & &1.name)
                }}
             end)

  @doc """
  Calculates many indicators in one call.

  The prices are converted for TA-Lib once, however many indicators are asked
  for, and identical requests are calculated once.

      prices = [high: highs, low: lows, close: closes, volume: volumes]

      TalibEx.compute(prices,
        rsi: :rsi,
        fast: {:ema, time_period: 10},
        slow: {:ema, time_period: 50},
        bands: {:bbands, time_period: 20, nb_dev_up: 2.5},
        volume_average: {:sma, time_period: 20, values: :volume}
      )
      #=> {:ok, %{rsi: [...], fast: [...], slow: [...], volume_average: [...],
      #=>         bands: %{real_upper_band: [...], real_middle_band: [...], real_lower_band: [...]}}}

  Each indicator is a function of this module, with the same options. Every
  result has one value per candle, `:nan` where there is not enough history.

  ## Prices

  A keyword list or map of series, all of the same length and oldest first. A
  series is a list of numbers, or a binary of native 64-bit floats
  (`<<x::float-native-64>>`), which is read without copying.

  Functions read the series with the same name as their input. `:values` reads
  `:close`. To use another series, name it: `{:rsi, values: :volume}`. Series can
  have any name, so `{:correl, values0: :close, values1: :index}` works too.

  ## Options

    - `:return`
      - `:list` (default)
      - `:binary` - native 64-bit floats, with NaN for missing values. Large
        binaries are shared between processes instead of copied
      - `:last` - only the latest value of each indicator

  Unlike the single functions, an unknown option is an error.
  """
  @spec compute(Enumerable.t(), Enumerable.t(), keyword()) :: {:ok, map()} | {:error, String.t()}
  def compute(prices, indicators, opts \\ []) do
    prices = Enum.to_list(prices)
    names = prices |> Enum.map(&elem(&1, 0)) |> Enum.with_index() |> Map.new()

    with {:ok, mode} <- mode(opts),
         :ok <- check_prices(prices),
         {:ok, requests} <- requests(indicators, names) do
      calls = requests |> Enum.map(&elem(&1, 1)) |> Enum.uniq()

      case Nif.nif_compute(Enum.map(prices, &elem(&1, 1)), calls, mode) do
        {:ok, results} ->
          results = calls |> Enum.zip(results) |> Map.new()

          {:ok,
           Map.new(requests, fn {key, call, outputs} -> {key, named(outputs, results[call])} end)}

        {:error, -1, message} ->
          {:error, List.to_string(message)}

        {:error, index, message} ->
          call = Enum.at(calls, index)
          {key, _, _} = Enum.find(requests, &(elem(&1, 1) == call))
          {:error, "#{inspect(key)}: #{message}"}
      end
    end
  end

  defp named([_], [result]), do: result
  defp named(outputs, results), do: outputs |> Enum.zip(results) |> Map.new()

  defp mode(opts) do
    case Keyword.pop(opts, :return, :list) do
      {return, []} when is_map_key(@modes, return) -> {:ok, @modes[return]}
      {_, []} -> {:error, "return should be :list, :binary or :last"}
      {_, [{name, _} | _]} -> {:error, "unknown option #{inspect(name)}"}
    end
  end

  defp check_prices([]), do: {:error, "prices are empty"}
  defp check_prices(_), do: :ok

  defp requests(indicators, names) do
    indicators
    |> Enum.reduce_while([], fn {key, indicator}, requests ->
      case request(indicator, names) do
        {:ok, call, outputs} -> {:cont, [{key, call, outputs} | requests]}
        {:error, message} -> {:halt, {:error, "#{inspect(key)}: #{message}"}}
      end
    end)
    |> case do
      {:error, _} = error -> error
      requests -> {:ok, Enum.reverse(requests)}
    end
  end

  defp request({name, params}, names) when is_map_key(@functions, name) do
    function = @functions[name]
    params = Map.new(params)
    known = function.prices ++ Enum.map(function.options, &elem(&1, 0))

    with [] <- Map.keys(params) -- known,
         {:ok, indexes} <- series(function.prices, params, names),
         %Executer{valid?: true, args: args} <- options(function.options, params) do
      {:ok, {function.target, indexes, Enum.reverse(args)}, function.outputs}
    else
      [unknown | _] -> {:error, "unknown option #{inspect(unknown)}"}
      %Executer{error_message: message} -> {:error, message}
      {:error, message} -> {:error, message}
    end
  end

  defp request(name, names) when is_map_key(@functions, name), do: request({name, []}, names)
  defp request({name, _}, _names), do: {:error, "unknown function #{inspect(name)}"}
  defp request(name, _names), do: {:error, "unknown function #{inspect(name)}"}

  defp options(options, params) do
    Enum.reduce(options, Executer.new(params), fn {name, type, limits}, token ->
      Executer.load(token, name, type, limits)
    end)
  end

  defp series(inputs, params, names) do
    Enum.reduce_while(Enum.reverse(inputs), {:ok, []}, fn input, {:ok, indexes} ->
      name = Map.get(params, input, if(input == :values, do: :close, else: input))

      case names do
        %{^name => index} -> {:cont, {:ok, [index | indexes]}}
        _ -> {:halt, {:error, "needs the #{inspect(name)} prices"}}
      end
    end)
  end
end
