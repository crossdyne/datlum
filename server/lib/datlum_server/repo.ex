defmodule DatlumServer.Repo do
  use Ecto.Repo,
    otp_app: :datlum_server,
    adapter: Ecto.Adapters.Postgres
end
