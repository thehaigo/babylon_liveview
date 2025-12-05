defmodule Babylon.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      BabylonWeb.Telemetry,
      Babylon.Repo,
      {Ecto.Migrator,
       repos: Application.fetch_env!(:babylon, :ecto_repos), skip: skip_migrations?()},
      {DNSCluster, query: Application.get_env(:babylon, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Babylon.PubSub},
      # Start a worker by calling: Babylon.Worker.start_link(arg)
      # {Babylon.Worker, arg},
      # Start to serve requests, typically the last entry
      BabylonWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Babylon.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    BabylonWeb.Endpoint.config_change(changed, removed)
    :ok
  end

  defp skip_migrations?() do
    # By default, sqlite migrations are run when using a release
    System.get_env("RELEASE_NAME") == nil
  end
end
