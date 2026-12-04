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
    assert find_horizontal_lines("#..#") == [{0, 3}]
    assert find_horizontal_lines("...#..#") == [{3, 6}]
    assert find_horizontal_lines("#..#..#") == [{0, 3}, {0, 6}, {3, 6}]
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

  @p """
  #.....
  ...#..
  """

  @f """
  oxooo
  oooox
  ooooo
  xoooo
  oooxo
  """

  # { {0, 1}, {1, 4} }
  # { {3, 0}, {4, 3} }
  @pd """
  .#...
  ....#
  .....
  #....
  ...#.
  """

  test "all" do
    split = String.split(@p, "\n", trim: true)
    assert find_all_hash_positions(split) == [{0, 0}, {1, 3}]
  end

  test "i am too lazy" do
    split = String.split(@p, "\n", trim: true)
    assert find_all_lines(split) == [{{0, 0}, {1, 3}}]
  end

  @tag :skip
  test "part2 example" do
    assert part2(@example) == :expected_answer
  end
end
