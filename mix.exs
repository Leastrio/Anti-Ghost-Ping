defmodule AntiGhostPing.MixProject do
  use Mix.Project

  def project do
    [
      app: :anti_ghost_ping,
      version: "0.1.0",
      elixir: "~> 1.14",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:mnesia, :logger, :runtime_tools],
      mod: {AntiGhostPing.Application, []}
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:nostrum, github: "Kraigie/nostrum", ref: "f29c5f525449f3c29dd791c1dbc7c1da9c6f4895"},
      {:ecto_sql, "~> 3.10"},
      {:postgrex, ">= 0.0.0"},
      {:nebulex, "~> 2.5"},
      {:bandit, "~> 1.8"}
    ]
  end
end
