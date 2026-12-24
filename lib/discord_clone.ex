defmodule DiscordClone do
  @moduledoc """
  Documentation for `DiscordClone`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> DiscordClone.hello()
      :world

  """
  def hello do
    :world
  end

  def greet(""), do: "Hello, stranger!"
  def greet(name), do: "Hello, #{name}!"

  def count([]) do
    0
  end

  def count([_first | rest]) do
    count(rest) + 1
  end

  def tally([]) do
    %{}
  end

  def tally([first | rest]) do
    curr = tally(rest)
    Map.put(curr, first, Map.get(curr, first, 0) + 1)
  end

  def counter(n) do
    receive do
      {:get, from} ->
        send(from, {:count, n})
        counter(n)
      :inc ->
        counter(n + 1)
    end
  end

end
