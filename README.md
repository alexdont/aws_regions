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

## Usage

```elixir
# List all regions
AwsRegions.list()
# => [%{code: "us-east-1", name: "US East (N. Virginia)", geography: "United States of America", continent: "North America"}, ...]

# Get region codes
AwsRegions.codes()
# => ["us-east-1", "us-east-2", ...]

# Look up a specific region
AwsRegions.get("eu-west-1")
# => {:ok, %{code: "eu-west-1", name: "Europe (Ireland)", geography: "Ireland", continent: "Europe"}}

# Filter by continent
AwsRegions.by_continent("Europe")
# => [%{code: "eu-central-1", ...}, %{code: "eu-west-1", ...}, ...]

# List all continents
AwsRegions.continents()
# => ["Africa", "Asia Pacific", "Europe", "Middle East", "North America", "South America"]

# Get region count
AwsRegions.count()
# => 34
```

## Documentation

Full docs are available at [HexDocs](https://hexdocs.pm/aws_regions).
