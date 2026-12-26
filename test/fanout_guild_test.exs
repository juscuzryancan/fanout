defmodule FanoutGuildTest do
  use ExUnit.Case
  doctest Fanout.Guild

  test "A fresh guild reports an empty member set" do
    pid = Fanout.Guild.start()
    send(pid, {:get_pids, self()})
    assert_receive emptyMemberSet
    assert MapSet.size(emptyMemberSet) == 0
  end

  test "Joining with the same pid results in one joined member" do
    pid = Fanout.Guild.start()

    send(pid, {:join, self()})
    send(pid, {:join, self()})

    send(pid, {:get_pids, self()})
    assert_receive memberSet
    assert MapSet.size(memberSet) == 1
  end

end
