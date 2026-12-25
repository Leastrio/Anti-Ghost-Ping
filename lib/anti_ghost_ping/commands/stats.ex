defmodule AntiGhostPing.Commands.Stats do
  import Nostrum.Struct.Embed

  def description, do: "Bot Stats"
  def options, do: []
  def permissions, do: :noone

  def slash_command(interaction, _) do
    :ok = Nostrum.Api.Interaction.create_response(interaction, %{type: 5})
    top = Nostrum.Cache.GuildCache.fold([], fn guild, acc -> 
      [{{guild.member_count || 0, guild.id}, guild} | acc]
      |> Enum.sort(:desc)
      |> Enum.take(5)
    end)

    embed = %Nostrum.Struct.Embed{}
            |> put_color(16711712)
            |> fill_fields(top)

    {:edit, {:embed, embed}}
  end


  def fill_fields(embed, []), do: embed
  def fill_fields(embed, [{{count, _}, guild} | rest]) do
    embed
    |> put_field("#{count}", guild.name)
    |> fill_fields(rest)
  end
end
