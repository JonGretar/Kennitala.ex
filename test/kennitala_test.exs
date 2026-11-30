defmodule KennitalaTest do
  use ExUnit.Case
  doctest Kennitala

  test "validity" do
    assert Kennitala.valid?("3108962099") === true
    assert Kennitala.valid?("1111111119") === true
    assert Kennitala.valid?("6503760649") === true
  end

  test "accepts Registers Iceland's test numbers without a calculated check digit" do
    for number <- ~w(281191-3049 020980-4299 040404-4400 100514-8220 241219-8560 300322-8340) do
      assert Kennitala.valid?(number)
      assert Kennitala.type(number) == :individual
    end
  end

  test "invalidity" do
    assert Kennitala.valid?("010101") === false
    assert Kennitala.valid?("Some funky shit") === false
    assert Kennitala.valid?("28119130490") === false
    assert Kennitala.valid?([:a, :b, :c]) === false
  end

  test "removal of non-numeric characters" do
    assert Kennitala.valid?("111111-1119") === true
    assert Kennitala.valid?("111111_1119") === true
    assert Kennitala.valid?("111111 1119") === true
    assert Kennitala.valid?(" 1111111119 ") === true
  end

  test "type checking" do
    assert Kennitala.type("1111111119") === :individual
    assert Kennitala.type("6503760649") === :corporate
  end

  test "birthday calculation" do
    assert Kennitala.get_birthdate("0101011159") === {1901, 1, 1}
    assert Kennitala.get_birthdate("3112991150") === {2099, 12, 31}
    assert Kennitala.get_birthdate("6503760648") === {1876, 3, 25}
    assert Kennitala.get_birthdate("6503760647") === {1776, 3, 25}
  end

  test "birthdate rejects unsupported centuries for individual and corporate numbers" do
    for century <- 1..6 do
      assert Kennitala.get_birthdate("010101115#{century}") == :invalid
      assert Kennitala.get_birthdate("650376064#{century}") == :invalid
    end
  end

  test "birthdate requires ten digits after removing formatting" do
    assert Kennitala.get_birthdate("010101-1159") == {1901, 1, 1}
    assert Kennitala.get_birthdate("010101-159") == :invalid
    assert Kennitala.get_birthdate("010101-11159") == :invalid
  end

  test "birthdate rejects non-binary input" do
    assert Kennitala.get_birthdate(1_111_111_119) == :invalid
  end

  test "birthdate returns the encoded fields without calendar validation" do
    assert Kennitala.get_birthdate("400000-1157") == {1700, 0, 0}
    assert Kennitala.get_birthdate("310299-1159") == {1999, 2, 31}
  end
end
