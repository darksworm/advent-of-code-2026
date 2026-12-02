defmodule AdventOfCode.Day02Test do
  use ExUnit.Case, async: true

  import AdventOfCode.Day02

  test "distances" do
    assert distance_to_next("r", "o") == 1
  end

  test "distances_when_looping" do
    assert distance_to_next("v", "r") == 1
  end

  test "distances_when_looping to next" do
    assert distance_to_next("v", "v") == 6
  end

  # Paste the example input from the puzzle description here.
  test "part1 example" do
    assert part1("o") == 1
    assert part1("oy") == 2
    assert part1("obbvb") == 16
  end

  @tag :skip
  test "part2 example" do
    assert part2(@example) == :expected_answer
  end
end
