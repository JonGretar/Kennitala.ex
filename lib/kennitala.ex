defmodule Kennitala do
  @moduledoc ~S"""
  Elixir library for validating and handling the Icelandic [Kennitala](https://en.wikipedia.org/wiki/Kennitala)
  national identity number.

  Kennitala are 10 digit numbers.

   * 6 digits designate the birthday of a person in a DDMMYY manner. If a Kennitala holder is a corporate entity
   then 4 is added to the first digit.
   * 3 digits follow the date. The last of these was historically a check digit.
   * 1 digit representing the century. 9 for 1900, 0 for 2000.

  It's common to represent the Kennitala with a hyphen after the first 6 digits (ie. 111111-1119) and it is supported
  by this library.
  """


  @typedoc """
  Tuple with {Year, Month, Day}
  """
  @type date_tuple :: {pos_integer(), non_neg_integer(), non_neg_integer()}

  @doc ~S"""
  Checks that the input contains ten digits after non-numeric characters are removed.
  Does not check the encoded date, a checksum, or whether the number was issued.

      iex> Kennitala.valid?("1111111119")
      true
  """
  @spec valid?(String.t) :: boolean()
  def valid?(kennitala) when is_binary(kennitala), do: kennitala |> validity
  def valid?(_), do: false

  @doc ~S"""
  Extracts the encoded `{year, month, day}`, subtracting 40 from the day for
  corporate numbers. The date is not checked for calendar validity.

  Returns `:invalid` for non-binary input, for input that does not contain ten
  digits after non-digits are removed, or for an unsupported century digit.
  The supported digits are 7 (1700s), 8 (1800s), 9 (1900s), and 0 (2000s).

      iex> Kennitala.get_birthdate("0102031129")
      {1903, 2, 1}
  """
  @spec get_birthdate(term()) :: date_tuple() | :invalid
  def get_birthdate(kennitala) when is_binary(kennitala) do
    case tokenize(kennitala) do
      [d1, d2, m1, m2, y1, y2, _, _, _, c] when c in [7, 8, 9, 0] ->
        day = calc_date(d1, d2)
        {calc_date(y1, y2, c), calc_date(m1, m2), if(day >= 40, do: day - 40, else: day)}

      _ ->
        :invalid
    end
  end
  def get_birthdate(_), do: :invalid


  @doc ~S"""
  Get the type of kennitala.

      iex> Kennitala.type("1111111119")
      :individual
  """
  @spec type(String.t) :: :individual | :corporate
  def type(kennitala) do
    tokenized = tokenize(kennitala)
    if (validity(tokenized)) do
      case hd(tokenized) do
        x when x >= 4 -> :corporate
        _ -> :individual
      end
    end
  end

  defp tokenize(kennitala) do
    kennitala
      |> String.split("")
      |> Enum.filter(&(String.match?(&1, ~r/[\d]/)))
      |> Enum.map(&String.to_integer/1)
  end

  defp validity(kennitala) when is_binary(kennitala), do: validity(tokenize(kennitala))
  defp validity(digits) when length(digits) == 10, do: true
  defp validity(_), do: false


  defp calc_date(e, i), do: e * 10 + i
  defp calc_date(e, i, 7), do: 1700 + calc_date(e, i)
  defp calc_date(e, i, 8), do: 1800 + calc_date(e, i)
  defp calc_date(e, i, 9), do: 1900 + calc_date(e, i)
  defp calc_date(e, i, 0), do: 2000 + calc_date(e, i)

end
