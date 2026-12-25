defmodule AntiGhostPing.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    bot_options = %{
      consumer: AntiGhostPing.Consumer,
      intents: [:message_content, :guilds, :guild_messages],
      shards: :auto,
      wrapped_token: fn -> System.fetch_env!("BOT_TOKEN") end
    }

    children = [
      AntiGhostPing.Repo,
      AntiGhostPing.Cache,
      {Nostrum.Bot, bot_options},
      {Bandit, plug: AntiGhostPing.Health, port: 8081, ip: {127, 0, 0, 1}}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: AntiGhostPing.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
