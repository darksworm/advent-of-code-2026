defmodule AdventOfCode.Day06 do
  @moduledoc "https://adventofcode.com/2026/day/6"

  def part1(input) do
    graph = :digraph.new()

    parse(input)
    |> Enum.each(fn raw ->
      [node, rest] = String.split(raw, "-", parts: 2)
      others = rest |> String.split(",")

      :digraph.add_vertex(graph, node)

      Enum.each(others, fn other ->
        :digraph.add_vertex(graph, other)

        # hack: to make this directional graph not directional, add both directions
        :digraph.add_edge(graph, node, other)
        :digraph.add_edge(graph, other, node)
      end)
    end)

    corners =
      graph
      |> :digraph.vertices()
      |> Enum.filter(fn v ->
        :digraph.in_degree(graph, v) == 2
      end)

    graph
    |> :digraph.vertices()
    |> Enum.find(fn v ->
      corners
      |> Enum.map(&distance(graph, v, &1))
      |> then(&match?([d, d, d, d], &1))
    end)
  end

  def distance(g, from, to) do
    case :digraph.get_short_path(g, from, to) do
      false -> nil
      path -> length(path) - 1
    end
  end

  def part2(_) do
    # 1 47,30
    # 2 29,59
    # 3 56,35

    # |47 - x| + |30 - y| = 9  # distance(graph, "2026", "1")
    # |29 - x| + |59 - y| = 38 # distance(graph, "2026", "2")
    # |56 - x| + |35 - y| = 13 # distance(graph, "2026", "3")

    # some math happens....
    # look i am not a mathematician, I don't know how to compute it, I let google do the math
    # 
    # anyway we are left with five valid locations
    # (43, 35) (44, 36) (45, 37) (46, 38) (47, 39)
    #                              ^ winner winner chicken dinner
    # and without reconstructing the whole grid, idk if we can narrow it down any further.
    # so I picked the correct guess on the 4th try.
  end

  defp parse(input), do: String.split(input, "\n", trim: true)
end
