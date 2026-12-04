defmodule AdventOfCode.Day04 do
  @moduledoc "https://adventofcode.com/2026/day/4"

  defp merge("?", b), do: b
  defp merge(a, "?"), do: a
  defp merge(a, a), do: a
  defp merge(_, _), do: :mismatch

  def min_instructions(line) do
    graphemes =
      line
      |> String.trim()
      |> String.graphemes()

    Enum.find(1..length(graphemes), fn len ->
      template = List.duplicate("?", len)

      result =
        graphemes
        |> Enum.chunk_every(len, len, template)
        |> Enum.reduce_while(template, fn chunk, acc ->
          merged = Enum.zip_with(acc, chunk, &merge/2)

          if :mismatch in merged,
            do: {:halt, :mismatch},
            else: {:cont, merged}
        end)

      result != :mismatch
    end)
  end

  def part1(input) do
    input
    |> parse()
    |> Enum.map(&min_instructions/1)
    |> Enum.sum()
  end

  def part2(input) do
    input
    |> String.trim()
    |> String.replace("\n", "")
    |> min_instructions()
  end

  defp parse(input), do: String.split(input, "\n", trim: true)
end
