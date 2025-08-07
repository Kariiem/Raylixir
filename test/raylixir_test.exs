defmodule RaylixirTest do
  use ExUnit.Case
  doctest Raylixir

  test "greets the world" do
    assert Raylixir.hello() == :world
  end
end
