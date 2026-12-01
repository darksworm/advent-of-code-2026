# Advent of Code 2026 (Elixir)

Based on [mhanberg/advent-of-code-elixir-starter](https://github.com/mhanberg/advent-of-code-elixir-starter),
trimmed to 12 days (the event length since 2025).

## Setup

```bash
mise install      # Erlang 28 + Elixir 1.20 (see mise.toml)
mix deps.get
mix test
```

## Daily workflow

1. Paste the puzzle's example into `@example` in `test/advent_of_code/day_NN_test.exs`,
   set the expected answer, and remove `@tag :skip`.
2. Solve it in `lib/advent_of_code/day_NN.ex` until `mix test test/advent_of_code/day_NN_test.exs` passes.
3. Put your real input in `inputs/dayNN.txt`, then run `mix dNN.p1` (or `mix dNN.p2`).
   Add `-b` to benchmark with Benchee: `mix d01.p1 -b`.

## Downloading inputs automatically (optional)

Create `config/secrets.exs` (gitignored):

```elixir
import Config

config :advent_of_code, AdventOfCode.Input,
  allow_network?: true,
  session_cookie: "..." # the `session` cookie from adventofcode.com
```

Instead of putting the cookie in the file, you can export `ADVENT_OF_CODE_SESSION_COOKIE`
(you still need `allow_network?: true`).
When `inputs/dayNN.txt` is empty, the input is downloaded once and saved there.
Inputs are gitignored, since Advent of Code asks that they not be shared.
