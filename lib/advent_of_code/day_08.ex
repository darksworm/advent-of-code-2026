defmodule AdventOfCode.Day08 do
  @moduledoc "https://adventofcode.com/2026/day/8"

  def part1(_) do
    seed = "pwbtjcvn"
    start = 1344
    len = 16

    gen_str(seed, start + len)
    |> String.slice(start - 1, len)
  end

  def gen_str(seed, target_len) do
    next_str(seed, 0, target_len)
  end

  def next_str(str, last_pos, target_len) do
    chars_to_add =
      str
      |> String.slice(last_pos, last_pos + 1)
      |> String.reverse()

    new_str = str <> chars_to_add

    if String.length(new_str) >= target_len do
      new_str
    else
      next_str(new_str, last_pos + 1, target_len)
    end
  end

  def part2(input) do
    _lines = parse(input)
    nil
  end

  defp parse(input), do: String.split(input, "\n", trim: true)
end
