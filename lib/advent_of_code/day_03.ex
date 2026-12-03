defmodule AdventOfCode.Day03 do
  @moduledoc "https://adventofcode.com/2026/day/3"

  def find_lines(line) do
    hash_positions =
      line
      |> String.trim()
      |> String.graphemes()
      |> Enum.with_index()
      |> Enum.filter(&(elem(&1, 0) == "#"))
      |> Enum.map(&elem(&1, 1))

    hash_positions
    |> Enum.with_index()
    |> Enum.flat_map(fn {left_corner_pos, i} ->
      Enum.map(
        Enum.drop(hash_positions, i + 1),
        fn right_corner_pos ->
          {left_corner_pos, right_corner_pos}
        end
      )
    end)
  end

  def part1(input) do
    all_locations = Enum.map(parse(input), &find_lines(&1))
    total_height = length(all_locations)

    all_locations
    |> Enum.with_index()
    |> Enum.flat_map(fn {current_line_locations, i} ->
      Enum.map(current_line_locations, fn current_line_location ->
        width = elem(current_line_location, 1) - elem(current_line_location, 0)

        if total_height - 1 < i + width do
          false
        else
          Enum.at(all_locations, i + width)
          |> Enum.member?(current_line_location)
        end
      end)
    end)
    |> Enum.filter(&(&1 == true))
    |> Enum.count()
  end

  def part2(input) do
    _lines = parse(input)
    nil
  end

  defp parse(input), do: String.split(input, "\n", trim: true)
end
