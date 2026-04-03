defmodule AwsRegions do
  @moduledoc """
  Provides a list of all available AWS regions with geography and continent data.

  ## Usage

      AwsRegions.list()
      # => [%{code: "us-east-1", name: "US East (N. Virginia)", geography: "United States of America", continent: "North America"}, ...]

      AwsRegions.codes()
      # => ["us-east-1", "us-east-2", ...]

      AwsRegions.get("us-east-1")
      # => {:ok, %{code: "us-east-1", name: "US East (N. Virginia)", geography: "United States of America", continent: "North America"}}

      AwsRegions.by_continent("Europe")
      # => [%{code: "eu-central-1", name: "Europe (Frankfurt)", geography: "Germany", continent: "Europe"}, ...]

      AwsRegions.continents()
      # => ["Africa", "Asia Pacific", "Europe", "Middle East", "North America", "South America"]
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

  Each region is a map with `:code`, `:name`, `:geography`, and `:continent` keys.
  """
  @spec list() :: [region()]
  def list, do: @regions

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

  ## Examples

      iex> [{continent, regions} | _] = AwsRegions.group_by_continent()
      iex> continent
      "Africa"
      iex> length(regions)
      1
  """
  @spec group_by_continent() :: [{String.t(), [region()]}]
  def group_by_continent do
    @regions
    |> Enum.group_by(& &1.continent)
    |> Enum.sort_by(&elem(&1, 0))
  end

  @doc """
  Returns all regions in the given continent.

  ## Examples

      iex> AwsRegions.by_continent("Africa")
      [%{code: "af-south-1", name: "Africa (Cape Town)", geography: "South Africa", continent: "Africa"}]

      iex> AwsRegions.by_continent("invalid")
      []
  """
  @spec by_continent(String.t()) :: [region()]
  def by_continent(continent) do
    Enum.filter(@regions, &(&1.continent == continent))
  end

  @doc """
  Looks up a region by its code.

  ## Examples

      iex> AwsRegions.get("us-east-1")
      {:ok, %{code: "us-east-1", name: "US East (N. Virginia)", geography: "United States of America", continent: "North America"}}

      iex> AwsRegions.get("invalid")
      :error
  """
  @spec get(String.t()) :: {:ok, region()} | :error
  def get(code) do
    case Map.fetch(@region_map, code) do
      {:ok, _region} = result -> result
      :error -> :error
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
end
