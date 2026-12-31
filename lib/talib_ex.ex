defmodule TalibEx do
  @moduledoc """
  Interface for talib

  To calculate several indicators for the same prices use `compute/3`: it
  sends the prices to TA-Lib once instead of once per indicator.
  """
  # Generated File
  alias TalibEx.{Nif, Executer}

  defdelegate compute(prices, indicators), to: TalibEx.Compute
  defdelegate compute(prices, indicators, opts), to: TalibEx.Compute

  @dialyzer {:nowarn_function, ac: 1}
  @spec ac([
          {:high, [number()]}
          | {:low, [number()]}
          | {:fast_period, pos_integer()}
          | {:slow_period, pos_integer()}
          | {:signal_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Accelerator/Decelerator Oscillator

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `fast_period` (default `5`): Period of the fast MA (between `2` and `100000`)
  - `slow_period` (default `34`): Period of the slow MA (between `2` and `100000`)
  - `signal_period` (default `5`): Smoothing for the signal line (period length) (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_AC`
  """
  def ac(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:fast_period, :integer, %{default: 5, min: 2, max: 100_000})
    |> Executer.load(:slow_period, :integer, %{default: 34, min: 2, max: 100_000})
    |> Executer.load(:signal_period, :integer, %{default: 5, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_ac/5)
  end

  @dialyzer {:nowarn_function, accbands: 1}
  @spec accbands([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) ::
          {:ok, real_upper_band :: [number() | :nan], real_middle_band :: [number() | :nan],
           real_lower_band :: [number() | :nan]}
          | {:error, term()}
  @doc """
  Acceleration Bands

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `20`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `real_upper_band`
  - `real_middle_band`
  - `real_lower_band`

  ---
  TA-LIB src `TA_ACCBANDS`
  """
  def accbands(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_accbands/4)
  end

  @dialyzer {:nowarn_function, acos: 1}
  @spec acos([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Trigonometric ACos

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ACOS`
  """
  def acos(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_acos/1)
  end

  @dialyzer {:nowarn_function, ad: 1}
  @spec ad([
          {:high, [number()]} | {:low, [number()]} | {:close, [number()]} | {:volume, [number()]}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Chaikin A/D Line

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `volume`: Volume List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_AD`
  """
  def ad(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.call(&Nif.nif_ad/4)
  end

  @dialyzer {:nowarn_function, add: 1}
  @spec add([{:values0, [number()]} | {:values1, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Arithmetic Add

  ---
  Inputs
  - `values0`
  - `values1`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ADD`
  """
  def add(params) do
    params
    |> Executer.new()
    |> Executer.load(:values0, :double_array)
    |> Executer.load(:values1, :double_array)
    |> Executer.call(&Nif.nif_add/2)
  end

  @dialyzer {:nowarn_function, adosc: 1}
  @spec adosc([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:volume, [number()]}
          | {:fast_period, pos_integer()}
          | {:slow_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Chaikin A/D Oscillator

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `volume`: Volume List
  - `fast_period` (default `3`): Period of the fast MA (between `2` and `100000`)
  - `slow_period` (default `10`): Period of the slow MA (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ADOSC`
  """
  def adosc(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.load(:fast_period, :integer, %{default: 3, min: 2, max: 100_000})
    |> Executer.load(:slow_period, :integer, %{default: 10, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_adosc/6)
  end

  @dialyzer {:nowarn_function, adr: 1}
  @spec adr([{:high, [number()]} | {:low, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Average Day Range

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `time_period` (default `14`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ADR`
  """
  def adr(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_adr/3)
  end

  @dialyzer {:nowarn_function, adx: 1}
  @spec adx([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Average Directional Movement Index

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ADX`
  """
  def adx(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_adx/4)
  end

  @dialyzer {:nowarn_function, adxr: 1}
  @spec adxr([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Average Directional Movement Index Rating

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ADXR`
  """
  def adxr(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_adxr/4)
  end

  @dialyzer {:nowarn_function, alligator: 1}
  @spec alligator([
          {:high, [number()]}
          | {:low, [number()]}
          | {:jaw_period, pos_integer()}
          | {:jaw_shift, pos_integer()}
          | {:teeth_period, pos_integer()}
          | {:teeth_shift, pos_integer()}
          | {:lips_period, pos_integer()}
          | {:lips_shift, pos_integer()}
        ]) ::
          {:ok, jaw :: [number() | :nan], teeth :: [number() | :nan], lips :: [number() | :nan]}
          | {:error, term()}
  @doc """
  Williams Alligator

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `jaw_period` (default `13`): Time period for the jaw line (between `1` and `100000`)
  - `jaw_shift` (default `8`): Bars ahead the jaw line is drawn (between `0` and `100000`)
  - `teeth_period` (default `8`): Time period for the teeth line (between `1` and `100000`)
  - `teeth_shift` (default `5`): Bars ahead the teeth line is drawn (between `0` and `100000`)
  - `lips_period` (default `5`): Time period for the lips line (between `1` and `100000`)
  - `lips_shift` (default `3`): Bars ahead the lips line is drawn (between `0` and `100000`)

  ---
  Outputs
  - `jaw`
  - `teeth`
  - `lips`

  ---
  TA-LIB src `TA_ALLIGATOR`
  """
  def alligator(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:jaw_period, :integer, %{default: 13, min: 1, max: 100_000})
    |> Executer.load(:jaw_shift, :integer, %{default: 8, min: 0, max: 100_000})
    |> Executer.load(:teeth_period, :integer, %{default: 8, min: 1, max: 100_000})
    |> Executer.load(:teeth_shift, :integer, %{default: 5, min: 0, max: 100_000})
    |> Executer.load(:lips_period, :integer, %{default: 5, min: 1, max: 100_000})
    |> Executer.load(:lips_shift, :integer, %{default: 3, min: 0, max: 100_000})
    |> Executer.call(&Nif.nif_alligator/8)
  end

  @dialyzer {:nowarn_function, alma: 1}
  @spec alma([
          {:values, [number()]}
          | {:time_period, pos_integer()}
          | {:sigma, number()}
          | {:offset, number()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Arnaud Legoux Moving Average

  ---
  Inputs
  - `values`
  - `time_period` (default `9`): Time period (between `1` and `100000`)
  - `sigma` (default `6.0`): Gaussian width divisor (between `0.01` and `3.0e37`)
  - `offset` (default `0.85`): Position of the peak weight (between `0.0` and `1.0`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ALMA`
  """
  def alma(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 9, min: 1, max: 100_000})
    |> Executer.load(:sigma, :double, %{default: 6.0, min: 0.01, max: 3.0e37})
    |> Executer.load(:offset, :double, %{default: 0.85, min: 0.0, max: 1.0})
    |> Executer.call(&Nif.nif_alma/4)
  end

  @dialyzer {:nowarn_function, ao: 1}
  @spec ao([
          {:high, [number()]}
          | {:low, [number()]}
          | {:fast_period, pos_integer()}
          | {:slow_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Awesome Oscillator

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `fast_period` (default `5`): Period of the fast MA (between `2` and `100000`)
  - `slow_period` (default `34`): Period of the slow MA (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_AO`
  """
  def ao(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:fast_period, :integer, %{default: 5, min: 2, max: 100_000})
    |> Executer.load(:slow_period, :integer, %{default: 34, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_ao/4)
  end

  @dialyzer {:nowarn_function, apo: 1}
  @spec apo([
          {:values, [number()]}
          | {:fast_period, pos_integer()}
          | {:slow_period, pos_integer()}
          | {:ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Absolute Price Oscillator

  ---
  Inputs
  - `values`
  - `fast_period` (default `12`): Period of the fast MA (between `2` and `10000`)
  - `slow_period` (default `26`): Period of the slow MA (between `2` and `10000`)
  - `ma_type` (default `:ema`): Type of Moving Average

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_APO`
  """
  def apo(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:fast_period, :integer, %{default: 12, min: 2, max: 10000})
    |> Executer.load(:slow_period, :integer, %{default: 26, min: 2, max: 10000})
    |> Executer.load(:ma_type, :ma_type, %{default: :ema})
    |> Executer.call(&Nif.nif_apo/4)
  end

  @dialyzer {:nowarn_function, aroon: 1}
  @spec aroon([{:high, [number()]} | {:low, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, aroon_down :: [number() | :nan], aroon_up :: [number() | :nan]} | {:error, term()}
  @doc """
  Aroon

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `aroon_down`
  - `aroon_up`

  ---
  TA-LIB src `TA_AROON`
  """
  def aroon(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_aroon/3)
  end

  @dialyzer {:nowarn_function, aroonosc: 1}
  @spec aroonosc([{:high, [number()]} | {:low, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Aroon Oscillator

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_AROONOSC`
  """
  def aroonosc(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_aroonosc/3)
  end

  @dialyzer {:nowarn_function, asi: 1}
  @spec asi([
          {:open, [number()]}
          | {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:limit_move, number()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Wilder Accumulative Swing Index

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `limit_move` (default `3.0`): Largest one-bar price move the index is scaled against, in price units (between `1.0e-8` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ASI`
  """
  def asi(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:limit_move, :double, %{default: 3.0, min: 1.0e-8, max: 3.0e37})
    |> Executer.call(&Nif.nif_asi/5)
  end

  @dialyzer {:nowarn_function, asin: 1}
  @spec asin([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Trigonometric ASin

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ASIN`
  """
  def asin(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_asin/1)
  end

  @dialyzer {:nowarn_function, atan: 1}
  @spec atan([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Trigonometric ATan

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ATAN`
  """
  def atan(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_atan/1)
  end

  @dialyzer {:nowarn_function, atr: 1}
  @spec atr([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Average True Range

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `14`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ATR`
  """
  def atr(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_atr/4)
  end

  @dialyzer {:nowarn_function, avgdev: 1}
  @spec avgdev([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Average Deviation

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_AVGDEV`
  """
  def avgdev(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_avgdev/2)
  end

  @dialyzer {:nowarn_function, avgprice: 1}
  @spec avgprice([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Average Price

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_AVGPRICE`
  """
  def avgprice(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_avgprice/4)
  end

  @dialyzer {:nowarn_function, bbands: 1}
  @spec bbands([
          {:values, [number()]}
          | {:time_period, pos_integer()}
          | {:nb_dev_up, number()}
          | {:nb_dev_dn, number()}
          | {:ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) ::
          {:ok, real_upper_band :: [number() | :nan], real_middle_band :: [number() | :nan],
           real_lower_band :: [number() | :nan]}
          | {:error, term()}
  @doc """
  Bollinger Bands

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Time period (between `2` and `10000`)
  - `nb_dev_up` (default `2.0`): Deviation multiplier for upper band (between `-3.0e37` and `3.0e37`)
  - `nb_dev_dn` (default `2.0`): Deviation multiplier for lower band (between `-3.0e37` and `3.0e37`)
  - `ma_type` (default `:sma`): Type of Moving Average

  ---
  Outputs
  - `real_upper_band`
  - `real_middle_band`
  - `real_lower_band`

  ---
  TA-LIB src `TA_BBANDS`
  """
  def bbands(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 10000})
    |> Executer.load(:nb_dev_up, :double, %{default: 2.0, min: -3.0e37, max: 3.0e37})
    |> Executer.load(:nb_dev_dn, :double, %{default: 2.0, min: -3.0e37, max: 3.0e37})
    |> Executer.load(:ma_type, :ma_type, %{default: :sma})
    |> Executer.call(&Nif.nif_bbands/5)
  end

  @dialyzer {:nowarn_function, bbw: 1}
  @spec bbw([
          {:values, [number()]}
          | {:time_period, pos_integer()}
          | {:nb_dev_up, number()}
          | {:nb_dev_dn, number()}
          | {:ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Bollinger BandWidth

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Time period (between `2` and `10000`)
  - `nb_dev_up` (default `2.0`): Deviation multiplier for upper band (between `-3.0e37` and `3.0e37`)
  - `nb_dev_dn` (default `2.0`): Deviation multiplier for lower band (between `-3.0e37` and `3.0e37`)
  - `ma_type` (default `:sma`): Type of Moving Average

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_BBW`
  """
  def bbw(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 10000})
    |> Executer.load(:nb_dev_up, :double, %{default: 2.0, min: -3.0e37, max: 3.0e37})
    |> Executer.load(:nb_dev_dn, :double, %{default: 2.0, min: -3.0e37, max: 3.0e37})
    |> Executer.load(:ma_type, :ma_type, %{default: :sma})
    |> Executer.call(&Nif.nif_bbw/5)
  end

  @dialyzer {:nowarn_function, beta: 1}
  @spec beta([{:values0, [number()]} | {:values1, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Beta

  ---
  Inputs
  - `values0`
  - `values1`
  - `time_period` (default `5`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_BETA`
  """
  def beta(params) do
    params
    |> Executer.new()
    |> Executer.load(:values0, :double_array)
    |> Executer.load(:values1, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 5, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_beta/3)
  end

  @dialyzer {:nowarn_function, bop: 1}
  @spec bop([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Balance Of Power

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_BOP`
  """
  def bop(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_bop/4)
  end

  @dialyzer {:nowarn_function, cci: 1}
  @spec cci([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Commodity Channel Index

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CCI`
  """
  def cci(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_cci/4)
  end

  @dialyzer {:nowarn_function, cdl2crows: 1}
  @spec cdl2crows([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Two Crows

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDL2CROWS`
  """
  def cdl2crows(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdl2crows/4)
  end

  @dialyzer {:nowarn_function, cdl3blackcrows: 1}
  @spec cdl3blackcrows([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Three Black Crows

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDL3BLACKCROWS`
  """
  def cdl3blackcrows(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdl3blackcrows/4)
  end

  @dialyzer {:nowarn_function, cdl3inside: 1}
  @spec cdl3inside([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Three Inside Up/Down

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDL3INSIDE`
  """
  def cdl3inside(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdl3inside/4)
  end

  @dialyzer {:nowarn_function, cdl3linestrike: 1}
  @spec cdl3linestrike([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Three-Line Strike

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDL3LINESTRIKE`
  """
  def cdl3linestrike(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdl3linestrike/4)
  end

  @dialyzer {:nowarn_function, cdl3outside: 1}
  @spec cdl3outside([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Three Outside Up/Down

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDL3OUTSIDE`
  """
  def cdl3outside(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdl3outside/4)
  end

  @dialyzer {:nowarn_function, cdl3starsinsouth: 1}
  @spec cdl3starsinsouth([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Three Stars In The South

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDL3STARSINSOUTH`
  """
  def cdl3starsinsouth(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdl3starsinsouth/4)
  end

  @dialyzer {:nowarn_function, cdl3whitesoldiers: 1}
  @spec cdl3whitesoldiers([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Three Advancing White Soldiers

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDL3WHITESOLDIERS`
  """
  def cdl3whitesoldiers(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdl3whitesoldiers/4)
  end

  @dialyzer {:nowarn_function, cdlabandonedbaby: 1}
  @spec cdlabandonedbaby([
          {:open, [number()]}
          | {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:penetration, number()}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Abandoned Baby

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `penetration` (default `0.3`): Percentage of penetration of a candle within another candle (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLABANDONEDBABY`
  """
  def cdlabandonedbaby(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:penetration, :double, %{default: 0.3, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_cdlabandonedbaby/5)
  end

  @dialyzer {:nowarn_function, cdladvanceblock: 1}
  @spec cdladvanceblock([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Advance Block

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLADVANCEBLOCK`
  """
  def cdladvanceblock(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdladvanceblock/4)
  end

  @dialyzer {:nowarn_function, cdlbelthold: 1}
  @spec cdlbelthold([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Belt-hold

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLBELTHOLD`
  """
  def cdlbelthold(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlbelthold/4)
  end

  @dialyzer {:nowarn_function, cdlbreakaway: 1}
  @spec cdlbreakaway([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Breakaway

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLBREAKAWAY`
  """
  def cdlbreakaway(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlbreakaway/4)
  end

  @dialyzer {:nowarn_function, cdlclosingmarubozu: 1}
  @spec cdlclosingmarubozu([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Closing Marubozu

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLCLOSINGMARUBOZU`
  """
  def cdlclosingmarubozu(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlclosingmarubozu/4)
  end

  @dialyzer {:nowarn_function, cdlconcealbabyswall: 1}
  @spec cdlconcealbabyswall([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Concealing Baby Swallow

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLCONCEALBABYSWALL`
  """
  def cdlconcealbabyswall(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlconcealbabyswall/4)
  end

  @dialyzer {:nowarn_function, cdlcounterattack: 1}
  @spec cdlcounterattack([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Counterattack

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLCOUNTERATTACK`
  """
  def cdlcounterattack(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlcounterattack/4)
  end

  @dialyzer {:nowarn_function, cdldarkcloudcover: 1}
  @spec cdldarkcloudcover([
          {:open, [number()]}
          | {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:penetration, number()}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Dark Cloud Cover

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `penetration` (default `0.5`): Percentage of penetration of a candle within another candle (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLDARKCLOUDCOVER`
  """
  def cdldarkcloudcover(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:penetration, :double, %{default: 0.5, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_cdldarkcloudcover/5)
  end

  @dialyzer {:nowarn_function, cdldoji: 1}
  @spec cdldoji([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Doji

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLDOJI`
  """
  def cdldoji(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdldoji/4)
  end

  @dialyzer {:nowarn_function, cdldojistar: 1}
  @spec cdldojistar([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Doji Star

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLDOJISTAR`
  """
  def cdldojistar(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdldojistar/4)
  end

  @dialyzer {:nowarn_function, cdldragonflydoji: 1}
  @spec cdldragonflydoji([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Dragonfly Doji

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLDRAGONFLYDOJI`
  """
  def cdldragonflydoji(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdldragonflydoji/4)
  end

  @dialyzer {:nowarn_function, cdlengulfing: 1}
  @spec cdlengulfing([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Engulfing Pattern

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLENGULFING`
  """
  def cdlengulfing(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlengulfing/4)
  end

  @dialyzer {:nowarn_function, cdleveningdojistar: 1}
  @spec cdleveningdojistar([
          {:open, [number()]}
          | {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:penetration, number()}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Evening Doji Star

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `penetration` (default `0.3`): Percentage of penetration of a candle within another candle (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLEVENINGDOJISTAR`
  """
  def cdleveningdojistar(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:penetration, :double, %{default: 0.3, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_cdleveningdojistar/5)
  end

  @dialyzer {:nowarn_function, cdleveningstar: 1}
  @spec cdleveningstar([
          {:open, [number()]}
          | {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:penetration, number()}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Evening Star

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `penetration` (default `0.3`): Percentage of penetration of a candle within another candle (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLEVENINGSTAR`
  """
  def cdleveningstar(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:penetration, :double, %{default: 0.3, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_cdleveningstar/5)
  end

  @dialyzer {:nowarn_function, cdlgapsidesidewhite: 1}
  @spec cdlgapsidesidewhite([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Up/Down-gap side-by-side white lines

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLGAPSIDESIDEWHITE`
  """
  def cdlgapsidesidewhite(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlgapsidesidewhite/4)
  end

  @dialyzer {:nowarn_function, cdlgravestonedoji: 1}
  @spec cdlgravestonedoji([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Gravestone Doji

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLGRAVESTONEDOJI`
  """
  def cdlgravestonedoji(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlgravestonedoji/4)
  end

  @dialyzer {:nowarn_function, cdlhammer: 1}
  @spec cdlhammer([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Hammer

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLHAMMER`
  """
  def cdlhammer(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlhammer/4)
  end

  @dialyzer {:nowarn_function, cdlhangingman: 1}
  @spec cdlhangingman([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Hanging Man

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLHANGINGMAN`
  """
  def cdlhangingman(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlhangingman/4)
  end

  @dialyzer {:nowarn_function, cdlharami: 1}
  @spec cdlharami([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Harami Pattern

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLHARAMI`
  """
  def cdlharami(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlharami/4)
  end

  @dialyzer {:nowarn_function, cdlharamicross: 1}
  @spec cdlharamicross([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Harami Cross Pattern

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLHARAMICROSS`
  """
  def cdlharamicross(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlharamicross/4)
  end

  @dialyzer {:nowarn_function, cdlhighwave: 1}
  @spec cdlhighwave([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  High-Wave Candle

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLHIGHWAVE`
  """
  def cdlhighwave(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlhighwave/4)
  end

  @dialyzer {:nowarn_function, cdlhikkake: 1}
  @spec cdlhikkake([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Hikkake Pattern

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLHIKKAKE`
  """
  def cdlhikkake(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlhikkake/4)
  end

  @dialyzer {:nowarn_function, cdlhikkakemod: 1}
  @spec cdlhikkakemod([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Modified Hikkake Pattern

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLHIKKAKEMOD`
  """
  def cdlhikkakemod(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlhikkakemod/4)
  end

  @dialyzer {:nowarn_function, cdlhomingpigeon: 1}
  @spec cdlhomingpigeon([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Homing Pigeon

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLHOMINGPIGEON`
  """
  def cdlhomingpigeon(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlhomingpigeon/4)
  end

  @dialyzer {:nowarn_function, cdlidentical3crows: 1}
  @spec cdlidentical3crows([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Identical Three Crows

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLIDENTICAL3CROWS`
  """
  def cdlidentical3crows(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlidentical3crows/4)
  end

  @dialyzer {:nowarn_function, cdlinneck: 1}
  @spec cdlinneck([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  In-Neck Pattern

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLINNECK`
  """
  def cdlinneck(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlinneck/4)
  end

  @dialyzer {:nowarn_function, cdlinvertedhammer: 1}
  @spec cdlinvertedhammer([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Inverted Hammer

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLINVERTEDHAMMER`
  """
  def cdlinvertedhammer(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlinvertedhammer/4)
  end

  @dialyzer {:nowarn_function, cdlkicking: 1}
  @spec cdlkicking([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Kicking

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLKICKING`
  """
  def cdlkicking(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlkicking/4)
  end

  @dialyzer {:nowarn_function, cdlkickingbylength: 1}
  @spec cdlkickingbylength([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Kicking - bull/bear determined by the longer marubozu

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLKICKINGBYLENGTH`
  """
  def cdlkickingbylength(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlkickingbylength/4)
  end

  @dialyzer {:nowarn_function, cdlladderbottom: 1}
  @spec cdlladderbottom([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Ladder Bottom

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLLADDERBOTTOM`
  """
  def cdlladderbottom(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlladderbottom/4)
  end

  @dialyzer {:nowarn_function, cdllongleggeddoji: 1}
  @spec cdllongleggeddoji([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Long Legged Doji

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLLONGLEGGEDDOJI`
  """
  def cdllongleggeddoji(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdllongleggeddoji/4)
  end

  @dialyzer {:nowarn_function, cdllongline: 1}
  @spec cdllongline([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Long Line Candle

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLLONGLINE`
  """
  def cdllongline(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdllongline/4)
  end

  @dialyzer {:nowarn_function, cdlmarubozu: 1}
  @spec cdlmarubozu([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Marubozu

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLMARUBOZU`
  """
  def cdlmarubozu(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlmarubozu/4)
  end

  @dialyzer {:nowarn_function, cdlmatchinglow: 1}
  @spec cdlmatchinglow([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Matching Low

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLMATCHINGLOW`
  """
  def cdlmatchinglow(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlmatchinglow/4)
  end

  @dialyzer {:nowarn_function, cdlmathold: 1}
  @spec cdlmathold([
          {:open, [number()]}
          | {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:penetration, number()}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Mat Hold

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `penetration` (default `0.5`): Percentage of penetration of a candle within another candle (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLMATHOLD`
  """
  def cdlmathold(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:penetration, :double, %{default: 0.5, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_cdlmathold/5)
  end

  @dialyzer {:nowarn_function, cdlmorningdojistar: 1}
  @spec cdlmorningdojistar([
          {:open, [number()]}
          | {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:penetration, number()}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Morning Doji Star

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `penetration` (default `0.3`): Percentage of penetration of a candle within another candle (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLMORNINGDOJISTAR`
  """
  def cdlmorningdojistar(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:penetration, :double, %{default: 0.3, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_cdlmorningdojistar/5)
  end

  @dialyzer {:nowarn_function, cdlmorningstar: 1}
  @spec cdlmorningstar([
          {:open, [number()]}
          | {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:penetration, number()}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Morning Star

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `penetration` (default `0.3`): Percentage of penetration of a candle within another candle (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLMORNINGSTAR`
  """
  def cdlmorningstar(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:penetration, :double, %{default: 0.3, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_cdlmorningstar/5)
  end

  @dialyzer {:nowarn_function, cdlonneck: 1}
  @spec cdlonneck([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  On-Neck Pattern

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLONNECK`
  """
  def cdlonneck(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlonneck/4)
  end

  @dialyzer {:nowarn_function, cdlpiercing: 1}
  @spec cdlpiercing([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Piercing Pattern

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLPIERCING`
  """
  def cdlpiercing(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlpiercing/4)
  end

  @dialyzer {:nowarn_function, cdlrickshawman: 1}
  @spec cdlrickshawman([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Rickshaw Man

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLRICKSHAWMAN`
  """
  def cdlrickshawman(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlrickshawman/4)
  end

  @dialyzer {:nowarn_function, cdlrisefall3methods: 1}
  @spec cdlrisefall3methods([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Rising/Falling Three Methods

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLRISEFALL3METHODS`
  """
  def cdlrisefall3methods(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlrisefall3methods/4)
  end

  @dialyzer {:nowarn_function, cdlseparatinglines: 1}
  @spec cdlseparatinglines([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Separating Lines

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLSEPARATINGLINES`
  """
  def cdlseparatinglines(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlseparatinglines/4)
  end

  @dialyzer {:nowarn_function, cdlshootingstar: 1}
  @spec cdlshootingstar([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Shooting Star

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLSHOOTINGSTAR`
  """
  def cdlshootingstar(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlshootingstar/4)
  end

  @dialyzer {:nowarn_function, cdlshortline: 1}
  @spec cdlshortline([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Short Line Candle

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLSHORTLINE`
  """
  def cdlshortline(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlshortline/4)
  end

  @dialyzer {:nowarn_function, cdlspinningtop: 1}
  @spec cdlspinningtop([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Spinning Top

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLSPINNINGTOP`
  """
  def cdlspinningtop(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlspinningtop/4)
  end

  @dialyzer {:nowarn_function, cdlstalledpattern: 1}
  @spec cdlstalledpattern([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Stalled Pattern

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLSTALLEDPATTERN`
  """
  def cdlstalledpattern(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlstalledpattern/4)
  end

  @dialyzer {:nowarn_function, cdlsticksandwich: 1}
  @spec cdlsticksandwich([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Stick Sandwich

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLSTICKSANDWICH`
  """
  def cdlsticksandwich(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlsticksandwich/4)
  end

  @dialyzer {:nowarn_function, cdltakuri: 1}
  @spec cdltakuri([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Takuri (Dragonfly Doji with very long lower shadow)

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLTAKURI`
  """
  def cdltakuri(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdltakuri/4)
  end

  @dialyzer {:nowarn_function, cdltasukigap: 1}
  @spec cdltasukigap([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Tasuki Gap

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLTASUKIGAP`
  """
  def cdltasukigap(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdltasukigap/4)
  end

  @dialyzer {:nowarn_function, cdlthrusting: 1}
  @spec cdlthrusting([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Thrusting Pattern

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLTHRUSTING`
  """
  def cdlthrusting(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlthrusting/4)
  end

  @dialyzer {:nowarn_function, cdltristar: 1}
  @spec cdltristar([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Tristar Pattern

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLTRISTAR`
  """
  def cdltristar(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdltristar/4)
  end

  @dialyzer {:nowarn_function, cdlunique3river: 1}
  @spec cdlunique3river([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Unique 3 River

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLUNIQUE3RIVER`
  """
  def cdlunique3river(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlunique3river/4)
  end

  @dialyzer {:nowarn_function, cdlupsidegap2crows: 1}
  @spec cdlupsidegap2crows([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Upside Gap Two Crows

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLUPSIDEGAP2CROWS`
  """
  def cdlupsidegap2crows(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlupsidegap2crows/4)
  end

  @dialyzer {:nowarn_function, cdlxsidegap3methods: 1}
  @spec cdlxsidegap3methods([
          {:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}
        ]) :: {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Upside/Downside Gap Three Methods

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CDLXSIDEGAP3METHODS`
  """
  def cdlxsidegap3methods(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cdlxsidegap3methods/4)
  end

  @dialyzer {:nowarn_function, ce: 1}
  @spec ce([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
          | {:multiplier, number()}
        ]) ::
          {:ok, real_long :: [number() | :nan], real_short :: [number() | :nan]}
          | {:error, term()}
  @doc """
  Chandelier Exit

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `22`): ATR and extreme window (between `2` and `100000`)
  - `multiplier` (default `3.0`): ATR multiplier (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `real_long`
  - `real_short`

  ---
  TA-LIB src `TA_CE`
  """
  def ce(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 22, min: 2, max: 100_000})
    |> Executer.load(:multiplier, :double, %{default: 3.0, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_ce/5)
  end

  @dialyzer {:nowarn_function, ceil: 1}
  @spec ceil([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Ceil

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CEIL`
  """
  def ceil(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_ceil/1)
  end

  @dialyzer {:nowarn_function, cg: 1}
  @spec cg([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Center of Gravity Oscillator

  ---
  Inputs
  - `values`
  - `time_period` (default `10`): Number of bars in the window (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CG`
  """
  def cg(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_cg/2)
  end

  @dialyzer {:nowarn_function, chop: 1}
  @spec chop([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Choppiness Index

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CHOP`
  """
  def chop(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_chop/4)
  end

  @dialyzer {:nowarn_function, choptr: 1}
  @spec choptr([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Choppiness Index (True Range Box)

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CHOPTR`
  """
  def choptr(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_choptr/4)
  end

  @dialyzer {:nowarn_function, cksp: 1}
  @spec cksp([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
          | {:multiplier, number()}
          | {:stop_period, pos_integer()}
        ]) ::
          {:ok, high_stop :: [number() | :nan], low_stop :: [number() | :nan]} | {:error, term()}
  @doc """
  Chande Kroll Stop

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `10`): ATR and extreme window (between `2` and `100000`)
  - `multiplier` (default `1.0`): ATR multiplier (between `0.0` and `3.0e37`)
  - `stop_period` (default `9`): Stop window (between `1` and `100000`)

  ---
  Outputs
  - `high_stop`
  - `low_stop`

  ---
  TA-LIB src `TA_CKSP`
  """
  def cksp(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 2, max: 100_000})
    |> Executer.load(:multiplier, :double, %{default: 1.0, min: 0.0, max: 3.0e37})
    |> Executer.load(:stop_period, :integer, %{default: 9, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_cksp/6)
  end

  @dialyzer {:nowarn_function, cmf: 1}
  @spec cmf([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:volume, [number()]}
          | {:time_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Chaikin Money Flow

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `volume`: Volume List
  - `time_period` (default `20`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CMF`
  """
  def cmf(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_cmf/5)
  end

  @dialyzer {:nowarn_function, cmo: 1}
  @spec cmo([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Chande Momentum Oscillator

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CMO`
  """
  def cmo(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_cmo/2)
  end

  @dialyzer {:nowarn_function, cmou: 1}
  @spec cmou([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Chande Momentum Oscillator (Unsmoothed)

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CMOU`
  """
  def cmou(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_cmou/2)
  end

  @dialyzer {:nowarn_function, coppock: 1}
  @spec coppock([
          {:values, [number()]}
          | {:wma_period, pos_integer()}
          | {:roc1_period, pos_integer()}
          | {:roc2_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Coppock Curve

  ---
  Inputs
  - `values`
  - `wma_period` (default `10`): Smoothing period for the ROC sum (between `1` and `100000`)
  - `roc1_period` (default `11`): Short rate-of-change period (between `1` and `100000`)
  - `roc2_period` (default `14`): Long rate-of-change period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_COPPOCK`
  """
  def coppock(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:wma_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.load(:roc1_period, :integer, %{default: 11, min: 1, max: 100_000})
    |> Executer.load(:roc2_period, :integer, %{default: 14, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_coppock/4)
  end

  @dialyzer {:nowarn_function, correl: 1}
  @spec correl([{:values0, [number()]} | {:values1, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Pearson's Correlation Coefficient (r)

  ---
  Inputs
  - `values0`
  - `values1`
  - `time_period` (default `30`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CORREL`
  """
  def correl(params) do
    params
    |> Executer.new()
    |> Executer.load(:values0, :double_array)
    |> Executer.load(:values1, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_correl/3)
  end

  @dialyzer {:nowarn_function, cos: 1}
  @spec cos([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Trigonometric Cos

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_COS`
  """
  def cos(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_cos/1)
  end

  @dialyzer {:nowarn_function, cosh: 1}
  @spec cosh([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Trigonometric Cosh

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_COSH`
  """
  def cosh(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_cosh/1)
  end

  @dialyzer {:nowarn_function, cpr: 1}
  @spec cpr([{:high, [number()]} | {:low, [number()]} | {:close, [number()]}]) ::
          {:ok, real_upper_band :: [number() | :nan], real_middle_band :: [number() | :nan],
           real_lower_band :: [number() | :nan]}
          | {:error, term()}
  @doc """
  Central Pivot Range

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `real_upper_band`
  - `real_middle_band`
  - `real_lower_band`

  ---
  TA-LIB src `TA_CPR`
  """
  def cpr(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_cpr/3)
  end

  @dialyzer {:nowarn_function, crsi: 1}
  @spec crsi([
          {:values, [number()]}
          | {:time_period, pos_integer()}
          | {:streak_period, pos_integer()}
          | {:rank_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Connors Relative Strength Index

  ---
  Inputs
  - `values`
  - `time_period` (default `3`): Time period (between `2` and `100000`)
  - `streak_period` (default `2`): Time period of the RSI of the up/down streak (between `2` and `100000`)
  - `rank_period` (default `100`): Number of previous one-bar returns the current one is ranked against (between `2` and `10000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CRSI`
  """
  def crsi(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 3, min: 2, max: 100_000})
    |> Executer.load(:streak_period, :integer, %{default: 2, min: 2, max: 100_000})
    |> Executer.load(:rank_period, :integer, %{default: 100, min: 2, max: 10000})
    |> Executer.call(&Nif.nif_crsi/4)
  end

  @dialyzer {:nowarn_function, cti: 1}
  @spec cti([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Correlation Trend Indicator

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Number of bars correlated against the ramp (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CTI`
  """
  def cti(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_cti/2)
  end

  @dialyzer {:nowarn_function, cumsum: 1}
  @spec cumsum([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Cumulative Sum

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CUMSUM`
  """
  def cumsum(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_cumsum/1)
  end

  @dialyzer {:nowarn_function, cvi: 1}
  @spec cvi([
          {:high, [number()]}
          | {:low, [number()]}
          | {:time_period, pos_integer()}
          | {:roc_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Chaikin's Volatility

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `time_period` (default `10`): Period of the EMA smoothing the high-low spread (between `2` and `100000`)
  - `roc_period` (default `10`): Number of bars the rate of change reaches back (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_CVI`
  """
  def cvi(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 2, max: 100_000})
    |> Executer.load(:roc_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_cvi/4)
  end

  @dialyzer {:nowarn_function, dema: 1}
  @spec dema([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Double Exponential Moving Average

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_DEMA`
  """
  def dema(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_dema/2)
  end

  @dialyzer {:nowarn_function, div: 1}
  @spec div([{:values0, [number()]} | {:values1, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Arithmetic Div

  ---
  Inputs
  - `values0`
  - `values1`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_DIV`
  """
  def div(params) do
    params
    |> Executer.new()
    |> Executer.load(:values0, :double_array)
    |> Executer.load(:values1, :double_array)
    |> Executer.call(&Nif.nif_div/2)
  end

  @dialyzer {:nowarn_function, donchian: 1}
  @spec donchian([{:high, [number()]} | {:low, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, real_upper_band :: [number() | :nan], real_middle_band :: [number() | :nan],
           real_lower_band :: [number() | :nan]}
          | {:error, term()}
  @doc """
  Donchian Channels

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `time_period` (default `20`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `real_upper_band`
  - `real_middle_band`
  - `real_lower_band`

  ---
  TA-LIB src `TA_DONCHIAN`
  """
  def donchian(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_donchian/3)
  end

  @dialyzer {:nowarn_function, dosc: 1}
  @spec dosc([
          {:values, [number()]}
          | {:time_period, pos_integer()}
          | {:first_period, pos_integer()}
          | {:second_period, pos_integer()}
          | {:signal_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Derivative Oscillator

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Period of the RSI (between `2` and `100000`)
  - `first_period` (default `5`): Period of the first smoothing, applied to the RSI (between `2` and `100000`)
  - `second_period` (default `3`): Period of the second smoothing, applied to the first (between `2` and `100000`)
  - `signal_period` (default `9`): Period of the simple average subtracted from the smoothed line (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_DOSC`
  """
  def dosc(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.load(:first_period, :integer, %{default: 5, min: 2, max: 100_000})
    |> Executer.load(:second_period, :integer, %{default: 3, min: 2, max: 100_000})
    |> Executer.load(:signal_period, :integer, %{default: 9, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_dosc/5)
  end

  @dialyzer {:nowarn_function, dpo: 1}
  @spec dpo([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Detrended Price Oscillator

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_DPO`
  """
  def dpo(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_dpo/2)
  end

  @dialyzer {:nowarn_function, dx: 1}
  @spec dx([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Directional Movement Index

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_DX`
  """
  def dx(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_dx/4)
  end

  @dialyzer {:nowarn_function, efi: 1}
  @spec efi([{:close, [number()]} | {:volume, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Elder's Force Index

  ---
  Inputs
  - `close`: Close Price List
  - `volume`: Volume List
  - `time_period` (default `13`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_EFI`
  """
  def efi(params) do
    params
    |> Executer.new()
    |> Executer.load(:close, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 13, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_efi/3)
  end

  @dialyzer {:nowarn_function, ema: 1}
  @spec ema([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Exponential Moving Average

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_EMA`
  """
  def ema(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_ema/2)
  end

  @dialyzer {:nowarn_function, emv: 1}
  @spec emv([
          {:high, [number()]}
          | {:low, [number()]}
          | {:volume, [number()]}
          | {:time_period, pos_integer()}
          | {:volume_divisor, number()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Arms Ease of Movement

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `volume`: Volume List
  - `time_period` (default `14`): Bars in the SMA of the one-bar values (1 = unsmoothed) (between `1` and `100000`)
  - `volume_divisor` (default `10000.0`): Volume is divided by this before forming the box ratio (between `1.0` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_EMV`
  """
  def emv(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 1, max: 100_000})
    |> Executer.load(:volume_divisor, :double, %{default: 10000.0, min: 1.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_emv/5)
  end

  @dialyzer {:nowarn_function, er: 1}
  @spec er([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Kaufman Efficiency Ratio

  ---
  Inputs
  - `values`
  - `time_period` (default `10`): Number of one-bar changes in the path sum (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ER`
  """
  def er(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_er/2)
  end

  @dialyzer {:nowarn_function, eri: 1}
  @spec eri([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) ::
          {:ok, bull_power :: [number() | :nan], bear_power :: [number() | :nan]}
          | {:error, term()}
  @doc """
  Elder Ray Index (Bull Power / Bear Power)

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `13`): Number of bars in the EMA of close (between `1` and `100000`)

  ---
  Outputs
  - `bull_power`
  - `bear_power`

  ---
  TA-LIB src `TA_ERI`
  """
  def eri(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 13, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_eri/4)
  end

  @dialyzer {:nowarn_function, exp: 1}
  @spec exp([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Arithmetic Exp

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_EXP`
  """
  def exp(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_exp/1)
  end

  @dialyzer {:nowarn_function, fisher: 1}
  @spec fisher([{:high, [number()]} | {:low, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, fisher :: [number() | :nan], trigger :: [number() | :nan]} | {:error, term()}
  @doc """
  Fisher Transform

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `time_period` (default `10`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `fisher`
  - `trigger`

  ---
  TA-LIB src `TA_FISHER`
  """
  def fisher(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_fisher/3)
  end

  @dialyzer {:nowarn_function, floor: 1}
  @spec floor([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Floor

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_FLOOR`
  """
  def floor(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_floor/1)
  end

  @dialyzer {:nowarn_function, fosc: 1}
  @spec fosc([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Forecast Oscillator

  ---
  Inputs
  - `values`
  - `time_period` (default `5`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_FOSC`
  """
  def fosc(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 5, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_fosc/2)
  end

  @dialyzer {:nowarn_function, fractal: 1}
  @spec fractal([
          {:high, [number()]}
          | {:low, [number()]}
          | {:left_bars, pos_integer()}
          | {:right_bars, pos_integer()}
        ]) ::
          {:ok, swing_high :: [integer() | :nan], swing_low :: [integer() | :nan]}
          | {:error, term()}
  @doc """
  Williams Fractal

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `left_bars` (default `2`): Number of bars required to be lower/higher before the pivot (between `1` and `100000`)
  - `right_bars` (default `2`): Number of bars required to be lower/higher after the pivot (between `1` and `100000`)

  ---
  Outputs
  - `swing_high`
  - `swing_low`

  ---
  TA-LIB src `TA_FRACTAL`
  """
  def fractal(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:left_bars, :integer, %{default: 2, min: 1, max: 100_000})
    |> Executer.load(:right_bars, :integer, %{default: 2, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_fractal/4)
  end

  @dialyzer {:nowarn_function, frama: 1}
  @spec frama([{:high, [number()]} | {:low, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Fractal Adaptive Moving Average

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `time_period` (default `16`): Number of bars, even; the window is split into two halves of optInTimePeriod/2 bars (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_FRAMA`
  """
  def frama(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 16, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_frama/3)
  end

  @dialyzer {:nowarn_function, gator: 1}
  @spec gator([
          {:high, [number()]}
          | {:low, [number()]}
          | {:jaw_period, pos_integer()}
          | {:jaw_shift, pos_integer()}
          | {:teeth_period, pos_integer()}
          | {:teeth_shift, pos_integer()}
          | {:lips_period, pos_integer()}
          | {:lips_shift, pos_integer()}
        ]) :: {:ok, upper :: [number() | :nan], lower :: [number() | :nan]} | {:error, term()}
  @doc """
  Gator Oscillator

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `jaw_period` (default `13`): Time period for the jaw line (between `1` and `100000`)
  - `jaw_shift` (default `8`): Bars ahead the jaw line is drawn (between `0` and `100000`)
  - `teeth_period` (default `8`): Time period for the teeth line (between `1` and `100000`)
  - `teeth_shift` (default `5`): Bars ahead the teeth line is drawn (between `0` and `100000`)
  - `lips_period` (default `5`): Time period for the lips line (between `1` and `100000`)
  - `lips_shift` (default `3`): Bars ahead the lips line is drawn (between `0` and `100000`)

  ---
  Outputs
  - `upper`
  - `lower`

  ---
  TA-LIB src `TA_GATOR`
  """
  def gator(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:jaw_period, :integer, %{default: 13, min: 1, max: 100_000})
    |> Executer.load(:jaw_shift, :integer, %{default: 8, min: 0, max: 100_000})
    |> Executer.load(:teeth_period, :integer, %{default: 8, min: 1, max: 100_000})
    |> Executer.load(:teeth_shift, :integer, %{default: 5, min: 0, max: 100_000})
    |> Executer.load(:lips_period, :integer, %{default: 5, min: 1, max: 100_000})
    |> Executer.load(:lips_shift, :integer, %{default: 3, min: 0, max: 100_000})
    |> Executer.call(&Nif.nif_gator/8)
  end

  @dialyzer {:nowarn_function, ha: 1}
  @spec ha([{:open, [number()]} | {:high, [number()]} | {:low, [number()]} | {:close, [number()]}]) ::
          {:ok, ha_open :: [number() | :nan], ha_high :: [number() | :nan],
           ha_low :: [number() | :nan], ha_close :: [number() | :nan]}
          | {:error, term()}
  @doc """
  Heikin-Ashi Candles

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `ha_open`
  - `ha_high`
  - `ha_low`
  - `ha_close`

  ---
  TA-LIB src `TA_HA`
  """
  def ha(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_ha/4)
  end

  @dialyzer {:nowarn_function, hma: 1}
  @spec hma([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Hull Moving Average

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_HMA`
  """
  def hma(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_hma/2)
  end

  @dialyzer {:nowarn_function, ht_dcperiod: 1}
  @spec ht_dcperiod([{:values, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Hilbert Transform - Dominant Cycle Period

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_HT_DCPERIOD`
  """
  def ht_dcperiod(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_ht_dcperiod/1)
  end

  @dialyzer {:nowarn_function, ht_dcphase: 1}
  @spec ht_dcphase([{:values, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Hilbert Transform - Dominant Cycle Phase

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_HT_DCPHASE`
  """
  def ht_dcphase(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_ht_dcphase/1)
  end

  @dialyzer {:nowarn_function, ht_phasor: 1}
  @spec ht_phasor([{:values, [number()]}]) ::
          {:ok, in_phase :: [number() | :nan], quadrature :: [number() | :nan]} | {:error, term()}
  @doc """
  Hilbert Transform - Phasor Components

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `in_phase`
  - `quadrature`

  ---
  TA-LIB src `TA_HT_PHASOR`
  """
  def ht_phasor(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_ht_phasor/1)
  end

  @dialyzer {:nowarn_function, ht_sine: 1}
  @spec ht_sine([{:values, [number()]}]) ::
          {:ok, sine :: [number() | :nan], lead_sine :: [number() | :nan]} | {:error, term()}
  @doc """
  Hilbert Transform - SineWave

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `sine`
  - `lead_sine`

  ---
  TA-LIB src `TA_HT_SINE`
  """
  def ht_sine(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_ht_sine/1)
  end

  @dialyzer {:nowarn_function, ht_trendline: 1}
  @spec ht_trendline([{:values, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Hilbert Transform - Instantaneous Trendline

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_HT_TRENDLINE`
  """
  def ht_trendline(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_ht_trendline/1)
  end

  @dialyzer {:nowarn_function, ht_trendmode: 1}
  @spec ht_trendmode([{:values, [number()]}]) ::
          {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Hilbert Transform - Trend vs Cycle Mode

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_HT_TRENDMODE`
  """
  def ht_trendmode(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_ht_trendmode/1)
  end

  @dialyzer {:nowarn_function, ibs: 1}
  @spec ibs([{:high, [number()]} | {:low, [number()]} | {:close, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Internal Bar Strength

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_IBS`
  """
  def ibs(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_ibs/3)
  end

  @dialyzer {:nowarn_function, ichimoku: 1}
  @spec ichimoku([
          {:high, [number()]}
          | {:low, [number()]}
          | {:tenkan_period, pos_integer()}
          | {:kijun_period, pos_integer()}
          | {:senkou_b_period, pos_integer()}
        ]) ::
          {:ok, tenkan_sen :: [number() | :nan], kijun_sen :: [number() | :nan],
           senkou_span_a :: [number() | :nan], senkou_span_b :: [number() | :nan]}
          | {:error, term()}
  @doc """
  Ichimoku Kinko Hyo

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `tenkan_period` (default `9`): Period of the conversion line (between `2` and `100000`)
  - `kijun_period` (default `26`): Period of the base line, and the forward shift of the two spans (between `2` and `100000`)
  - `senkou_b_period` (default `52`): Period of the second leading span (between `2` and `100000`)

  ---
  Outputs
  - `tenkan_sen`
  - `kijun_sen`
  - `senkou_span_a`
  - `senkou_span_b`

  ---
  TA-LIB src `TA_ICHIMOKU`
  """
  def ichimoku(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:tenkan_period, :integer, %{default: 9, min: 2, max: 100_000})
    |> Executer.load(:kijun_period, :integer, %{default: 26, min: 2, max: 100_000})
    |> Executer.load(:senkou_b_period, :integer, %{default: 52, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_ichimoku/5)
  end

  @dialyzer {:nowarn_function, imi: 1}
  @spec imi([{:open, [number()]} | {:close, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Intraday Momentum Index

  ---
  Inputs
  - `open`: Open Price List
  - `close`: Close Price List
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_IMI`
  """
  def imi(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_imi/3)
  end

  @dialyzer {:nowarn_function, kama: 1}
  @spec kama([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Kaufman Adaptive Moving Average

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_KAMA`
  """
  def kama(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_kama/2)
  end

  @dialyzer {:nowarn_function, kc: 1}
  @spec kc([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
          | {:atr_period, pos_integer()}
          | {:nb_dev, number()}
        ]) ::
          {:ok, real_upper_band :: [number() | :nan], real_middle_band :: [number() | :nan],
           real_lower_band :: [number() | :nan]}
          | {:error, term()}
  @doc """
  Keltner Channels

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `20`): Time period for the typical price moving average (between `2` and `100000`)
  - `atr_period` (default `10`): Time period for the Average True Range (between `1` and `100000`)
  - `nb_dev` (default `2.0`): Multiplier applied to the Average True Range (between `-3.0e37` and `3.0e37`)

  ---
  Outputs
  - `real_upper_band`
  - `real_middle_band`
  - `real_lower_band`

  ---
  TA-LIB src `TA_KC`
  """
  def kc(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 100_000})
    |> Executer.load(:atr_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.load(:nb_dev, :double, %{default: 2.0, min: -3.0e37, max: 3.0e37})
    |> Executer.call(&Nif.nif_kc/6)
  end

  @dialyzer {:nowarn_function, kdj: 1}
  @spec kdj([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:fast_k_period, pos_integer()}
          | {:slow_k_period, pos_integer()}
          | {:slow_k_ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
          | {:slow_d_period, pos_integer()}
          | {:slow_d_ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) ::
          {:ok, k :: [number() | :nan], d :: [number() | :nan], j :: [number() | :nan]}
          | {:error, term()}
  @doc """
  KDJ Stochastic

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `fast_k_period` (default `9`): Time period for building the Fast-K line (between `1` and `100000`)
  - `slow_k_period` (default `3`): Smoothing for making the Slow-K line. Usually set to 3 (between `1` and `10000`)
  - `slow_k_ma_type` (default `:rma`): Type of Moving Average for Slow-K
  - `slow_d_period` (default `3`): Smoothing for making the Slow-D line (between `1` and `10000`)
  - `slow_d_ma_type` (default `:rma`): Type of Moving Average for Slow-D

  ---
  Outputs
  - `k`
  - `d`
  - `j`

  ---
  TA-LIB src `TA_KDJ`
  """
  def kdj(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:fast_k_period, :integer, %{default: 9, min: 1, max: 100_000})
    |> Executer.load(:slow_k_period, :integer, %{default: 3, min: 1, max: 10000})
    |> Executer.load(:slow_k_ma_type, :ma_type, %{default: :rma})
    |> Executer.load(:slow_d_period, :integer, %{default: 3, min: 1, max: 10000})
    |> Executer.load(:slow_d_ma_type, :ma_type, %{default: :rma})
    |> Executer.call(&Nif.nif_kdj/8)
  end

  @dialyzer {:nowarn_function, kst: 1}
  @spec kst([
          {:values, [number()]}
          | {:roc1_period, pos_integer()}
          | {:roc2_period, pos_integer()}
          | {:roc3_period, pos_integer()}
          | {:roc4_period, pos_integer()}
          | {:sma1_period, pos_integer()}
          | {:sma2_period, pos_integer()}
          | {:sma3_period, pos_integer()}
          | {:sma4_period, pos_integer()}
          | {:signal_period, pos_integer()}
        ]) :: {:ok, kst :: [number() | :nan], kst_signal :: [number() | :nan]} | {:error, term()}
  @doc """
  Know Sure Thing (Pring)

  ---
  Inputs
  - `values`
  - `roc1_period` (default `10`): Rate-of-change period of leg 1 (between `1` and `100000`)
  - `roc2_period` (default `15`): Rate-of-change period of leg 2 (between `1` and `100000`)
  - `roc3_period` (default `20`): Rate-of-change period of leg 3 (between `1` and `100000`)
  - `roc4_period` (default `30`): Rate-of-change period of leg 4 (between `1` and `100000`)
  - `sma1_period` (default `10`): Smoothing period of leg 1 (between `1` and `100000`)
  - `sma2_period` (default `10`): Smoothing period of leg 2 (between `1` and `100000`)
  - `sma3_period` (default `10`): Smoothing period of leg 3 (between `1` and `100000`)
  - `sma4_period` (default `15`): Smoothing period of leg 4 (between `1` and `100000`)
  - `signal_period` (default `9`): Smoothing period of the signal line (between `1` and `100000`)

  ---
  Outputs
  - `kst`
  - `kst_signal`

  ---
  TA-LIB src `TA_KST`
  """
  def kst(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:roc1_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.load(:roc2_period, :integer, %{default: 15, min: 1, max: 100_000})
    |> Executer.load(:roc3_period, :integer, %{default: 20, min: 1, max: 100_000})
    |> Executer.load(:roc4_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.load(:sma1_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.load(:sma2_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.load(:sma3_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.load(:sma4_period, :integer, %{default: 15, min: 1, max: 100_000})
    |> Executer.load(:signal_period, :integer, %{default: 9, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_kst/10)
  end

  @dialyzer {:nowarn_function, kstext: 1}
  @spec kstext([
          {:values, [number()]}
          | {:roc1_period, pos_integer()}
          | {:roc2_period, pos_integer()}
          | {:roc3_period, pos_integer()}
          | {:roc4_period, pos_integer()}
          | {:ma1_period, pos_integer()}
          | {:ma2_period, pos_integer()}
          | {:ma3_period, pos_integer()}
          | {:ma4_period, pos_integer()}
          | {:signal_period, pos_integer()}
          | {:rocma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
          | {:signal_ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) :: {:ok, kst :: [number() | :nan], kst_signal :: [number() | :nan]} | {:error, term()}
  @doc """
  Know Sure Thing with controllable MA type

  ---
  Inputs
  - `values`
  - `roc1_period` (default `10`): Rate-of-change period of leg 1 (between `1` and `100000`)
  - `roc2_period` (default `15`): Rate-of-change period of leg 2 (between `1` and `100000`)
  - `roc3_period` (default `20`): Rate-of-change period of leg 3 (between `1` and `100000`)
  - `roc4_period` (default `30`): Rate-of-change period of leg 4 (between `1` and `100000`)
  - `ma1_period` (default `10`): Smoothing period of leg 1 (between `1` and `10000`)
  - `ma2_period` (default `10`): Smoothing period of leg 2 (between `1` and `10000`)
  - `ma3_period` (default `10`): Smoothing period of leg 3 (between `1` and `10000`)
  - `ma4_period` (default `15`): Smoothing period of leg 4 (between `1` and `10000`)
  - `signal_period` (default `9`): Smoothing period of the signal line (between `1` and `10000`)
  - `rocma_type` (default `:sma`): Type of Moving Average smoothing the four legs
  - `signal_ma_type` (default `:sma`): Type of Moving Average for signal line

  ---
  Outputs
  - `kst`
  - `kst_signal`

  ---
  TA-LIB src `TA_KSTEXT`
  """
  def kstext(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:roc1_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.load(:roc2_period, :integer, %{default: 15, min: 1, max: 100_000})
    |> Executer.load(:roc3_period, :integer, %{default: 20, min: 1, max: 100_000})
    |> Executer.load(:roc4_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.load(:ma1_period, :integer, %{default: 10, min: 1, max: 10000})
    |> Executer.load(:ma2_period, :integer, %{default: 10, min: 1, max: 10000})
    |> Executer.load(:ma3_period, :integer, %{default: 10, min: 1, max: 10000})
    |> Executer.load(:ma4_period, :integer, %{default: 15, min: 1, max: 10000})
    |> Executer.load(:signal_period, :integer, %{default: 9, min: 1, max: 10000})
    |> Executer.load(:rocma_type, :ma_type, %{default: :sma})
    |> Executer.load(:signal_ma_type, :ma_type, %{default: :sma})
    |> Executer.call(&Nif.nif_kstext/12)
  end

  @dialyzer {:nowarn_function, kurtosis: 1}
  @spec kurtosis([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Rolling Excess Kurtosis

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `4` and `10000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_KURTOSIS`
  """
  def kurtosis(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 4, max: 10000})
    |> Executer.call(&Nif.nif_kurtosis/2)
  end

  @dialyzer {:nowarn_function, kvo: 1}
  @spec kvo([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:volume, [number()]}
          | {:fast_period, pos_integer()}
          | {:slow_period, pos_integer()}
          | {:signal_period, pos_integer()}
        ]) :: {:ok, kvo :: [number() | :nan], kvo_signal :: [number() | :nan]} | {:error, term()}
  @doc """
  Klinger Volume Oscillator

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `volume`: Volume List
  - `fast_period` (default `34`): Period of the faster smoothing of the volume force (between `2` and `100000`)
  - `slow_period` (default `55`): Period of the slower smoothing of the volume force (between `2` and `100000`)
  - `signal_period` (default `13`): Smoothing for the trigger line (between `2` and `100000`)

  ---
  Outputs
  - `kvo`
  - `kvo_signal`

  ---
  TA-LIB src `TA_KVO`
  """
  def kvo(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.load(:fast_period, :integer, %{default: 34, min: 2, max: 100_000})
    |> Executer.load(:slow_period, :integer, %{default: 55, min: 2, max: 100_000})
    |> Executer.load(:signal_period, :integer, %{default: 13, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_kvo/7)
  end

  @dialyzer {:nowarn_function, linearreg: 1}
  @spec linearreg([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Linear Regression

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_LINEARREG`
  """
  def linearreg(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_linearreg/2)
  end

  @dialyzer {:nowarn_function, linearreg_angle: 1}
  @spec linearreg_angle([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Linear Regression Angle

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_LINEARREG_ANGLE`
  """
  def linearreg_angle(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_linearreg_angle/2)
  end

  @dialyzer {:nowarn_function, linearreg_intercept: 1}
  @spec linearreg_intercept([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Linear Regression Intercept

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_LINEARREG_INTERCEPT`
  """
  def linearreg_intercept(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_linearreg_intercept/2)
  end

  @dialyzer {:nowarn_function, linearreg_slope: 1}
  @spec linearreg_slope([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Linear Regression Slope

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_LINEARREG_SLOPE`
  """
  def linearreg_slope(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_linearreg_slope/2)
  end

  @dialyzer {:nowarn_function, ln: 1}
  @spec ln([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Log Natural

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_LN`
  """
  def ln(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_ln/1)
  end

  @dialyzer {:nowarn_function, log10: 1}
  @spec log10([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Log10

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_LOG10`
  """
  def log10(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_log10/1)
  end

  @dialyzer {:nowarn_function, ma: 1}
  @spec ma([
          {:values, [number()]}
          | {:time_period, pos_integer()}
          | {:ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Moving average

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `1` and `10000`)
  - `ma_type` (default `:sma`): Type of Moving Average

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MA`
  """
  def ma(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 1, max: 10000})
    |> Executer.load(:ma_type, :ma_type, %{default: :sma})
    |> Executer.call(&Nif.nif_ma/3)
  end

  @dialyzer {:nowarn_function, macd: 1}
  @spec macd([
          {:values, [number()]}
          | {:fast_period, pos_integer()}
          | {:slow_period, pos_integer()}
          | {:signal_period, pos_integer()}
        ]) ::
          {:ok, macd :: [number() | :nan], macd_signal :: [number() | :nan],
           macd_hist :: [number() | :nan]}
          | {:error, term()}
  @doc """
  Moving Average Convergence/Divergence

  ---
  Inputs
  - `values`
  - `fast_period` (default `12`): Period of the fast MA (between `2` and `100000`)
  - `slow_period` (default `26`): Period of the slow MA (between `2` and `100000`)
  - `signal_period` (default `9`): Smoothing for the signal line (period length) (between `1` and `100000`)

  ---
  Outputs
  - `macd`
  - `macd_signal`
  - `macd_hist`

  ---
  TA-LIB src `TA_MACD`
  """
  def macd(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:fast_period, :integer, %{default: 12, min: 2, max: 100_000})
    |> Executer.load(:slow_period, :integer, %{default: 26, min: 2, max: 100_000})
    |> Executer.load(:signal_period, :integer, %{default: 9, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_macd/4)
  end

  @dialyzer {:nowarn_function, macdext: 1}
  @spec macdext([
          {:values, [number()]}
          | {:fast_period, pos_integer()}
          | {:fast_ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
          | {:slow_period, pos_integer()}
          | {:slow_ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
          | {:signal_period, pos_integer()}
          | {:signal_ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) ::
          {:ok, macd :: [number() | :nan], macd_signal :: [number() | :nan],
           macd_hist :: [number() | :nan]}
          | {:error, term()}
  @doc """
  MACD with controllable MA type

  ---
  Inputs
  - `values`
  - `fast_period` (default `12`): Period of the fast MA (between `2` and `10000`)
  - `fast_ma_type` (default `:sma`): Type of Moving Average for fast MA
  - `slow_period` (default `26`): Period of the slow MA (between `2` and `10000`)
  - `slow_ma_type` (default `:sma`): Type of Moving Average for slow MA
  - `signal_period` (default `9`): Smoothing for the signal line (period length) (between `1` and `10000`)
  - `signal_ma_type` (default `:sma`): Type of Moving Average for signal line

  ---
  Outputs
  - `macd`
  - `macd_signal`
  - `macd_hist`

  ---
  TA-LIB src `TA_MACDEXT`
  """
  def macdext(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:fast_period, :integer, %{default: 12, min: 2, max: 10000})
    |> Executer.load(:fast_ma_type, :ma_type, %{default: :sma})
    |> Executer.load(:slow_period, :integer, %{default: 26, min: 2, max: 10000})
    |> Executer.load(:slow_ma_type, :ma_type, %{default: :sma})
    |> Executer.load(:signal_period, :integer, %{default: 9, min: 1, max: 10000})
    |> Executer.load(:signal_ma_type, :ma_type, %{default: :sma})
    |> Executer.call(&Nif.nif_macdext/7)
  end

  @dialyzer {:nowarn_function, macdfix: 1}
  @spec macdfix([{:values, [number()]} | {:signal_period, pos_integer()}]) ::
          {:ok, macd :: [number() | :nan], macd_signal :: [number() | :nan],
           macd_hist :: [number() | :nan]}
          | {:error, term()}
  @doc """
  Moving Average Convergence/Divergence Fix 12/26

  ---
  Inputs
  - `values`
  - `signal_period` (default `9`): Smoothing for the signal line (period length) (between `1` and `100000`)

  ---
  Outputs
  - `macd`
  - `macd_signal`
  - `macd_hist`

  ---
  TA-LIB src `TA_MACDFIX`
  """
  def macdfix(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:signal_period, :integer, %{default: 9, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_macdfix/2)
  end

  @dialyzer {:nowarn_function, macdv: 1}
  @spec macdv([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:fast_period, pos_integer()}
          | {:slow_period, pos_integer()}
          | {:signal_period, pos_integer()}
        ]) ::
          {:ok, macdv :: [number() | :nan], macdv_signal :: [number() | :nan],
           macdv_hist :: [number() | :nan]}
          | {:error, term()}
  @doc """
  MACD-V, Volatility Normalised Momentum

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `fast_period` (default `12`): Period of the fast MA (between `2` and `100000`)
  - `slow_period` (default `26`): Period of the slow MA and of the ATR (between `2` and `100000`)
  - `signal_period` (default `9`): Smoothing for the signal line (period length) (between `1` and `100000`)

  ---
  Outputs
  - `macdv`
  - `macdv_signal`
  - `macdv_hist`

  ---
  TA-LIB src `TA_MACDV`
  """
  def macdv(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:fast_period, :integer, %{default: 12, min: 2, max: 100_000})
    |> Executer.load(:slow_period, :integer, %{default: 26, min: 2, max: 100_000})
    |> Executer.load(:signal_period, :integer, %{default: 9, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_macdv/6)
  end

  @dialyzer {:nowarn_function, maenv: 1}
  @spec maenv([
          {:values, [number()]}
          | {:time_period, pos_integer()}
          | {:percent_up, number()}
          | {:percent_dn, number()}
          | {:ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) ::
          {:ok, real_upper_band :: [number() | :nan], real_middle_band :: [number() | :nan],
           real_lower_band :: [number() | :nan]}
          | {:error, term()}
  @doc """
  Moving Average Envelope

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Time period (between `1` and `10000`)
  - `percent_up` (default `10.0`): Percent of the moving average added to form the upper band (between `-3.0e37` and `3.0e37`)
  - `percent_dn` (default `10.0`): Percent of the moving average subtracted to form the lower band (between `-3.0e37` and `3.0e37`)
  - `ma_type` (default `:sma`): Type of Moving Average

  ---
  Outputs
  - `real_upper_band`
  - `real_middle_band`
  - `real_lower_band`

  ---
  TA-LIB src `TA_MAENV`
  """
  def maenv(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 1, max: 10000})
    |> Executer.load(:percent_up, :double, %{default: 10.0, min: -3.0e37, max: 3.0e37})
    |> Executer.load(:percent_dn, :double, %{default: 10.0, min: -3.0e37, max: 3.0e37})
    |> Executer.load(:ma_type, :ma_type, %{default: :sma})
    |> Executer.call(&Nif.nif_maenv/5)
  end

  @dialyzer {:nowarn_function, mama: 1}
  @spec mama([{:values, [number()]} | {:fast_limit, number()} | {:slow_limit, number()}]) ::
          {:ok, mama :: [number() | :nan], fama :: [number() | :nan]} | {:error, term()}
  @doc """
  MESA Adaptive Moving Average

  ---
  Inputs
  - `values`
  - `fast_limit` (default `0.5`): Upper limit use in the adaptive algorithm (between `0.01` and `0.99`)
  - `slow_limit` (default `0.05`): Lower limit use in the adaptive algorithm (between `0.01` and `0.99`)

  ---
  Outputs
  - `mama`
  - `fama`

  ---
  TA-LIB src `TA_MAMA`
  """
  def mama(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:fast_limit, :double, %{default: 0.5, min: 0.01, max: 0.99})
    |> Executer.load(:slow_limit, :double, %{default: 0.05, min: 0.01, max: 0.99})
    |> Executer.call(&Nif.nif_mama/3)
  end

  @dialyzer {:nowarn_function, marketfi: 1}
  @spec marketfi([{:high, [number()]} | {:low, [number()]} | {:volume, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Market Facilitation Index

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `volume`: Volume List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MARKETFI`
  """
  def marketfi(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.call(&Nif.nif_marketfi/3)
  end

  @dialyzer {:nowarn_function, massi: 1}
  @spec massi([
          {:high, [number()]}
          | {:low, [number()]}
          | {:fast_period, pos_integer()}
          | {:slow_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Mass Index

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `fast_period` (default `9`): Period of both exponential averages of the high-low range (between `2` and `100000`)
  - `slow_period` (default `25`): Number of bars the ratio is summed over (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MASSI`
  """
  def massi(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:fast_period, :integer, %{default: 9, min: 2, max: 100_000})
    |> Executer.load(:slow_period, :integer, %{default: 25, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_massi/4)
  end

  @dialyzer {:nowarn_function, mavp: 1}
  @spec mavp([
          {:values, [number()]}
          | {:periods, [number()]}
          | {:min_period, pos_integer()}
          | {:max_period, pos_integer()}
          | {:ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Moving average with variable period

  ---
  Inputs
  - `values`
  - `periods`
  - `min_period` (default `2`): Value less than minimum will be changed to Minimum period (between `1` and `10000`)
  - `max_period` (default `30`): Value higher than maximum will be changed to Maximum period (between `1` and `10000`)
  - `ma_type` (default `:sma`): Type of Moving Average

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MAVP`
  """
  def mavp(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:periods, :double_array)
    |> Executer.load(:min_period, :integer, %{default: 2, min: 1, max: 10000})
    |> Executer.load(:max_period, :integer, %{default: 30, min: 1, max: 10000})
    |> Executer.load(:ma_type, :ma_type, %{default: :sma})
    |> Executer.call(&Nif.nif_mavp/5)
  end

  @dialyzer {:nowarn_function, max: 1}
  @spec max([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Highest value over a specified period

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MAX`
  """
  def max(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_max/2)
  end

  @dialyzer {:nowarn_function, maxindex: 1}
  @spec maxindex([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Index of highest value over a specified period

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MAXINDEX`
  """
  def maxindex(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_maxindex/2)
  end

  @dialyzer {:nowarn_function, mcgd: 1}
  @spec mcgd([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  McGinley Dynamic

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MCGD`
  """
  def mcgd(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_mcgd/2)
  end

  @dialyzer {:nowarn_function, median: 1}
  @spec median([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Rolling Median

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Number of bars in the window (between `2` and `10000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MEDIAN`
  """
  def median(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 2, max: 10000})
    |> Executer.call(&Nif.nif_median/2)
  end

  @dialyzer {:nowarn_function, medprice: 1}
  @spec medprice([{:high, [number()]} | {:low, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Median Price

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MEDPRICE`
  """
  def medprice(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.call(&Nif.nif_medprice/2)
  end

  @dialyzer {:nowarn_function, mfi: 1}
  @spec mfi([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:volume, [number()]}
          | {:time_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Money Flow Index

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `volume`: Volume List
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MFI`
  """
  def mfi(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_mfi/5)
  end

  @dialyzer {:nowarn_function, midpoint: 1}
  @spec midpoint([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  MidPoint over period

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MIDPOINT`
  """
  def midpoint(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_midpoint/2)
  end

  @dialyzer {:nowarn_function, midprice: 1}
  @spec midprice([{:high, [number()]} | {:low, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Midpoint Price over period

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MIDPRICE`
  """
  def midprice(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_midprice/3)
  end

  @dialyzer {:nowarn_function, min: 1}
  @spec min([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Lowest value over a specified period

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MIN`
  """
  def min(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_min/2)
  end

  @dialyzer {:nowarn_function, minindex: 1}
  @spec minindex([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [integer() | :nan]} | {:error, term()}
  @doc """
  Index of lowest value over a specified period

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MININDEX`
  """
  def minindex(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_minindex/2)
  end

  @dialyzer {:nowarn_function, minmax: 1}
  @spec minmax([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, min :: [number() | :nan], max :: [number() | :nan]} | {:error, term()}
  @doc """
  Lowest and highest values over a specified period

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `min`
  - `max`

  ---
  TA-LIB src `TA_MINMAX`
  """
  def minmax(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_minmax/2)
  end

  @dialyzer {:nowarn_function, minmaxindex: 1}
  @spec minmaxindex([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, min_idx :: [integer() | :nan], max_idx :: [integer() | :nan]} | {:error, term()}
  @doc """
  Indexes of lowest and highest values over a specified period

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `min_idx`
  - `max_idx`

  ---
  TA-LIB src `TA_MINMAXINDEX`
  """
  def minmaxindex(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_minmaxindex/2)
  end

  @dialyzer {:nowarn_function, minus_di: 1}
  @spec minus_di([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Minus Directional Indicator

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `14`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MINUS_DI`
  """
  def minus_di(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_minus_di/4)
  end

  @dialyzer {:nowarn_function, minus_dm: 1}
  @spec minus_dm([{:high, [number()]} | {:low, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Minus Directional Movement

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `time_period` (default `14`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MINUS_DM`
  """
  def minus_dm(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_minus_dm/3)
  end

  @dialyzer {:nowarn_function, mom: 1}
  @spec mom([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Momentum

  ---
  Inputs
  - `values`
  - `time_period` (default `10`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MOM`
  """
  def mom(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_mom/2)
  end

  @dialyzer {:nowarn_function, mult: 1}
  @spec mult([{:values0, [number()]} | {:values1, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Arithmetic Mult

  ---
  Inputs
  - `values0`
  - `values1`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_MULT`
  """
  def mult(params) do
    params
    |> Executer.new()
    |> Executer.load(:values0, :double_array)
    |> Executer.load(:values1, :double_array)
    |> Executer.call(&Nif.nif_mult/2)
  end

  @dialyzer {:nowarn_function, natr: 1}
  @spec natr([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Normalized Average True Range

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `14`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_NATR`
  """
  def natr(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_natr/4)
  end

  @dialyzer {:nowarn_function, nvi: 1}
  @spec nvi([{:close, [number()]} | {:volume, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Negative Volume Index

  ---
  Inputs
  - `close`: Close Price List
  - `volume`: Volume List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_NVI`
  """
  def nvi(params) do
    params
    |> Executer.new()
    |> Executer.load(:close, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.call(&Nif.nif_nvi/2)
  end

  @dialyzer {:nowarn_function, obv: 1}
  @spec obv([{:values, [number()]} | {:volume, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  On Balance Volume

  ---
  Inputs
  - `values`
  - `volume`: Volume List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_OBV`
  """
  def obv(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.call(&Nif.nif_obv/2)
  end

  @dialyzer {:nowarn_function, percentb: 1}
  @spec percentb([
          {:values, [number()]}
          | {:time_period, pos_integer()}
          | {:nb_dev_up, number()}
          | {:nb_dev_dn, number()}
          | {:ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Bollinger Bands %B

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Time period (between `2` and `10000`)
  - `nb_dev_up` (default `2.0`): Deviation multiplier for upper band (between `-3.0e37` and `3.0e37`)
  - `nb_dev_dn` (default `2.0`): Deviation multiplier for lower band (between `-3.0e37` and `3.0e37`)
  - `ma_type` (default `:sma`): Type of Moving Average

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_PERCENTB`
  """
  def percentb(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 10000})
    |> Executer.load(:nb_dev_up, :double, %{default: 2.0, min: -3.0e37, max: 3.0e37})
    |> Executer.load(:nb_dev_dn, :double, %{default: 2.0, min: -3.0e37, max: 3.0e37})
    |> Executer.load(:ma_type, :ma_type, %{default: :sma})
    |> Executer.call(&Nif.nif_percentb/5)
  end

  @dialyzer {:nowarn_function, percentile: 1}
  @spec percentile([
          {:values, [number()]} | {:time_period, pos_integer()} | {:percentile, number()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Percentile (nearest rank)

  ---
  Inputs
  - `values`
  - `time_period` (default `100`): Number of bars in the window (between `2` and `10000`)
  - `percentile` (default `50.0`): Percentile to report (between `0.0` and `100.0`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_PERCENTILE`
  """
  def percentile(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 100, min: 2, max: 10000})
    |> Executer.load(:percentile, :double, %{default: 50.0, min: 0.0, max: 100.0})
    |> Executer.call(&Nif.nif_percentile/3)
  end

  @dialyzer {:nowarn_function, percentrank: 1}
  @spec percentrank([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Percent Rank

  ---
  Inputs
  - `values`
  - `time_period` (default `100`): Time period (between `2` and `10000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_PERCENTRANK`
  """
  def percentrank(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 100, min: 2, max: 10000})
    |> Executer.call(&Nif.nif_percentrank/2)
  end

  @dialyzer {:nowarn_function, plus_di: 1}
  @spec plus_di([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Plus Directional Indicator

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `14`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_PLUS_DI`
  """
  def plus_di(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_plus_di/4)
  end

  @dialyzer {:nowarn_function, plus_dm: 1}
  @spec plus_dm([{:high, [number()]} | {:low, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Plus Directional Movement

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `time_period` (default `14`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_PLUS_DM`
  """
  def plus_dm(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_plus_dm/3)
  end

  @dialyzer {:nowarn_function, ppo: 1}
  @spec ppo([
          {:values, [number()]}
          | {:fast_period, pos_integer()}
          | {:slow_period, pos_integer()}
          | {:ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Percentage Price Oscillator

  ---
  Inputs
  - `values`
  - `fast_period` (default `12`): Period of the fast MA (between `2` and `10000`)
  - `slow_period` (default `26`): Period of the slow MA (between `2` and `10000`)
  - `ma_type` (default `:ema`): Type of Moving Average

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_PPO`
  """
  def ppo(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:fast_period, :integer, %{default: 12, min: 2, max: 10000})
    |> Executer.load(:slow_period, :integer, %{default: 26, min: 2, max: 10000})
    |> Executer.load(:ma_type, :ma_type, %{default: :ema})
    |> Executer.call(&Nif.nif_ppo/4)
  end

  @dialyzer {:nowarn_function, pso: 1}
  @spec pso([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:fast_k_period, pos_integer()}
          | {:ema_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Premier Stochastic Oscillator

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `fast_k_period` (default `8`): Time period for building the Fast-K line (between `1` and `100000`)
  - `ema_period` (default `5`): Period of each of the two smoothing passes (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_PSO`
  """
  def pso(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:fast_k_period, :integer, %{default: 8, min: 1, max: 100_000})
    |> Executer.load(:ema_period, :integer, %{default: 5, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_pso/5)
  end

  @dialyzer {:nowarn_function, psy: 1}
  @spec psy([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Psychological Line

  ---
  Inputs
  - `values`
  - `time_period` (default `12`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_PSY`
  """
  def psy(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 12, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_psy/2)
  end

  @dialyzer {:nowarn_function, pvi: 1}
  @spec pvi([{:close, [number()]} | {:volume, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Positive Volume Index

  ---
  Inputs
  - `close`: Close Price List
  - `volume`: Volume List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_PVI`
  """
  def pvi(params) do
    params
    |> Executer.new()
    |> Executer.load(:close, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.call(&Nif.nif_pvi/2)
  end

  @dialyzer {:nowarn_function, pvo: 1}
  @spec pvo([
          {:volume, [number()]}
          | {:fast_period, pos_integer()}
          | {:slow_period, pos_integer()}
          | {:ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Percentage Volume Oscillator

  ---
  Inputs
  - `volume`: Volume List
  - `fast_period` (default `12`): Period of the fast MA (between `2` and `10000`)
  - `slow_period` (default `26`): Period of the slow MA (between `2` and `10000`)
  - `ma_type` (default `:ema`): Type of Moving Average

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_PVO`
  """
  def pvo(params) do
    params
    |> Executer.new()
    |> Executer.load(:volume, :double_array)
    |> Executer.load(:fast_period, :integer, %{default: 12, min: 2, max: 10000})
    |> Executer.load(:slow_period, :integer, %{default: 26, min: 2, max: 10000})
    |> Executer.load(:ma_type, :ma_type, %{default: :ema})
    |> Executer.call(&Nif.nif_pvo/4)
  end

  @dialyzer {:nowarn_function, pvt: 1}
  @spec pvt([{:close, [number()]} | {:volume, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Price Volume Trend

  ---
  Inputs
  - `close`: Close Price List
  - `volume`: Volume List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_PVT`
  """
  def pvt(params) do
    params
    |> Executer.new()
    |> Executer.load(:close, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.call(&Nif.nif_pvt/2)
  end

  @dialyzer {:nowarn_function, qstick: 1}
  @spec qstick([{:open, [number()]} | {:close, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Qstick

  ---
  Inputs
  - `open`: Open Price List
  - `close`: Close Price List
  - `time_period` (default `10`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_QSTICK`
  """
  def qstick(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_qstick/3)
  end

  @dialyzer {:nowarn_function, rma: 1}
  @spec rma([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Wilder's Smoothed Moving Average

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_RMA`
  """
  def rma(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_rma/2)
  end

  @dialyzer {:nowarn_function, roc: 1}
  @spec roc([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Rate of change : ((price/prevPrice)-1)*100

  ---
  Inputs
  - `values`
  - `time_period` (default `10`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ROC`
  """
  def roc(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_roc/2)
  end

  @dialyzer {:nowarn_function, rocp: 1}
  @spec rocp([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Rate of change Percentage: (price-prevPrice)/prevPrice

  ---
  Inputs
  - `values`
  - `time_period` (default `10`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ROCP`
  """
  def rocp(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_rocp/2)
  end

  @dialyzer {:nowarn_function, rocr: 1}
  @spec rocr([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Rate of change ratio: (price/prevPrice)

  ---
  Inputs
  - `values`
  - `time_period` (default `10`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ROCR`
  """
  def rocr(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_rocr/2)
  end

  @dialyzer {:nowarn_function, rocr100: 1}
  @spec rocr100([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Rate of change ratio 100 scale: (price/prevPrice)*100

  ---
  Inputs
  - `values`
  - `time_period` (default `10`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ROCR100`
  """
  def rocr100(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_rocr100/2)
  end

  @dialyzer {:nowarn_function, rogerssatchell: 1}
  @spec rogerssatchell([
          {:open, [number()]}
          | {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
          | {:annualization, number()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Rogers-Satchell Volatility

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `10`): Number of bars in the window (between `1` and `100000`)
  - `annualization` (default `252.0`): Periods per year; 1 leaves the per-bar figure (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ROGERSSATCHELL`
  """
  def rogerssatchell(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 1, max: 100_000})
    |> Executer.load(:annualization, :double, %{default: 252.0, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_rogerssatchell/6)
  end

  @dialyzer {:nowarn_function, rsi: 1}
  @spec rsi([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Relative Strength Index

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_RSI`
  """
  def rsi(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_rsi/2)
  end

  @dialyzer {:nowarn_function, rvi: 1}
  @spec rvi([
          {:values, [number()]} | {:time_period, pos_integer()} | {:std_dev_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Relative Volatility Index

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period of the Wilder smoothing applied to both legs (between `1` and `100000`)
  - `std_dev_period` (default `10`): Time period of the standard deviation (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_RVI`
  """
  def rvi(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 1, max: 100_000})
    |> Executer.load(:std_dev_period, :integer, %{default: 10, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_rvi/3)
  end

  @dialyzer {:nowarn_function, rvir: 1}
  @spec rvir([
          {:high, [number()]}
          | {:low, [number()]}
          | {:time_period, pos_integer()}
          | {:std_dev_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Relative Volatility Index, refined high/low form

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `time_period` (default `14`): Time period of the Wilder smoothing applied to both indices (between `1` and `100000`)
  - `std_dev_period` (default `10`): Time period of the standard deviation (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_RVIR`
  """
  def rvir(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 1, max: 100_000})
    |> Executer.load(:std_dev_period, :integer, %{default: 10, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_rvir/4)
  end

  @dialyzer {:nowarn_function, rvol: 1}
  @spec rvol([{:volume, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Relative Volume

  ---
  Inputs
  - `volume`: Volume List
  - `time_period` (default `20`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_RVOL`
  """
  def rvol(params) do
    params
    |> Executer.new()
    |> Executer.load(:volume, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_rvol/2)
  end

  @dialyzer {:nowarn_function, sar: 1}
  @spec sar([
          {:high, [number()]}
          | {:low, [number()]}
          | {:acceleration, number()}
          | {:maximum, number()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Parabolic SAR

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `acceleration` (default `0.02`): Acceleration Factor used up to the Maximum value (between `0.0` and `3.0e37`)
  - `maximum` (default `0.2`): Acceleration Factor Maximum value (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SAR`
  """
  def sar(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:acceleration, :double, %{default: 0.02, min: 0.0, max: 3.0e37})
    |> Executer.load(:maximum, :double, %{default: 0.2, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_sar/4)
  end

  @dialyzer {:nowarn_function, sarext: 1}
  @spec sarext([
          {:high, [number()]}
          | {:low, [number()]}
          | {:start_value, number()}
          | {:offset_on_reverse, number()}
          | {:acceleration_init_long, number()}
          | {:acceleration_long, number()}
          | {:acceleration_max_long, number()}
          | {:acceleration_init_short, number()}
          | {:acceleration_short, number()}
          | {:acceleration_max_short, number()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Parabolic SAR - Extended

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `start_value` (default `0.0`): Start value and direction. 0 for Auto, >0 for Long, <0 for Short (between `-3.0e37` and `3.0e37`)
  - `offset_on_reverse` (default `0.0`): Percent offset added/removed to initial stop on short/long reversal (between `0.0` and `3.0e37`)
  - `acceleration_init_long` (default `0.02`): Acceleration Factor initial value for the Long direction (between `0.0` and `3.0e37`)
  - `acceleration_long` (default `0.02`): Acceleration Factor for the Long direction (between `0.0` and `3.0e37`)
  - `acceleration_max_long` (default `0.2`): Acceleration Factor maximum value for the Long direction (between `0.0` and `3.0e37`)
  - `acceleration_init_short` (default `0.02`): Acceleration Factor initial value for the Short direction (between `0.0` and `3.0e37`)
  - `acceleration_short` (default `0.02`): Acceleration Factor for the Short direction (between `0.0` and `3.0e37`)
  - `acceleration_max_short` (default `0.2`): Acceleration Factor maximum value for the Short direction (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SAREXT`
  """
  def sarext(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:start_value, :double, %{default: 0.0, min: -3.0e37, max: 3.0e37})
    |> Executer.load(:offset_on_reverse, :double, %{default: 0.0, min: 0.0, max: 3.0e37})
    |> Executer.load(:acceleration_init_long, :double, %{default: 0.02, min: 0.0, max: 3.0e37})
    |> Executer.load(:acceleration_long, :double, %{default: 0.02, min: 0.0, max: 3.0e37})
    |> Executer.load(:acceleration_max_long, :double, %{default: 0.2, min: 0.0, max: 3.0e37})
    |> Executer.load(:acceleration_init_short, :double, %{default: 0.02, min: 0.0, max: 3.0e37})
    |> Executer.load(:acceleration_short, :double, %{default: 0.02, min: 0.0, max: 3.0e37})
    |> Executer.load(:acceleration_max_short, :double, %{default: 0.2, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_sarext/10)
  end

  @dialyzer {:nowarn_function, sharpe: 1}
  @spec sharpe([
          {:values, [number()]}
          | {:time_period, pos_integer()}
          | {:risk_free_rate, number()}
          | {:annualization, number()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Rolling Sharpe Ratio

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Number of returns in the window (between `2` and `100000`)
  - `risk_free_rate` (default `0.0`): Risk-free return per bar (between `-3.0e37` and `3.0e37`)
  - `annualization` (default `252.0`): Bars per year (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SHARPE`
  """
  def sharpe(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 100_000})
    |> Executer.load(:risk_free_rate, :double, %{default: 0.0, min: -3.0e37, max: 3.0e37})
    |> Executer.load(:annualization, :double, %{default: 252.0, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_sharpe/4)
  end

  @dialyzer {:nowarn_function, si: 1}
  @spec si([
          {:open, [number()]}
          | {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:limit_move, number()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Wilder Swing Index

  ---
  Inputs
  - `open`: Open Price List
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `limit_move` (default `3.0`): Largest one-bar price move the index is scaled against, in price units (between `1.0e-8` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SI`
  """
  def si(params) do
    params
    |> Executer.new()
    |> Executer.load(:open, :double_array)
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:limit_move, :double, %{default: 3.0, min: 1.0e-8, max: 3.0e37})
    |> Executer.call(&Nif.nif_si/5)
  end

  @dialyzer {:nowarn_function, sin: 1}
  @spec sin([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Trigonometric Sin

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SIN`
  """
  def sin(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_sin/1)
  end

  @dialyzer {:nowarn_function, sinh: 1}
  @spec sinh([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Trigonometric Sinh

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SINH`
  """
  def sinh(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_sinh/1)
  end

  @dialyzer {:nowarn_function, skew: 1}
  @spec skew([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Rolling Skewness

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `3` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SKEW`
  """
  def skew(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 3, max: 100_000})
    |> Executer.call(&Nif.nif_skew/2)
  end

  @dialyzer {:nowarn_function, sma: 1}
  @spec sma([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Simple Moving Average

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SMA`
  """
  def sma(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_sma/2)
  end

  @dialyzer {:nowarn_function, smi: 1}
  @spec smi([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
          | {:fast_period, pos_integer()}
          | {:slow_period, pos_integer()}
          | {:signal_period, pos_integer()}
        ]) :: {:ok, smi :: [number() | :nan], smi_signal :: [number() | :nan]} | {:error, term()}
  @doc """
  Stochastic Momentum Index

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `13`): Period of the high/low range (between `2` and `100000`)
  - `fast_period` (default `2`): Period of the second smoothing, applied to the first (between `2` and `100000`)
  - `slow_period` (default `25`): Period of the first smoothing, applied to the raw momentum (between `2` and `100000`)
  - `signal_period` (default `9`): Smoothing for the signal line (period length) (between `2` and `100000`)

  ---
  Outputs
  - `smi`
  - `smi_signal`

  ---
  TA-LIB src `TA_SMI`
  """
  def smi(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 13, min: 2, max: 100_000})
    |> Executer.load(:fast_period, :integer, %{default: 2, min: 2, max: 100_000})
    |> Executer.load(:slow_period, :integer, %{default: 25, min: 2, max: 100_000})
    |> Executer.load(:signal_period, :integer, %{default: 9, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_smi/7)
  end

  @dialyzer {:nowarn_function, sortino: 1}
  @spec sortino([
          {:values, [number()]}
          | {:time_period, pos_integer()}
          | {:mar, number()}
          | {:annualization, number()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Rolling Sortino Ratio

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Number of returns in the window (between `2` and `100000`)
  - `mar` (default `0.0`): Minimum acceptable return per bar (between `-3.0e37` and `3.0e37`)
  - `annualization` (default `252.0`): Bars per year (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SORTINO`
  """
  def sortino(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 100_000})
    |> Executer.load(:mar, :double, %{default: 0.0, min: -3.0e37, max: 3.0e37})
    |> Executer.load(:annualization, :double, %{default: 252.0, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_sortino/4)
  end

  @dialyzer {:nowarn_function, sqrt: 1}
  @spec sqrt([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Square Root

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SQRT`
  """
  def sqrt(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_sqrt/1)
  end

  @dialyzer {:nowarn_function, sqzmom: 1}
  @spec sqzmom([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:bb_period, pos_integer()}
          | {:nb_dev, number()}
          | {:kc_period, pos_integer()}
          | {:factor_wide, number()}
          | {:factor_normal, number()}
          | {:factor_narrow, number()}
        ]) ::
          {:ok, momentum :: [number() | :nan], squeeze :: [integer() | :nan]} | {:error, term()}
  @doc """
  Squeeze Momentum and Level

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `bb_period` (default `20`): Period of the Bollinger Bands (between `2` and `100000`)
  - `nb_dev` (default `2.0`): Deviation multiplier for both Bollinger Bands (between `0.0` and `3.0e37`)
  - `kc_period` (default `20`): Period of the Keltner Channel, and of the momentum regression (between `2` and `100000`)
  - `factor_wide` (default `2.0`): Keltner width for the widest compression test (between `0.0` and `3.0e37`)
  - `factor_normal` (default `1.5`): Keltner width for the classic squeeze test (between `0.0` and `3.0e37`)
  - `factor_narrow` (default `1.0`): Keltner width for the tightest compression test (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `momentum`
  - `squeeze`

  ---
  TA-LIB src `TA_SQZMOM`
  """
  def sqzmom(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:bb_period, :integer, %{default: 20, min: 2, max: 100_000})
    |> Executer.load(:nb_dev, :double, %{default: 2.0, min: 0.0, max: 3.0e37})
    |> Executer.load(:kc_period, :integer, %{default: 20, min: 2, max: 100_000})
    |> Executer.load(:factor_wide, :double, %{default: 2.0, min: 0.0, max: 3.0e37})
    |> Executer.load(:factor_normal, :double, %{default: 1.5, min: 0.0, max: 3.0e37})
    |> Executer.load(:factor_narrow, :double, %{default: 1.0, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_sqzmom/9)
  end

  @dialyzer {:nowarn_function, ssf: 1}
  @spec ssf([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Ehlers SuperSmoother Filter

  ---
  Inputs
  - `values`
  - `time_period` (default `10`): Critical period (between `1` and `10000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SSF`
  """
  def ssf(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 1, max: 10000})
    |> Executer.call(&Nif.nif_ssf/2)
  end

  @dialyzer {:nowarn_function, stc: 1}
  @spec stc([
          {:values, [number()]}
          | {:fast_period, pos_integer()}
          | {:slow_period, pos_integer()}
          | {:cycle_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Schaff Trend Cycle

  ---
  Inputs
  - `values`
  - `fast_period` (default `23`): Period of the fast EMA (between `2` and `100000`)
  - `slow_period` (default `50`): Period of the slow EMA (between `2` and `100000`)
  - `cycle_period` (default `10`): Window of both stochastic stages (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_STC`
  """
  def stc(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:fast_period, :integer, %{default: 23, min: 2, max: 100_000})
    |> Executer.load(:slow_period, :integer, %{default: 50, min: 2, max: 100_000})
    |> Executer.load(:cycle_period, :integer, %{default: 10, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_stc/4)
  end

  @dialyzer {:nowarn_function, stddev: 1}
  @spec stddev([{:values, [number()]} | {:time_period, pos_integer()} | {:nb_dev, number()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Standard Deviation

  ---
  Inputs
  - `values`
  - `time_period` (default `5`): Time period (between `2` and `100000`)
  - `nb_dev` (default `1.0`): Nb of deviations (between `-3.0e37` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_STDDEV`
  """
  def stddev(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 5, min: 2, max: 100_000})
    |> Executer.load(:nb_dev, :double, %{default: 1.0, min: -3.0e37, max: 3.0e37})
    |> Executer.call(&Nif.nif_stddev/3)
  end

  @dialyzer {:nowarn_function, stoch: 1}
  @spec stoch([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:fast_k_period, pos_integer()}
          | {:slow_k_period, pos_integer()}
          | {:slow_k_ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
          | {:slow_d_period, pos_integer()}
          | {:slow_d_ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) :: {:ok, slow_k :: [number() | :nan], slow_d :: [number() | :nan]} | {:error, term()}
  @doc """
  Stochastic

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `fast_k_period` (default `5`): Time period for building the Fast-K line (between `1` and `100000`)
  - `slow_k_period` (default `3`): Smoothing for making the Slow-K line. Usually set to 3 (between `1` and `10000`)
  - `slow_k_ma_type` (default `:sma`): Type of Moving Average for Slow-K
  - `slow_d_period` (default `3`): Smoothing for making the Slow-D line (between `1` and `10000`)
  - `slow_d_ma_type` (default `:sma`): Type of Moving Average for Slow-D

  ---
  Outputs
  - `slow_k`
  - `slow_d`

  ---
  TA-LIB src `TA_STOCH`
  """
  def stoch(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:fast_k_period, :integer, %{default: 5, min: 1, max: 100_000})
    |> Executer.load(:slow_k_period, :integer, %{default: 3, min: 1, max: 10000})
    |> Executer.load(:slow_k_ma_type, :ma_type, %{default: :sma})
    |> Executer.load(:slow_d_period, :integer, %{default: 3, min: 1, max: 10000})
    |> Executer.load(:slow_d_ma_type, :ma_type, %{default: :sma})
    |> Executer.call(&Nif.nif_stoch/8)
  end

  @dialyzer {:nowarn_function, stochf: 1}
  @spec stochf([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:fast_k_period, pos_integer()}
          | {:fast_d_period, pos_integer()}
          | {:fast_d_ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) :: {:ok, fast_k :: [number() | :nan], fast_d :: [number() | :nan]} | {:error, term()}
  @doc """
  Stochastic Fast

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `fast_k_period` (default `5`): Time period for building the Fast-K line (between `1` and `100000`)
  - `fast_d_period` (default `3`): Smoothing for making the Fast-D line. Usually set to 3 (between `1` and `10000`)
  - `fast_d_ma_type` (default `:sma`): Type of Moving Average for Fast-D

  ---
  Outputs
  - `fast_k`
  - `fast_d`

  ---
  TA-LIB src `TA_STOCHF`
  """
  def stochf(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:fast_k_period, :integer, %{default: 5, min: 1, max: 100_000})
    |> Executer.load(:fast_d_period, :integer, %{default: 3, min: 1, max: 10000})
    |> Executer.load(:fast_d_ma_type, :ma_type, %{default: :sma})
    |> Executer.call(&Nif.nif_stochf/6)
  end

  @dialyzer {:nowarn_function, stochrsi: 1}
  @spec stochrsi([
          {:values, [number()]}
          | {:time_period, pos_integer()}
          | {:fast_k_period, pos_integer()}
          | {:fast_d_period, pos_integer()}
          | {:fast_d_ma_type, :sma | :ema | :wma | :dema | :tema | :trima | :kama | :mama | :t3}
        ]) :: {:ok, fast_k :: [number() | :nan], fast_d :: [number() | :nan]} | {:error, term()}
  @doc """
  Stochastic Relative Strength Index

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `100000`)
  - `fast_k_period` (default `5`): Time period for building the Fast-K line (between `1` and `100000`)
  - `fast_d_period` (default `3`): Smoothing for making the Fast-D line. Usually set to 3 (between `1` and `10000`)
  - `fast_d_ma_type` (default `:sma`): Type of Moving Average for Fast-D

  ---
  Outputs
  - `fast_k`
  - `fast_d`

  ---
  TA-LIB src `TA_STOCHRSI`
  """
  def stochrsi(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.load(:fast_k_period, :integer, %{default: 5, min: 1, max: 100_000})
    |> Executer.load(:fast_d_period, :integer, %{default: 3, min: 1, max: 10000})
    |> Executer.load(:fast_d_ma_type, :ma_type, %{default: :sma})
    |> Executer.call(&Nif.nif_stochrsi/5)
  end

  @dialyzer {:nowarn_function, sub: 1}
  @spec sub([{:values0, [number()]} | {:values1, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Arithmetic Subtraction

  ---
  Inputs
  - `values0`
  - `values1`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SUB`
  """
  def sub(params) do
    params
    |> Executer.new()
    |> Executer.load(:values0, :double_array)
    |> Executer.load(:values1, :double_array)
    |> Executer.call(&Nif.nif_sub/2)
  end

  @dialyzer {:nowarn_function, sum: 1}
  @spec sum([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Summation

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SUM`
  """
  def sum(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_sum/2)
  end

  @dialyzer {:nowarn_function, supertrend: 1}
  @spec supertrend([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
          | {:multiplier, number()}
        ]) ::
          {:ok, supertrend :: [number() | :nan], trend :: [integer() | :nan]} | {:error, term()}
  @doc """
  SuperTrend

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `10`): Time period for the Average True Range (between `2` and `100000`)
  - `multiplier` (default `3.0`): ATR multiplier for band width (between `0.0` and `3.0e37`)

  ---
  Outputs
  - `supertrend`
  - `trend`

  ---
  TA-LIB src `TA_SUPERTREND`
  """
  def supertrend(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 10, min: 2, max: 100_000})
    |> Executer.load(:multiplier, :double, %{default: 3.0, min: 0.0, max: 3.0e37})
    |> Executer.call(&Nif.nif_supertrend/5)
  end

  @dialyzer {:nowarn_function, swak_2php: 1}
  @spec swak_2php([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Swiss Army Knife - Two-Pole High-Pass Filter

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Cutoff period (between `2` and `10000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SWAK_2PHP`
  """
  def swak_2php(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 10000})
    |> Executer.call(&Nif.nif_swak_2php/2)
  end

  @dialyzer {:nowarn_function, swak_bp: 1}
  @spec swak_bp([{:values, [number()]} | {:time_period, pos_integer()} | {:delta, number()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Swiss Army Knife - Band-Pass Filter

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Center period (between `5` and `2000`)
  - `delta` (default `0.1`): Half-bandwidth as a fraction of the center period (between `0.05` and `0.5`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SWAK_BP`
  """
  def swak_bp(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 5, max: 2000})
    |> Executer.load(:delta, :double, %{default: 0.1, min: 0.05, max: 0.5})
    |> Executer.call(&Nif.nif_swak_bp/3)
  end

  @dialyzer {:nowarn_function, swak_butter: 1}
  @spec swak_butter([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Swiss Army Knife - Butterworth Filter

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Cutoff period (between `2` and `10000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SWAK_BUTTER`
  """
  def swak_butter(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 10000})
    |> Executer.call(&Nif.nif_swak_butter/2)
  end

  @dialyzer {:nowarn_function, swak_gauss: 1}
  @spec swak_gauss([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Swiss Army Knife - Gaussian Filter

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Cutoff period (between `2` and `10000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SWAK_GAUSS`
  """
  def swak_gauss(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 2, max: 10000})
    |> Executer.call(&Nif.nif_swak_gauss/2)
  end

  @dialyzer {:nowarn_function, swak_hp: 1}
  @spec swak_hp([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Swiss Army Knife - High-Pass Filter

  ---
  Inputs
  - `values`
  - `time_period` (default `20`): Cutoff period (between `5` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_SWAK_HP`
  """
  def swak_hp(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 20, min: 5, max: 100_000})
    |> Executer.call(&Nif.nif_swak_hp/2)
  end

  @dialyzer {:nowarn_function, t3: 1}
  @spec t3([{:values, [number()]} | {:time_period, pos_integer()} | {:v_factor, number()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Triple Exponential Moving Average (T3)

  ---
  Inputs
  - `values`
  - `time_period` (default `5`): Time period (between `1` and `100000`)
  - `v_factor` (default `0.7`): Volume Factor (between `0.0` and `1.0`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_T3`
  """
  def t3(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 5, min: 1, max: 100_000})
    |> Executer.load(:v_factor, :double, %{default: 0.7, min: 0.0, max: 1.0})
    |> Executer.call(&Nif.nif_t3/3)
  end

  @dialyzer {:nowarn_function, tan: 1}
  @spec tan([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Trigonometric Tan

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_TAN`
  """
  def tan(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_tan/1)
  end

  @dialyzer {:nowarn_function, tanh: 1}
  @spec tanh([{:values, [number()]}]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vector Trigonometric Tanh

  ---
  Inputs
  - `values`

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_TANH`
  """
  def tanh(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.call(&Nif.nif_tanh/1)
  end

  @dialyzer {:nowarn_function, tema: 1}
  @spec tema([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Triple Exponential Moving Average

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_TEMA`
  """
  def tema(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_tema/2)
  end

  @dialyzer {:nowarn_function, trange: 1}
  @spec trange([{:high, [number()]} | {:low, [number()]} | {:close, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  True Range

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_TRANGE`
  """
  def trange(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_trange/3)
  end

  @dialyzer {:nowarn_function, trima: 1}
  @spec trima([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Triangular Moving Average

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_TRIMA`
  """
  def trima(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_trima/2)
  end

  @dialyzer {:nowarn_function, trix: 1}
  @spec trix([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  1-day Rate-Of-Change (ROC) of a Triple Smooth EMA

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_TRIX`
  """
  def trix(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_trix/2)
  end

  @dialyzer {:nowarn_function, tsf: 1}
  @spec tsf([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Time Series Forecast

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_TSF`
  """
  def tsf(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_tsf/2)
  end

  @dialyzer {:nowarn_function, tsi: 1}
  @spec tsi([
          {:values, [number()]} | {:first_period, pos_integer()} | {:second_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  True Strength Index

  ---
  Inputs
  - `values`
  - `first_period` (default `25`): Period of the first smoothing, applied to the raw momentum (between `2` and `100000`)
  - `second_period` (default `13`): Period of the second smoothing, applied to the first (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_TSI`
  """
  def tsi(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:first_period, :integer, %{default: 25, min: 2, max: 100_000})
    |> Executer.load(:second_period, :integer, %{default: 13, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_tsi/3)
  end

  @dialyzer {:nowarn_function, typprice: 1}
  @spec typprice([{:high, [number()]} | {:low, [number()]} | {:close, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Typical Price

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_TYPPRICE`
  """
  def typprice(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_typprice/3)
  end

  @dialyzer {:nowarn_function, ulcer: 1}
  @spec ulcer([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Ulcer Index

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `10000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ULCER`
  """
  def ulcer(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 10000})
    |> Executer.call(&Nif.nif_ulcer/2)
  end

  @dialyzer {:nowarn_function, ulcer_roll: 1}
  @spec ulcer_roll([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Ulcer Index, rolling high

  ---
  Inputs
  - `values`
  - `time_period` (default `14`): Time period (between `2` and `10000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ULCER_ROLL`
  """
  def ulcer_roll(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 10000})
    |> Executer.call(&Nif.nif_ulcer_roll/2)
  end

  @dialyzer {:nowarn_function, ultosc: 1}
  @spec ultosc([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period1, pos_integer()}
          | {:time_period2, pos_integer()}
          | {:time_period3, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Ultimate Oscillator

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period1` (default `7`): Number of bars for 1st period. (between `1` and `100000`)
  - `time_period2` (default `14`): Number of bars fro 2nd period (between `1` and `100000`)
  - `time_period3` (default `28`): Number of bars for 3rd period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ULTOSC`
  """
  def ultosc(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period1, :integer, %{default: 7, min: 1, max: 100_000})
    |> Executer.load(:time_period2, :integer, %{default: 14, min: 1, max: 100_000})
    |> Executer.load(:time_period3, :integer, %{default: 28, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_ultosc/6)
  end

  @dialyzer {:nowarn_function, var: 1}
  @spec var([{:values, [number()]} | {:time_period, pos_integer()} | {:nb_dev, number()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Variance

  ---
  Inputs
  - `values`
  - `time_period` (default `5`): Time period (between `1` and `100000`)
  - `nb_dev` (default `1.0`): Nb of deviations (between `-3.0e37` and `3.0e37`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_VAR`
  """
  def var(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 5, min: 1, max: 100_000})
    |> Executer.load(:nb_dev, :double, %{default: 1.0, min: -3.0e37, max: 3.0e37})
    |> Executer.call(&Nif.nif_var/3)
  end

  @dialyzer {:nowarn_function, vhf: 1}
  @spec vhf([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Vertical Horizontal Filter

  ---
  Inputs
  - `values`
  - `time_period` (default `28`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_VHF`
  """
  def vhf(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 28, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_vhf/2)
  end

  @dialyzer {:nowarn_function, vidya: 1}
  @spec vidya([
          {:values, [number()]} | {:time_period, pos_integer()} | {:cmo_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Variable Index Dynamic Average

  ---
  Inputs
  - `values`
  - `time_period` (default `12`): EMA-equivalent smoothing period, alpha = 2/(n+1) (between `1` and `100000`)
  - `cmo_period` (default `9`): Period of the unsmoothed CMO that scales alpha (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_VIDYA`
  """
  def vidya(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 12, min: 1, max: 100_000})
    |> Executer.load(:cmo_period, :integer, %{default: 9, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_vidya/3)
  end

  @dialyzer {:nowarn_function, vortex: 1}
  @spec vortex([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) ::
          {:ok, plus_vi :: [number() | :nan], minus_vi :: [number() | :nan]} | {:error, term()}
  @doc """
  Vortex Indicator

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `14`): Number of bars in the rolling sums (between `1` and `100000`)

  ---
  Outputs
  - `plus_vi`
  - `minus_vi`

  ---
  TA-LIB src `TA_VORTEX`
  """
  def vortex(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_vortex/4)
  end

  @dialyzer {:nowarn_function, vwap: 1}
  @spec vwap([
          {:high, [number()]} | {:low, [number()]} | {:close, [number()]} | {:volume, [number()]}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Volume Weighted Average Price

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `volume`: Volume List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_VWAP`
  """
  def vwap(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.call(&Nif.nif_vwap/4)
  end

  @dialyzer {:nowarn_function, vwma: 1}
  @spec vwma([{:values, [number()]} | {:volume, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Volume Weighted Moving Average

  ---
  Inputs
  - `values`
  - `volume`: Volume List
  - `time_period` (default `30`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_VWMA`
  """
  def vwma(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:volume, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_vwma/3)
  end

  @dialyzer {:nowarn_function, wad: 1}
  @spec wad([{:high, [number()]} | {:low, [number()]} | {:close, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Williams' Accumulation/Distribution

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_WAD`
  """
  def wad(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_wad/3)
  end

  @dialyzer {:nowarn_function, wavetrend: 1}
  @spec wavetrend([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:channel_period, pos_integer()}
          | {:average_period, pos_integer()}
          | {:signal_period, pos_integer()}
        ]) :: {:ok, wt1 :: [number() | :nan], wt2 :: [number() | :nan]} | {:error, term()}
  @doc """
  WaveTrend Oscillator

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `channel_period` (default `10`): Period of the price channel, used by both the average and the deviation (between `2` and `100000`)
  - `average_period` (default `21`): Smoothing for the oscillator line (between `1` and `100000`)
  - `signal_period` (default `4`): Simple average of the oscillator line, making the signal line (between `1` and `100000`)

  ---
  Outputs
  - `wt1`
  - `wt2`

  ---
  TA-LIB src `TA_WAVETREND`
  """
  def wavetrend(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:channel_period, :integer, %{default: 10, min: 2, max: 100_000})
    |> Executer.load(:average_period, :integer, %{default: 21, min: 1, max: 100_000})
    |> Executer.load(:signal_period, :integer, %{default: 4, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_wavetrend/6)
  end

  @dialyzer {:nowarn_function, wclprice: 1}
  @spec wclprice([{:high, [number()]} | {:low, [number()]} | {:close, [number()]}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Weighted Close Price

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_WCLPRICE`
  """
  def wclprice(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.call(&Nif.nif_wclprice/3)
  end

  @dialyzer {:nowarn_function, willr: 1}
  @spec willr([
          {:high, [number()]}
          | {:low, [number()]}
          | {:close, [number()]}
          | {:time_period, pos_integer()}
        ]) :: {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Williams' %R

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `close`: Close Price List
  - `time_period` (default `14`): Time period (between `2` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_WILLR`
  """
  def willr(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:close, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 14, min: 2, max: 100_000})
    |> Executer.call(&Nif.nif_willr/4)
  end

  @dialyzer {:nowarn_function, wma: 1}
  @spec wma([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Weighted Moving Average

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_WMA`
  """
  def wma(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_wma/2)
  end

  @dialyzer {:nowarn_function, zigzag: 1}
  @spec zigzag([
          {:high, [number()]}
          | {:low, [number()]}
          | {:sensitivity, number()}
          | {:min_trend_length, pos_integer()}
        ]) ::
          {:ok, zig_zag :: [number() | :nan], trend :: [integer() | :nan],
           pivot_idx :: [integer() | :nan]}
          | {:error, term()}
  @doc """
  Zig Zag

  ---
  Inputs
  - `high`: High Price List
  - `low`: Low Price List
  - `sensitivity` (default `5.0`): Minimum move away from the current extreme that reverses the leg, in percent (between `0.0` and `100.0`)
  - `min_trend_length` (default `1`): Minimum number of bars between two pivots (between `1` and `100000`)

  ---
  Outputs
  - `zig_zag`
  - `trend`
  - `pivot_idx`

  ---
  TA-LIB src `TA_ZIGZAG`
  """
  def zigzag(params) do
    params
    |> Executer.new()
    |> Executer.load(:high, :double_array)
    |> Executer.load(:low, :double_array)
    |> Executer.load(:sensitivity, :double, %{default: 5.0, min: 0.0, max: 100.0})
    |> Executer.load(:min_trend_length, :integer, %{default: 1, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_zigzag/4)
  end

  @dialyzer {:nowarn_function, zlema: 1}
  @spec zlema([{:values, [number()]} | {:time_period, pos_integer()}]) ::
          {:ok, result :: [number() | :nan]} | {:error, term()}
  @doc """
  Zero-Lag Exponential Moving Average

  ---
  Inputs
  - `values`
  - `time_period` (default `30`): Time period (between `1` and `100000`)

  ---
  Outputs
  - `result`

  ---
  TA-LIB src `TA_ZLEMA`
  """
  def zlema(params) do
    params
    |> Executer.new()
    |> Executer.load(:values, :double_array)
    |> Executer.load(:time_period, :integer, %{default: 30, min: 1, max: 100_000})
    |> Executer.call(&Nif.nif_zlema/2)
  end
end