defmodule HostwaveServerWeb.Router do
  use HostwaveServerWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", HostwaveServerWeb do
    pipe_through :api
  end
end
