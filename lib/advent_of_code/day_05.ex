defmodule AdventOfCode.Day05 do
  @moduledoc """
  https://adventofcode.com/2026/day/5
  The screen initially displays the value 0. 
  The available buttons (your puzzle input) 
  might be any of the following, where A and B
  are placeholders for numbers:
  [A]: When pressed, appends A to the displayed value.
     (If the displayed value was 0, it is replaced 
     with A instead.) So, if the screen currently 
     shows 0, pushing [3] once would change the 
     value to 3, and pushing it a second time would 
     change the value to 33.
  [*A]: When pressed, multiplies the displayed value 
      by A. If the screen currently shows 0, pushing 
      [*11] once would leave the value as 0; if 
      the screen currently shows 123, pushing [*11] 
      would change the value to 1353.
  [/A]: When pressed, divides the displayed value 
      by A, rounded down. If the screen currently 
      shows 118, pushing [/7] would change the value 
      to 16; pushing [/7] again would change the 
      value to 2.
  [A->B]: When pressed, replaces all instances of A 
        in the displayed value with B. If the screen 
        currently shows 101, pushing [1->8] would 
        change the value to 808. If the screen 
        currently shows 0, pushing [0->8] would 
        change the value to 8.
  [oct]: When pressed, replaces the displayed value 
       with the digits of its octal representation. 
       If the screen currently shows 123, pushing 
       [oct] would change the value to 173; pushing 
       [oct] a second time would change the value to 
       255.
  [bksp]: When pressed, removes the rightmost digit 
        of the displayed value. (If the displayed 
        value only had one digit, the value becomes 
        0 instead.) If the screen currently shows 26, 
        pushing [bksp] would change the value to 2; 
        pushing [bksp] a second time would change the 
        value to 0, and pushing [bksp] again would 
        leave the value as 0.

  Rather than call you every time they want to cook 
  something in the microwave, the Elves would like 
  to know every number that they can reach with 
  at most three button presses (starting from 
  the screen displaying 0).
  """
  def btn(state, "[bksp]") when is_integer(state) and state < 10, do: 0

  def btn(state, "[bksp]") do
    str = Integer.to_string(state)
    length = String.length(str)

    str
    |> String.slice(0, length - 1)
    |> String.to_integer()
  end

  def btn(0, "[*" <> _), do: 0

  def btn(state, <<"[*", multiplier::binary-size(1), "]">>) do
    state * String.to_integer(multiplier)
  end

  def btn(0, "[/" <> _), do: 0

  def btn(state, <<"[/", divisor::binary-size(1), "]">>) do
    div(state, String.to_integer(divisor))
  end

  def btn(0, "[oct]"), do: 0

  def btn(state, "[oct]") do
    state
    |> Integer.to_string(8)
    |> String.to_integer()
  end

  def btn(0, <<"[", num::binary-size(1), "]">>), do: String.to_integer(num)

  def btn(state, <<"[", num::binary-size(1), "]">>) do
    state
    |> Integer.to_string()
    |> Kernel.<>(num)
    |> String.to_integer()
  end

  def btn(state, <<"[", from::binary-size(1), "->", to::binary-size(1), "]">>) do
    state
    |> Integer.to_string()
    |> String.replace(from, to)
    |> String.to_integer()
  end

  def sequences(items, n) do
    Enum.reduce(1..n//1, [[]], fn _, acc ->
      Stream.flat_map(acc, fn seq -> Stream.map(items, &[&1 | seq]) end)
    end)
  end

  def compute(sequence) do
    Enum.reduce(sequence, 0, fn press, state ->
      btn(state, press)
    end)
  end

  def part1(_) do
    ["[bksp]", "[9]", "[2]", "[*5]", "[oct]", "[1->9]", "[0->3]", "[*9]", "[/2]"]
    |> sequences(3)
    |> Stream.map(&compute/1)
    |> Enum.uniq()
    |> Enum.sum()
  end

  def part2(_) do
  end

  defp parse(input), do: String.split(input, "\n", trim: true)
end
