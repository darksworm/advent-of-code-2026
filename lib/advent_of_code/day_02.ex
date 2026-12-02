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
    counts =
      input
      |> String.trim()
      |> String.graphemes()
      |> Enum.frequencies()

    new_program =
      String.duplicate("r", Map.get(counts, "r", 0)) <>
        String.duplicate("v", Map.get(counts, "v", 0)) <>
        String.duplicate("b", Map.get(counts, "b", 0)) <>
        String.duplicate("g", Map.get(counts, "g", 0)) <>
        String.duplicate("y", Map.get(counts, "y", 0)) <>
        String.duplicate("o", Map.get(counts, "o", 0))

    part1(new_program)
  end
end
