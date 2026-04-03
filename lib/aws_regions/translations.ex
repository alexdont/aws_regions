defmodule AwsRegions.Translations do
  @moduledoc """
  Registry of supported translation modules.

  Each translation module must export a `regions/0` function that returns
  a map of `%{region_code => %{name: "...", geography: "..."}}`.
  """

  @languages %{
    "ar" => AwsRegions.Translations.Ar,
    "de" => AwsRegions.Translations.De,
    "es" => AwsRegions.Translations.Es,
    "et" => AwsRegions.Translations.Et,
    "fr" => AwsRegions.Translations.Fr,
    "hi" => AwsRegions.Translations.Hi,
    "ja" => AwsRegions.Translations.Ja,
    "pt" => AwsRegions.Translations.Pt,
    "ru" => AwsRegions.Translations.Ru,
    "zh" => AwsRegions.Translations.Zh
  }

  @doc """
  Returns the translation module for the given language code, or `:error` if unsupported.
  """
  def get(lang), do: Map.fetch(@languages, lang)

  @doc """
  Returns a sorted list of supported language codes (excluding "en" which is the default).
  """
  def supported, do: @languages |> Map.keys() |> Enum.sort()
end
