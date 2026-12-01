defmodule AdventOfCode.Day01Test do
  use ExUnit.Case, async: true

  import AdventOfCode.Day01

  # Paste the example input from the puzzle description here.
  @example """
  10
  5
  5
  5
  2
  2
  3
  3
  7
  9
  """

  test "What do you get if you multiply together the three IDs which appear most often?" do
    assert part1(@example) == 30
  end

  test "What do you get if you multiply together the three IDs which appear least often?" do
    assert part2(@example) == 630
  end
end
