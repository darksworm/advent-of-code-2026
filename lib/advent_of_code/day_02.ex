defmodule AdventOfCode.Day02 do
  @moduledoc "https://adventofcode.com/2026/day/2"

  def distance_to_next(current, next) do
    pattern = "roygbvroygbv"
    {cur_pos, _} = :binary.match(pattern, current)

    {next_pos, _} =
      :binary.match(
        pattern,
        next,
        scope: {cur_pos + 1, byte_size(pattern) - (cur_pos + 1)}
      )

    next_pos - cur_pos
  end

  def part1(input) do
    input
    |> String.trim()
    |> String.graphemes()
    |> Enum.reduce(%{current: "r", sum: 0}, fn next, state ->
      %{state | current: next, sum: state.sum + distance_to_next(state.current, next)}
    end)
    |> Map.get(:sum)
  end

  def part2(input) do
    input
  end
end
