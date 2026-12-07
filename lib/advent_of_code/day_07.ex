defmodule AdventOfCode.Day07 do
  @moduledoc "https://adventofcode.com/2026/day/7"

  def part1(input) do
    input
    |> list_structured()
    |> into_map()
    |> remove_irrelevant_paths()
    |> solve()
  end

  def part2(input) do
    _lines = parse(input)
    nil
  end

  def list_structured(lines) do
    parse(lines)
    |> Enum.map(&structured/1)
  end

  def structured(line) do
    [landmark, rest] = String.split(line, " is ", parts: 2)

    cond do
      String.contains?(rest, "between") ->
        [_, letters] = String.split(rest, "between ", parts: 2)
        others = String.split(letters, " and ", parts: 2)

        {landmark, :between, others}

      String.contains?(rest, " from ") ->
        [offset, other] = String.split(rest, " from ", parts: 2)

        coords =
          offset
          |> String.split(",", parts: 2)
          |> Enum.map(&String.to_integer/1)

        {landmark, :relative, [other | coords]}

      String.starts_with?(rest, "at") ->
        coords =
          String.split(rest, "at ", parts: 2)
          |> Enum.at(1)
          |> String.split(",", parts: 2)
          |> Enum.map(&String.to_integer/1)

        {landmark, :absolute, coords}
    end
  end

  def remove_irrelevant_paths(map), do: remove_irrelevant_paths(["SHOVEL"], %{}, map)

  def remove_irrelevant_paths([], seen, _map), do: seen

  def remove_irrelevant_paths([item | rest], seen, map) do
    if Map.has_key?(seen, item) do
      remove_irrelevant_paths(rest, seen, map)
    else
      {how, what} = map[item]

      seen = Map.put(seen, item, map[item])

      new_items =
        cond do
          how == :relative ->
            [hd(what)]

          how == :between ->
            Enum.reduce(what, [], fn key, arr -> arr ++ [key] end)

          true ->
            []
        end

      remove_irrelevant_paths(rest ++ new_items, seen, map)
    end
  end

  def solveable_relative(map) do
    all_abs = Map.filter(map, fn {_, {v, _}} -> v == :absolute end)

    solveable =
      map
      |> Map.filter(fn {_, {v, [ref | _]}} ->
        v == :relative && Map.has_key?(all_abs, ref)
      end)

    solveable
  end

  def solve_relative(map) do
    solveable = solveable_relative(map)

    solved =
      solveable
      |> Enum.reduce(
        %{},
        fn {key, {_, [abs_key, offset_x, offset_y]}}, acc ->
          {_, [x, y]} = map[abs_key]
          Map.put(acc, key, {:absolute, [x + offset_x, y + offset_y]})
        end
      )

    new = Map.merge(map, solved)
    solveable = solveable_relative(new)

    if Kernel.map_size(solveable) > 0 do
      solve_relative(new)
    else
      new
    end
  end

  def solveable_between(map) do
    all_abs = Map.filter(map, fn {_, {v, _}} -> v == :absolute end)

    solveable =
      map
      |> Map.filter(fn {_, {v, _}} -> v == :between end)
      |> Map.filter(fn {_, {v, [abs1, abs2]}} ->
        v == :between &&
          Map.has_key?(all_abs, abs1) &&
          Map.has_key?(all_abs, abs2)
      end)

    solveable
  end

  def solve_between(map) do
    solveable = solveable_between(map)

    solved =
      solveable
      |> Enum.reduce(
        %{},
        fn {key, {_, [abs1, abs2]}}, acc ->
          {_, [x, y]} = map[abs1]
          {_, [x1, y1]} = map[abs2]
          Map.put(acc, key, {:absolute, [div(x + x1, 2), div(y + y1, 2)]})
        end
      )

    new = Map.merge(map, solved)
    solveable = solveable_between(new)

    if Kernel.map_size(solveable) > 0 do
      solve_between(new)
    else
      new
    end
  end

  def solve(map) do
    new =
      map
      |> solve_relative()
      |> solve_between()

    {shovel_pos_type, pos} = new["SHOVEL"]

    if shovel_pos_type == :absolute do
      pos
    else
      solve(new)
    end
  end

  def into_map(structued_list), do: Map.new(structued_list, fn {key, a, b} -> {key, {a, b}} end)

  defp parse(input), do: String.split(input, "\n", trim: true)
end
