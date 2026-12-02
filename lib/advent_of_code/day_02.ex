defmodule AdventOfCode.Day02 do
  @moduledoc "https://adventofcode.com/2026/day/2"

  @pattern "roygbv"

  def distance_to_next(current, next) do
    pattern = String.duplicate(@pattern, 2)
    {cur_pos, _} = :binary.match(pattern, current)

    next_char_pos = cur_pos + 1

    {next_pos, _} =
      :binary.match(
        pattern,
        next,
        scope: {next_char_pos, byte_size(pattern) - next_char_pos}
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

    [first | rest] = String.graphemes(@pattern)

    ([first] ++ Enum.reverse(rest))
    |> Enum.map(&String.duplicate(&1, Map.get(counts, &1, 0)))
    |> Enum.join()
    |> part1
  end
end
