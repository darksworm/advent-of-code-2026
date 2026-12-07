defmodule AdventOfCode.Day07Test do
  use ExUnit.Case, async: true

  import AdventOfCode.Day07

  # Paste the example input from the puzzle description here.
  @example """
  B is +17,-161 from A
  A is at 10606,13707
  C is -91,+60 from D
  E is at 10379,13888
  G is +0,-0 from H
  SHOVEL is between F and C
  F is at 9960,13817
  D is between E and B
  """

  # we want to follow the trail back from SHOVEL,
  # to all the instructions that are being referenced
  # until all the paths end up in a, b
  #
  # we have to keep in mind that some of the sub-paths
  # will overlap with others.

  @parse_test_input """
  A is at 10606,13707
  B is +17,-161 from A
  SHOVEL is between F and C
  D is between E and B
  """

  test "parse the motherfucker" do
    assert(
      list_structured(@parse_test_input) == [
        {"A", :absolute, [10606, 13707]},
        {"B", :relative, ["A", 17, -161]},
        {"SHOVEL", :between, ["F", "C"]},
        {"D", :between, ["E", "B"]}
      ]
    )
  end

  test "locate the relevant inputs" do
    assert(
      list_structured(@example)
      |> into_map()
      |> remove_irrelevant_paths
      |> Map.has_key?("G") == false
    )
  end

  test "solve for relative references to absolute locations" do
    assert(
      %{
        "A" => {:absolute, [0, 0]},
        "B" => {:relative, ["A", 20, 20]},
        "C" => {:relative, ["A", 10, 10]},
        "D" => {:relative, ["B", 20, 20]},
        "P" => {:between, ["A", "D"]}
      }
      |> solve_relative() ==
        %{
          "A" => {:absolute, [0, 0]},
          "B" => {:absolute, [20, 20]},
          "C" => {:absolute, [10, 10]},
          "D" => {:absolute, [40, 40]},
          "P" => {:between, ["A", "D"]}
        }
    )
  end

  test "solve for in-betweeners" do
    assert(
      %{
        "P" => {:relative, ["A", 10, 5]},
        "A" => {:absolute, [0, 0]},
        "B" => {:between, ["A", "C"]},
        "C" => {:between, ["A", "D"]},
        "D" => {:absolute, [40, 40]}
      }
      |> solve_between() ==
        %{
          "A" => {:absolute, [0, 0]},
          "B" => {:absolute, [10, 10]},
          "C" => {:absolute, [20, 20]},
          "D" => {:absolute, [40, 40]},
          "P" => {:relative, ["A", 10, 5]}
        }
    )
  end

  @part1_example """
  A is at 10606,13707
  B is +17,-161 from A
  C is -91,+60 from D
  E is at 10379,13888
  G is +0,-0 from H
  SHOVEL is between F and C
  F is at 9960,13817
  D is between E and B
  """

  test "part1 example" do
    assert part1(@example) == [10185, 13797]
  end

  @tag :skip
  test "part2 example" do
    assert part2(@example) == :expected_answer
  end
end
