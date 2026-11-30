import Config

# Configure database
config :datlum_server, DatlumServer.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "datlum_server_dev",
  stacktrace: true,
  show_sensitive_data_on_connection_error: true,
  pool_size: 10

# For development, we disable any cache and enable
# debugging and code reloading.
config :datlum_server, DatlumServerWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}],
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  secret_key_base: "7d2qexjyqiU0HfmRTudBx3c9qFIXXkU5U1fMVq4PWZUF2MYPY9JcEVw3mTKw18Fa"

# Do not include metadata nor timestamps in development logs
config :logger, :default_formatter, format: "[$level] $message\n"

# Set a higher stacktrace during development. Avoid configuring such
# in production as building large stacktraces may be expensive.
config :phoenix, :stacktrace_depth, 20

# Initialize plugs at runtime for faster development compilation
config :phoenix, :plug_init_mode, :runtime
