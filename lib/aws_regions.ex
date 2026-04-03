defmodule AwsRegions do
  @moduledoc """
  Provides a list of all available AWS regions with geography and continent data.

  All functions return English data by default. Pass `lang: "xx"` to get
  translated region names and geography.

  ## Usage

      AwsRegions.list()
      # => [%{code: "us-east-1", name: "US East (N. Virginia)", geography: "United States of America", continent: "North America"}, ...]

      AwsRegions.list(lang: "zh")
      # => [%{code: "us-east-1", name: "美国东部（弗吉尼亚北部）", geography: "美国", continent: "North America"}, ...]

      AwsRegions.get("us-east-1")
      # => {:ok, %{code: "us-east-1", name: "US East (N. Virginia)", geography: "United States of America", continent: "North America"}}

      AwsRegions.supported_languages()
      # => ["en", "zh"]
  """

  @type region :: %{
          code: String.t(),
          name: String.t(),
          geography: String.t(),
          continent: String.t()
        }

  @regions [
    # North America
    %{code: "us-east-1", name: "US East (N. Virginia)", geography: "United States of America", continent: "North America"},
    %{code: "us-east-2", name: "US East (Ohio)", geography: "United States of America", continent: "North America"},
    %{code: "us-west-1", name: "US West (N. California)", geography: "United States of America", continent: "North America"},
    %{code: "us-west-2", name: "US West (Oregon)", geography: "United States of America", continent: "North America"},
    %{code: "ca-central-1", name: "Canada (Central)", geography: "Canada", continent: "North America"},
    %{code: "ca-west-1", name: "Canada West (Calgary)", geography: "Canada", continent: "North America"},
    %{code: "mx-central-1", name: "Mexico (Central)", geography: "Mexico", continent: "North America"},
    # South America
    %{code: "sa-east-1", name: "South America (São Paulo)", geography: "Brazil", continent: "South America"},
    # Europe
    %{code: "eu-central-1", name: "Europe (Frankfurt)", geography: "Germany", continent: "Europe"},
    %{code: "eu-central-2", name: "Europe (Zurich)", geography: "Switzerland", continent: "Europe"},
    %{code: "eu-west-1", name: "Europe (Ireland)", geography: "Ireland", continent: "Europe"},
    %{code: "eu-west-2", name: "Europe (London)", geography: "United Kingdom", continent: "Europe"},
    %{code: "eu-west-3", name: "Europe (Paris)", geography: "France", continent: "Europe"},
    %{code: "eu-south-1", name: "Europe (Milan)", geography: "Italy", continent: "Europe"},
    %{code: "eu-south-2", name: "Europe (Spain)", geography: "Spain", continent: "Europe"},
    %{code: "eu-north-1", name: "Europe (Stockholm)", geography: "Sweden", continent: "Europe"},
    # Middle East
    %{code: "me-south-1", name: "Middle East (Bahrain)", geography: "Bahrain", continent: "Middle East"},
    %{code: "me-central-1", name: "Middle East (UAE)", geography: "United Arab Emirates", continent: "Middle East"},
    %{code: "il-central-1", name: "Israel (Tel Aviv)", geography: "Israel", continent: "Middle East"},
    # Africa
    %{code: "af-south-1", name: "Africa (Cape Town)", geography: "South Africa", continent: "Africa"},
    # Asia Pacific
    %{code: "ap-south-1", name: "Asia Pacific (Mumbai)", geography: "India", continent: "Asia Pacific"},
    %{code: "ap-south-2", name: "Asia Pacific (Hyderabad)", geography: "India", continent: "Asia Pacific"},
    %{code: "ap-east-1", name: "Asia Pacific (Hong Kong)", geography: "Hong Kong", continent: "Asia Pacific"},
    %{code: "ap-east-2", name: "Asia Pacific (Taipei)", geography: "Taiwan", continent: "Asia Pacific"},
    %{code: "ap-northeast-1", name: "Asia Pacific (Tokyo)", geography: "Japan", continent: "Asia Pacific"},
    %{code: "ap-northeast-2", name: "Asia Pacific (Seoul)", geography: "South Korea", continent: "Asia Pacific"},
    %{code: "ap-northeast-3", name: "Asia Pacific (Osaka)", geography: "Japan", continent: "Asia Pacific"},
    %{code: "ap-southeast-1", name: "Asia Pacific (Singapore)", geography: "Singapore", continent: "Asia Pacific"},
    %{code: "ap-southeast-2", name: "Asia Pacific (Sydney)", geography: "Australia", continent: "Asia Pacific"},
    %{code: "ap-southeast-3", name: "Asia Pacific (Jakarta)", geography: "Indonesia", continent: "Asia Pacific"},
    %{code: "ap-southeast-4", name: "Asia Pacific (Melbourne)", geography: "Australia", continent: "Asia Pacific"},
    %{code: "ap-southeast-5", name: "Asia Pacific (Malaysia)", geography: "Malaysia", continent: "Asia Pacific"},
    %{code: "ap-southeast-6", name: "Asia Pacific (New Zealand)", geography: "New Zealand", continent: "Asia Pacific"},
    %{code: "ap-southeast-7", name: "Asia Pacific (Thailand)", geography: "Thailand", continent: "Asia Pacific"}
  ]

  @region_map Map.new(@regions, fn region -> {region.code, region} end)
  @continents @regions |> Enum.map(& &1.continent) |> Enum.uniq() |> Enum.sort()

  @doc """
  Returns a list of all AWS regions.

  ## Options

    * `:lang` - language code for translation (e.g. `"zh"`). Defaults to English.

  ## Examples

      iex> [first | _] = AwsRegions.list()
      iex> first.code
      "us-east-1"
  """
  @spec list(keyword()) :: [region()] | {:error, :unsupported_language}
  def list(opts \\ []) do
    with {:ok, regions} <- maybe_translate(@regions, opts) do
      regions
    end
  end

  @doc """
  Returns a list of all AWS region codes.

  ## Examples

      iex> "us-east-1" in AwsRegions.codes()
      true
  """
  @spec codes() :: [String.t()]
  def codes, do: Enum.map(@regions, & &1.code)

  @doc """
  Returns a list of all AWS region names.

  ## Examples

      iex> "US East (N. Virginia)" in AwsRegions.names()
      true
  """
  @spec names() :: [String.t()]
  def names, do: Enum.map(@regions, & &1.name)

  @doc """
  Returns a sorted list of all continent groupings.

  ## Examples

      iex> AwsRegions.continents()
      ["Africa", "Asia Pacific", "Europe", "Middle East", "North America", "South America"]
  """
  @spec continents() :: [String.t()]
  def continents, do: @continents

  @doc """
  Returns all regions grouped by continent, sorted alphabetically by continent name.

  Returns a list of `{continent, regions}` tuples.

  ## Options

    * `:lang` - language code for translation (e.g. `"zh"`). Defaults to English.

  ## Examples

      iex> [{continent, regions} | _] = AwsRegions.group_by_continent()
      iex> continent
      "Africa"
      iex> length(regions)
      1
  """
  @spec group_by_continent(keyword()) :: [{String.t(), [region()]}] | {:error, :unsupported_language}
  def group_by_continent(opts \\ []) do
    with {:ok, regions} <- maybe_translate(@regions, opts) do
      regions
      |> Enum.group_by(& &1.continent)
      |> Enum.sort_by(&elem(&1, 0))
    end
  end

  @doc """
  Returns all regions in the given continent.

  ## Options

    * `:lang` - language code for translation (e.g. `"zh"`). Defaults to English.

  ## Examples

      iex> AwsRegions.by_continent("Africa")
      [%{code: "af-south-1", name: "Africa (Cape Town)", geography: "South Africa", continent: "Africa"}]

      iex> AwsRegions.by_continent("invalid")
      []
  """
  @spec by_continent(String.t(), keyword()) :: [region()] | {:error, :unsupported_language}
  def by_continent(continent, opts \\ []) do
    filtered = Enum.filter(@regions, &(&1.continent == continent))

    with {:ok, regions} <- maybe_translate(filtered, opts) do
      regions
    end
  end

  @doc """
  Looks up a region by its code.

  ## Options

    * `:lang` - language code for translation (e.g. `"zh"`). Defaults to English.

  ## Examples

      iex> AwsRegions.get("us-east-1")
      {:ok, %{code: "us-east-1", name: "US East (N. Virginia)", geography: "United States of America", continent: "North America"}}

      iex> AwsRegions.get("invalid")
      :error
  """
  @spec get(String.t(), keyword()) :: {:ok, region()} | :error | {:error, :unsupported_language}
  def get(code, opts \\ []) do
    case Map.fetch(@region_map, code) do
      {:ok, region} ->
        with {:ok, [translated]} <- maybe_translate([region], opts) do
          {:ok, translated}
        end

      :error ->
        :error
    end
  end

  @doc """
  Returns the number of available AWS regions.

  ## Examples

      iex> AwsRegions.count()
      34
  """
  @spec count() :: non_neg_integer()
  def count, do: length(@regions)

  @doc """
  Returns a sorted list of all supported language codes, including `"en"`.

  ## Examples

      iex> "en" in AwsRegions.supported_languages()
      true
  """
  @spec supported_languages() :: [String.t()]
  def supported_languages do
    ["en" | AwsRegions.Translations.supported()] |> Enum.sort()
  end

  defp maybe_translate(regions, opts) do
    case Keyword.get(opts, :lang) do
      nil -> {:ok, regions}
      "en" -> {:ok, regions}
      lang -> translate(regions, lang)
    end
  end

  defp translate(regions, lang) do
    case AwsRegions.Translations.get(lang) do
      {:ok, module} ->
        translations = module.regions()

        translated =
          Enum.map(regions, fn region ->
            case Map.get(translations, region.code) do
              nil -> region
              tr -> %{region | name: tr.name, geography: tr.geography}
            end
          end)

        {:ok, translated}

      :error ->
        {:error, :unsupported_language}
    end
  end
end
