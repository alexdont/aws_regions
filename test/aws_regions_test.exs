defmodule AwsRegionsTest do
  use ExUnit.Case
  doctest AwsRegions

  test "list/0 returns all regions with geography data" do
    regions = AwsRegions.list()
    assert length(regions) == 34

    region = Enum.find(regions, &(&1.code == "us-east-1"))
    assert region.name == "US East (N. Virginia)"
    assert region.geography == "United States of America"
    assert region.continent == "North America"
  end

  test "codes/0 returns all region codes" do
    codes = AwsRegions.codes()
    assert "us-east-1" in codes
    assert "eu-west-1" in codes
    assert "mx-central-1" in codes
  end

  test "get/1 returns a region by code" do
    assert {:ok, region} = AwsRegions.get("eu-central-1")
    assert region.name == "Europe (Frankfurt)"
    assert region.geography == "Germany"
    assert region.continent == "Europe"

    assert :error = AwsRegions.get("invalid")
  end

  test "continents/0 returns sorted unique continents" do
    continents = AwsRegions.continents()
    assert continents == ["Africa", "Asia Pacific", "Europe", "Middle East", "North America", "South America"]
  end

  test "by_continent/1 filters regions by continent" do
    european = AwsRegions.by_continent("Europe")
    assert length(european) == 8
    assert Enum.all?(european, &(&1.continent == "Europe"))

    assert AwsRegions.by_continent("invalid") == []
  end
end
