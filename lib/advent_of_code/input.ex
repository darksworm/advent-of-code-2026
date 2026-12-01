defmodule AdventOfCode.Input do
  @moduledoc """
  Loads puzzle inputs from `inputs/dayNN.txt`.

  Paste your input into the placeholder file for the day, or enable automatic
  download (see README). Downloaded inputs are written into the same file, so
  the server is only hit once per day.
  """

  @doc "Returns the input for `day`. Downloads it if the file is empty and network is allowed."
  def get!(day, year \\ nil) do
    year = year || default_year()
    path = path(day)

    case File.read(path) do
      {:ok, input} when input != "" ->
        input

      _ ->
        if allow_network?() do
          download!(day, year, path)
        else
          raise """
          No input for day #{day}. Paste it into #{path}, or set
          `allow_network?: true` plus a session cookie (see README).
          """
        end
    end
  end

  @doc "Empties the input file for `day` so the next `get!/2` downloads it again. Use sparingly."
  def delete!(day), do: File.write!(path(day), "")

  def path(day) do
    dir = Keyword.get(config(), :dir, "inputs")
    Path.join(dir, "day#{String.pad_leading(to_string(day), 2, "0")}.txt")
  end

  defp download!(day, year, path) do
    url = ~c"https://adventofcode.com/#{year}/day/#{day}/input"

    ssl = [
      verify: :verify_peer,
      cacerts: :public_key.cacerts_get(),
      customize_hostname_check: [match_fun: :public_key.pkix_verify_hostname_match_fun(:https)]
    ]

    case :httpc.request(:get, {url, headers()}, [ssl: ssl], body_format: :binary) do
      {:ok, {{_, 200, _}, _, input}} ->
        File.mkdir_p!(Path.dirname(path))
        File.write!(path, input)
        input

      {:ok, {{_, status, _}, _, body}} ->
        raise "Failed to download day #{day} input (HTTP #{status}): #{body}"

      {:error, reason} ->
        raise "Failed to download day #{day} input: #{inspect(reason)}"
    end
  end

  defp headers do
    cookie = Keyword.get(config(), :session_cookie) || raise "No session cookie configured"

    [
      {~c"user-agent", ~c"advent-of-code-2026 elixir input fetcher"},
      {~c"cookie", String.to_charlist("session=" <> cookie)}
    ]
  end

  defp default_year, do: Keyword.get(config(), :year, 2026)
  defp config, do: Application.get_env(:advent_of_code, __MODULE__, [])
  defp allow_network?, do: Keyword.get(config(), :allow_network?, false)
end
