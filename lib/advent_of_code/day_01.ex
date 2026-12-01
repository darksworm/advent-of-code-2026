defmodule AdventOfCode.Day01 do
  @moduledoc "https://adventofcode.com/2026/day/1"

  def part1(input) do
    parse(input)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), :desc)
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.map(&String.to_integer(&1))
    |> Enum.product()
  end

  def part2(input) do
    parse(input)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), :asc)
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.map(&String.to_integer(&1))
    |> Enum.product()
  end

  defp parse(input), do: String.split(input, "\n", trim: true)
end
