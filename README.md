# AwsRegions

A simple Elixir library providing a list of all AWS regions with their names, geography, and continent data.

Based on the [official AWS documentation](https://docs.aws.amazon.com/global-infrastructure/latest/regions/aws-regions.html).

## Installation

Add `aws_regions` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:aws_regions, "~> 0.1.0"}
  ]
end
```

## Functions

| Function | Description | Return Type |
|---|---|---|
| `AwsRegions.list()` | Returns all 34 AWS regions | `[%{code, name, geography, continent}]` |
| `AwsRegions.codes()` | Returns all region codes | `["us-east-1", "us-east-2", ...]` |
| `AwsRegions.names()` | Returns all region names | `["US East (N. Virginia)", ...]` |
| `AwsRegions.get(code)` | Looks up a region by code | `{:ok, region}` or `:error` |
| `AwsRegions.count()` | Returns the total number of regions | `34` |
| `AwsRegions.continents()` | Returns all continent groupings | `["Africa", "Asia Pacific", ...]` |
| `AwsRegions.by_continent(name)` | Returns all regions in a continent | `[%{code, name, geography, continent}]` |
| `AwsRegions.group_by_continent()` | Returns all regions grouped by continent | `[{"Africa", [regions]}, {"Asia Pacific", [regions]}, ...]` |

## Region Data Structure

Each region is a map with the following keys:

```elixir
%{
  code: "us-east-1",
  name: "US East (N. Virginia)",
  geography: "United States of America",
  continent: "North America"
}
```

## Usage Examples

```elixir
# List all regions
AwsRegions.list()
# => [%{code: "us-east-1", name: "US East (N. Virginia)", geography: "United States of America", continent: "North America"}, ...]

# Get all region codes
AwsRegions.codes()
# => ["us-east-1", "us-east-2", "us-west-1", ...]

# Get all region names
AwsRegions.names()
# => ["US East (N. Virginia)", "US East (Ohio)", ...]

# Look up a specific region
AwsRegions.get("eu-west-1")
# => {:ok, %{code: "eu-west-1", name: "Europe (Ireland)", geography: "Ireland", continent: "Europe"}}

AwsRegions.get("invalid")
# => :error

# Filter by continent
AwsRegions.by_continent("Europe")
# => [%{code: "eu-central-1", name: "Europe (Frankfurt)", geography: "Germany", continent: "Europe"}, ...]

# List all continents
AwsRegions.continents()
# => ["Africa", "Asia Pacific", "Europe", "Middle East", "North America", "South America"]

# Group all regions by continent
AwsRegions.group_by_continent()
# => [
#   {"Africa", [%{code: "af-south-1", ...}]},
#   {"Asia Pacific", [%{code: "ap-south-1", ...}, ...]},
#   {"Europe", [%{code: "eu-central-1", ...}, ...]},
#   {"Middle East", [...]},
#   {"North America", [...]},
#   {"South America", [...]}
# ]

# Get region count
AwsRegions.count()
# => 34
```

## Documentation

Full docs are available at [HexDocs](https://hexdocs.pm/aws_regions).
