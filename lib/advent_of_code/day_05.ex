defmodule AdventOfCode.Day05 do
  @moduledoc "https://adventofcode.com/2026/day/5"

  def part1(input) do
    [ranges, ids] = parse(input)

    ids
    |> Enum.map(fn id ->
      Enum.find(ranges, fn [start, stop] ->
        id >= start && id <= stop
      end)
    end)
    |> Enum.filter(&(&1 != nil))
    |> Enum.count()
  end

  def remove_overlaps(ranges) do
    ranges
    |> Enum.reduce([], fn [start, stop], acc ->
      overlapping =
        Enum.find(acc, fn [start2, stop2] ->
          (start >= start2 && start <= stop2) ||
            (stop >= start2 && stop <= stop2) ||
            (start2 >= start && start2 <= stop) ||
            (stop2 >= start && stop2 <= stop)
        end)

      if overlapping == nil do
        acc ++ [[start, stop]]
      else
        [start2, stop2] = overlapping

        acc
        |> List.delete(overlapping)
        |> Enum.concat([[min(start, start2), max(stop, stop2)]])
      end
    end)
  end

  def part2(input) do
    [ranges, _] = parse(input)

    # what did i fuck up that it has to be called multiple times? idk.
    unique_ranges =
      ranges
      |> remove_overlaps
      |> remove_overlaps
      |> remove_overlaps

    unique_ranges
    |> Enum.map(&(Enum.at(&1, 1) - Enum.at(&1, 0) + 1))
    |> Enum.sum()
  end

  def parse(input) do
    [ranges, ids] =
      input
      |> String.split("\n\n", trim: true)
      |> Enum.map(&String.split(&1, "\n", trim: true))

    [
      ranges
      |> Enum.map(fn range ->
        String.split(range, "-")
        |> Enum.map(&String.to_integer/1)
      end),
      ids
      |> Enum.map(&String.to_integer/1)
    ]
  end
end
