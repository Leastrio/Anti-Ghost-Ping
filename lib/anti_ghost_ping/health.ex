defmodule AntiGhostPing.Health do
  @behaviour Plug

  import Plug.Conn

  def init(opts), do: opts

  def call(conn, _opts) do
    if connected?(),
      do: send_resp(conn, 200, "ok"),
      else: send_resp(conn, 503, "not connected")
  end

  defp connected?() do
    latencies = Nostrum.Util.get_all_shard_latencies()
    map_size(latencies) > 0 and Enum.all?(Map.values(latencies), &is_integer/1)
  rescue
    _ -> false
  end
end
