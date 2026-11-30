defmodule DatlumServerWeb.Router do
  use DatlumServerWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", DatlumServerWeb do
    pipe_through :api
  end
end
