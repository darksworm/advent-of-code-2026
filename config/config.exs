import Config

config :advent_of_code, AdventOfCode.Input,
  year: 2026,
  # Set to true (and provide a cookie) to download inputs automatically.
  allow_network?: false,
  session_cookie: System.get_env("ADVENT_OF_CODE_SESSION_COOKIE")

# Local overrides (e.g. your session cookie). Gitignored.
if File.exists?(Path.join(__DIR__, "secrets.exs")), do: import_config("secrets.exs")

if File.exists?(Path.join(__DIR__, "#{config_env()}.exs")),
  do: import_config("#{config_env()}.exs")
