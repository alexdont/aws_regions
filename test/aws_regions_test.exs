defmodule AwsRegionsTest do
  use ExUnit.Case
  doctest AwsRegions

  test "list/0 returns all regions in English by default" do
    regions = AwsRegions.list()
    assert length(regions) == 34

    region = Enum.find(regions, &(&1.code == "us-east-1"))
    assert region.name == "US East (N. Virginia)"
    assert region.geography == "United States of America"
    assert region.continent == "North America"
  end

  test "list/1 with lang: en returns English (same as default)" do
    assert AwsRegions.list() == AwsRegions.list(lang: "en")
  end

  test "list/1 with unsupported language returns error" do
    assert {:error, :unsupported_language} = AwsRegions.list(lang: "xx")
  end

  test "codes/0 returns all region codes" do
    codes = AwsRegions.codes()
    assert "us-east-1" in codes
    assert "eu-west-1" in codes
    assert "mx-central-1" in codes
  end

  test "get/1 returns a region by code in English" do
    assert {:ok, region} = AwsRegions.get("eu-central-1")
    assert region.name == "Europe (Frankfurt)"
    assert region.geography == "Germany"
    assert region.continent == "Europe"

    assert :error = AwsRegions.get("invalid")
  end

  test "get/2 with unsupported language returns error" do
    assert {:error, :unsupported_language} = AwsRegions.get("us-east-1", lang: "xx")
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

  test "group_by_continent/0 groups all regions" do
    grouped = AwsRegions.group_by_continent()
    assert length(grouped) == 6
    {continent, _regions} = List.first(grouped)
    assert continent == "Africa"
  end

  test "supported_languages/0 returns all 11 languages" do
    langs = AwsRegions.supported_languages()
    assert langs == ["ar", "de", "en", "es", "et", "fr", "hi", "ja", "pt", "ru", "zh"]
  end

  # Translation tests for each language

  test "lang: ar - Arabic" do
    assert {:ok, region} = AwsRegions.get("eu-central-1", lang: "ar")
    assert region.name == "أوروبا (فرانكفورت)"
    assert region.geography == "ألمانيا"
    assert region.code == "eu-central-1"
  end

  test "lang: de - German" do
    assert {:ok, region} = AwsRegions.get("eu-central-1", lang: "de")
    assert region.name == "Europa (Frankfurt)"
    assert region.geography == "Deutschland"
  end

  test "lang: es - Spanish" do
    assert {:ok, region} = AwsRegions.get("eu-central-1", lang: "es")
    assert region.name == "Europa (Fráncfort)"
    assert region.geography == "Alemania"
  end

  test "lang: et - Estonian" do
    assert {:ok, region} = AwsRegions.get("eu-central-1", lang: "et")
    assert region.name == "Euroopa (Frankfurt)"
    assert region.geography == "Saksamaa"
  end

  test "lang: fr - French" do
    assert {:ok, region} = AwsRegions.get("eu-central-1", lang: "fr")
    assert region.name == "Europe (Francfort)"
    assert region.geography == "Allemagne"
  end

  test "lang: hi - Hindi" do
    assert {:ok, region} = AwsRegions.get("eu-central-1", lang: "hi")
    assert region.name == "यूरोप (फ़्रैंकफ़र्ट)"
    assert region.geography == "जर्मनी"
  end

  test "lang: ja - Japanese" do
    assert {:ok, region} = AwsRegions.get("eu-central-1", lang: "ja")
    assert region.name == "欧州（フランクフルト）"
    assert region.geography == "ドイツ"
  end

  test "lang: pt - Portuguese" do
    assert {:ok, region} = AwsRegions.get("eu-central-1", lang: "pt")
    assert region.name == "Europa (Frankfurt)"
    assert region.geography == "Alemanha"
  end

  test "lang: ru - Russian" do
    assert {:ok, region} = AwsRegions.get("eu-central-1", lang: "ru")
    assert region.name == "Европа (Франкфурт)"
    assert region.geography == "Германия"
  end

  test "lang: zh - Chinese" do
    assert {:ok, region} = AwsRegions.get("eu-central-1", lang: "zh")
    assert region.name == "欧洲（法兰克福）"
    assert region.geography == "德国"
  end

  test "translated list preserves region count and codes" do
    for lang <- AwsRegions.supported_languages(), lang != "en" do
      regions = AwsRegions.list(lang: lang)
      assert length(regions) == 34, "#{lang}: expected 34 regions"
      assert Enum.all?(regions, &is_binary(&1.name)), "#{lang}: all names should be strings"
      assert Enum.all?(regions, &is_binary(&1.geography)), "#{lang}: all geography should be strings"
    end
  end

  test "by_continent/2 with translation returns translated regions" do
    european = AwsRegions.by_continent("Europe", lang: "de")
    assert length(european) == 8
    region = Enum.find(european, &(&1.code == "eu-west-2"))
    assert region.name == "Europa (London)"
    assert region.geography == "Vereinigtes Königreich"
  end

  test "group_by_continent/1 with translation returns translated grouped regions" do
    grouped = AwsRegions.group_by_continent(lang: "ja")
    {continent, regions} = List.first(grouped)
    assert continent == "Africa"
    assert hd(regions).name == "アフリカ（ケープタウン）"
  end
end
