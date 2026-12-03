defmodule AdventOfCode.Day03Test do
  use ExUnit.Case, async: true

  import AdventOfCode.Day03

  # Paste the example input from the puzzle description here.
  @example """
  #...#
  .....
  .....
  .....
  #...#
  """

  test "find lines" do
    assert find_lines("#..#") == [{0, 3}]
    assert find_lines("...#..#") == [{3, 6}]
    assert find_lines("#..#..#") == [{0, 3}, {0, 6}, {3, 6}]
  end

  @e2 """
  #####
  #####
  #####
  #####
  #####
  """

  test "p1" do
    assert part1(@e2) == 30
  end

  @tag :skip
  test "part2 example" do
    assert part2(@example) == :expected_answer
  end
end
