defmodule AdventOfCode.Day03 do
  @moduledoc "https://adventofcode.com/2026/day/3"

  def find_hash_positions(line) do
    line
    |> String.trim()
    |> String.graphemes()
    |> Enum.with_index()
    |> Enum.filter(&(elem(&1, 0) == "#"))
    |> Enum.map(&elem(&1, 1))
  end

  def find_horizontal_lines(line) do
    hash_positions = find_hash_positions(line)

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
    all_locations = Enum.map(parse(input), &find_horizontal_lines(&1))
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

  def find_all_hash_positions(lines) do
    lines
    |> Enum.with_index()
    |> Enum.flat_map(fn {line, x} ->
      find_hash_positions(line)
      |> Enum.map(fn y -> {x, y} end)
    end)
  end

  def find_all_lines(lines) do
    positions = find_all_hash_positions(lines)

    positions
    |> Enum.with_index()
    |> Enum.flat_map(fn {current, x} ->
      Enum.drop(positions, x + 1)
      |> Enum.map(fn next -> {current, next} end)
    end)
    |> Enum.map(fn {a, b} ->
      nil
    end)
  end

  def part2(input) do
    all_lines =
      parse(input)
      |> find_all_lines()

    IO.inspect(Enum.count(all_lines))

    # all_lines
    # |> Enum.with_index()
    # |> Enum.flat_map(fn {{{cx1, cy1}, {cx2, cy2}}, i} ->
    #   Enum.drop(all_lines, i + 1)
    #   |> Enum.map(fn {{nx1, ny1}, {nx2, ny2}} ->
    #     if cx1 == nx1 && cx2 == nx2 do
    #       true
    #     else
    #       false
    #     end
    #   end)
    # end)
    # |> Enum.filter(&(&1 == true))
    # |> Enum.count()
  end

  defp parse(input), do: String.split(input, "\n", trim: true)
end
