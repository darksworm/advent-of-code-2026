defmodule AdventOfCode.Day05Test do
  use ExUnit.Case, async: true

  import AdventOfCode.Day05

  # Paste the example input from the puzzle description here.
  @example """
  """

  @btns """
  [bksp] [9] [2] [*5] [oct] [1->9] [0->3] [*9] [/2]
  """

  test "[bksp] deletes" do
    assert btn(123, "[bksp]") == 12
    assert btn(1, "[bksp]") == 0
    assert btn(0, "[bksp]") == 0
  end

  test "[*n] multiplies" do
    assert btn(1, "[*7]") == 7
    assert btn(0, "[*9]") == 0
  end

  test "[/n] divides, rouding down" do
    assert btn(7, "[/7]") == 1
    assert btn(19, "[/7]") == 2
    assert btn(36, "[/8]") == 4
  end

  test "[oct] octalizes the number" do
    assert btn(123, "[oct]") == 173
    assert btn(173, "[oct]") == 255
  end

  test "[m->n] replaces m with n" do
    assert btn(71717, "[7->3]") == 31313
    assert btn(0, "[0->9]") == 9
  end

  test "[n] appends n" do
    assert btn(6, "[5]") == 65
    assert btn(0, "[7]") == 7
  end

  @tag :skip
  test "part1 example" do
    assert part1(@example) == :expected_answer
  end

  @tag :skip
  test "part2 example" do
    assert part2(@example) == :expected_answer
  end
end
