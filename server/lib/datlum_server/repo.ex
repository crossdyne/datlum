defmodule HostwaveServer.Repo do
  use Ecto.Repo,
    otp_app: :hostwave_server,
    adapter: Ecto.Adapters.Postgres
end
