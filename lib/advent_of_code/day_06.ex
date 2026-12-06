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

  def part2(input) do
    _lines = parse(input)
    nil
  end

  defp parse(input), do: String.split(input, "\n", trim: true)
end
