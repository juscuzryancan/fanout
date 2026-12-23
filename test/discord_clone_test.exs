defmodule DiscordCloneTest do
  use ExUnit.Case
  doctest DiscordClone

  test "greets the world" do
    assert DiscordClone.hello() == :world
  end

  test "says hello to a specific name" do
    assert DiscordClone.greet("Ryan") == "Hello, Ryan!"
  end

  test "says hello to a stranger when not provided with a name" do
    assert DiscordClone.greet("") == "Hello, stranger!"
  end

  test "returns length 0 for the length of an empty array" do
    assert DiscordClone.count([]) == 0
  end

  test "returns n for the length of an array with n elements" do
    assert DiscordClone.count([1, 2, 3]) == 3
  end

  test "tally returns the proper object" do
    assert DiscordClone.tally(["ann", "bob", "ann"]) == %{"ann" => 2, "bob" => 1}
  end
end
