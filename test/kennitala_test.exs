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

end
