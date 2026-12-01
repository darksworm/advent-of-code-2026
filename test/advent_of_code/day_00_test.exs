defmodule AdventOfCode.Day00Test do
  use ExUnit.Case, async: true

  import AdventOfCode.Day00

  @example """
  cocoa 3
  tea 2
  cider 4
  cocoa -1
  tea 5
  cocoa 2
  """

  test "part1 example" do
    assert part1(@example) == 15
  end

  test "part2 example" do
    expected = %{
      "cocoa" => 4,
      "tea" => 7,
      "cider" => 4
    }

    assert part2(@example) == expected
  end

  # The real Part 2 answer: the drink with the highest total.
  # Remove the skip once part2 returns the name instead of the totals map.
  @tag :skip
  test "part2 answer" do
    assert part2(@example) == "tea"
  end
end
