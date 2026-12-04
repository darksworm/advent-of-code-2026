defmodule AdventOfCode.Day04Test do
  use ExUnit.Case, async: true

  import AdventOfCode.Day04

  test "min_instructions" do
    assert min_instructions("rgbrgbrgbr") == 3
    assert min_instructions("?rv") == 2
    assert min_instructions("o??v???y") == 5
    assert min_instructions("??bg?v??") == 4
    assert min_instructions("??b?????") == 1
    assert min_instructions("???") == 1
  end

  @tag :skip
  test "part2 example" do
    assert part2(@example) == :expected_answer
  end
end
