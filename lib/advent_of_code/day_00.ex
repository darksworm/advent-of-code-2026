defmodule AdventOfCode.Day00 do
  @moduledoc """
  Day 0: Cocoa Break (practice puzzle)

  The Elves' drink machine logs every order as `<drink> <cups>`, one per line.
  A negative number means cups were returned.

  Part 1: How many cups were served in total (all drinks, all lines)?
  Part 2: Which drink has the highest total? Answer with its name.
  """

  def parse_one_line(line) do
    [first, second] = String.split(line, " ")
    {first, String.to_integer(second)}
  end

  def part1(input) do
    parse(input)
    |> Enum.map(&parse_one_line(&1))
    |> Enum.map(&elem(&1, 1))
    |> Enum.sum()
  end

  def part2(input) do
    parse(input)
    |> Enum.map(&parse_one_line(&1))
    |> Enum.reduce(%{}, fn {product, count}, acc ->
      Map.update(acc, product, count, &(&1 + count))
    end)
  end

  defp parse(input), do: String.split(input, "\n", trim: true)
end
