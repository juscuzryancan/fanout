defmodule Fanout.Guild do
  def start do
    pids = MapSet.new()
    spawn(fn -> Fanout.Guild.loop(pids) end)
  end

  def loop(pids) do
    receive do
      {:get_pids, asker} ->
        send(asker, pids)
        loop(pids)
      {:join, newPID} ->
        loop(MapSet.put(pids, newPID))
      {:leave, pid} ->
        loop(MapSet.delete(pids, pid))
    end
  end

end
