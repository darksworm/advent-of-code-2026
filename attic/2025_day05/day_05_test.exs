defmodule AdventOfCode.Day05Test do
  use ExUnit.Case, async: true

  import AdventOfCode.Day05

  # Paste the example input from the puzzle description here.
  @example """
  1-10

  9
  10
  1
  11
  9999
  """

  test "part1 example" do
    assert part1(@example) == 3
  end

  test "part2 example" do
    # assert part2(@example) == 10
    # assert part2("148344845674061-148932885428450\n\n1") == 588_039_754_390
    # assert part2("10-15\n11-14\n\n1") == 6
    assert part2("10-15\n11-14\n9-12\n\n1") == 7
    assert part2("9-12\n11-14\n10-15\n\n1") == 7
    assert part2("9-12\n11-14\n10-15\n10-15\n\n1") == 7
    assert part2("1-10\n5-6\n\n1") == 10
    assert part2("5-6\n1-10\n\n1") == 10
    assert part2("1-9\n1-10\n\n1") == 10
    assert part2("1-11\n1-10\n\n1") == 11
    assert part2("1-10\n1-11\n\n1") == 11
    assert part2("1-10\n1-11\n1-10\n1-200\n1-11\n1-10\n1-11\n\n1") == 200
    assert part2("1-10\n1-11\n1-10\n1-200\n1-11\n1-10\n1-11\n\n1") == 200
    assert part2("1-10\n1-11\n1-10\n1-200\n205-209\n203-205\n\n1") == 207
  end
end

# 1105256059322264
# 560675419629464
# 560675419629464
