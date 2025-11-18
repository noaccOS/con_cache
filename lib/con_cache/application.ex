defmodule ConCache.Application do
  @moduledoc false

  use Application
  alias Horde.Registry

  def start(_, _) do
    Supervisor.start_link(
      [
        {Registry, [keys: :unique, name: ConCache, members: :auto]}
      ],
      strategy: :one_for_all
    )
  end
end
