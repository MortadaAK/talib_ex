defmodule TalibEx.ComputeTest do
  use ExUnit.Case, async: true

  @count 300

  setup_all do
    :rand.seed(:exsss, 7)
    close = Enum.scan(1..@count, 100.0, fn _, p -> p * :math.exp(0.02 * :rand.normal()) end)
    high = Enum.map(close, &(&1 * (1 + 0.01 * :rand.uniform())))
    low = Enum.map(close, &(&1 * (1 - 0.01 * :rand.uniform())))
    volume = Enum.map(close, fn _ -> 1000.0 + :rand.uniform(5000) end)
    %{prices: [open: Enum.reverse(low), high: high, low: low, close: close, volume: volume]}
  end

  defp binary(list), do: for(x <- list, into: <<>>, do: <<x::float-native-64>>)

  test "matches the single call for every function", %{prices: prices} do
    prices =
      prices ++
        [
          values0: prices[:close],
          values1: prices[:high],
          periods: Enum.map(1..@count, &(2.0 + rem(&1, 20)))
        ]

    functions = TalibEx.FunctionDef.mapping()
    names = Enum.map(functions, &String.to_atom(&1.name))
    assert {:ok, results} = TalibEx.compute(prices, Enum.map(names, &{&1, &1}))

    for {name, function} <- Enum.zip(names, functions) do
      inputs =
        for %{type: :double_array, name: input} <- function.inputs do
          {input, if(input == :values, do: prices[:close], else: prices[input])}
        end

      [:ok | single] = TalibEx |> apply(name, [inputs]) |> Tuple.to_list()

      together =
        case function.outputs do
          [_] -> [results[name]]
          outputs -> Enum.map(outputs, &results[name][&1.name])
        end

      assert {name, together} == {name, single}
    end
  end

  test "passes options, including moving average types and other series", %{prices: prices} do
    assert {:ok, results} =
             TalibEx.compute(prices,
               bands: {:bbands, time_period: 10, nb_dev_up: 3, ma_type: :ema},
               volume: {:sma, time_period: 5, values: :volume}
             )

    {:ok, upper, middle, lower} =
      TalibEx.bbands(values: prices[:close], time_period: 10, nb_dev_up: 3, ma_type: :ema)

    assert results.bands == %{
             real_upper_band: upper,
             real_middle_band: middle,
             real_lower_band: lower
           }

    assert {:ok, results.volume} == TalibEx.sma(values: prices[:volume], time_period: 5)
  end

  test "reads and returns binaries", %{prices: prices} do
    # The second is a slice at an odd address, which must be copied
    <<_, unaligned::binary>> = <<0, binary(prices[:close])::binary>>

    for close <- [binary(prices[:close]), unaligned] do
      assert {:ok, %{rsi: rsi, x: doji}} =
               TalibEx.compute(
                 %{
                   close: close,
                   high: binary(prices[:high]),
                   low: binary(prices[:low]),
                   open: close
                 },
                 [rsi: :rsi, x: :cdldoji],
                 return: :binary
               )

      {:ok, expected} = TalibEx.rsi(values: prices[:close])
      assert byte_size(rsi) == @count * 8
      assert binary_part(rsi, 14 * 8, (@count - 14) * 8) == expected |> Enum.drop(14) |> binary()
      # NaN does not match as a float
      refute match?(<<_::float-native-64, _::binary>>, rsi)
      assert byte_size(doji) == @count * 8
    end
  end

  test "returns only the last value", %{prices: prices} do
    assert {:ok, %{rsi: rsi, bands: %{real_upper_band: upper}, long: :nan}} =
             TalibEx.compute(prices, [rsi: :rsi, bands: :bbands, long: {:sma, time_period: 1000}],
               return: :last
             )

    {:ok, all} = TalibEx.rsi(values: prices[:close])
    {:ok, uppers, _, _} = TalibEx.bbands(values: prices[:close])
    assert {rsi, upper} == {List.last(all), List.last(uppers)}
  end

  test "names the indicator that is wrong", %{prices: prices} do
    error = fn indicators -> TalibEx.compute(prices, indicators) end

    assert {:error, ":a: unknown option :period"} = error.(a: {:rsi, period: 3})
    assert {:error, ":a: unknown function :nope"} = error.(a: :nope)
    assert {:error, ":a: needs the :index prices"} = error.(a: {:rsi, values: :index})
    assert {:error, ":b: time_period should be" <> _} = error.(a: :rsi, b: {:rsi, time_period: 1})
    assert {:error, "unknown option :nope"} = TalibEx.compute(prices, [a: :rsi], nope: 1)
  end

  test "rejects prices it cannot read" do
    compute = fn prices -> TalibEx.compute(prices, a: :sma) end

    assert {:error, "prices are empty"} = compute.([])
    assert {:error, "prices have different" <> _} = compute.(close: [1, 2], high: [1])

    for bad <- [[], <<>>, <<1, 2, 3>>, [1, nil], [1 | 2], 5] do
      assert {:error, "prices should be" <> _} = compute.(close: bad)
    end
  end

  test "too little history gives no values" do
    nothing = List.duplicate(:nan, 12)
    prices = Enum.map(1..12, &(&1 * 1.0))

    assert {:ok, ^nothing} = TalibEx.sma(values: prices, time_period: 50)
    assert {:ok, %{a: ^nothing}} = TalibEx.compute([close: prices], a: {:sma, time_period: 50})
  end

  test "values that are not numbers become :nan" do
    assert {:ok, [:nan, +0.0]} = TalibEx.asin(values: [2.0, 0.0])
  end
end
