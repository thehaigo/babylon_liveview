defmodule Babylon do
  use Application
  @env Mix.env()
  def config_dir() do
    case(@env) do
      :test ->
        "tmp"

      _ ->
        {path, _} =
          Code.eval_string("Path.join([Desktop.OS.home(), dir, app])",
            dir: ".config",
            app: "babylon"
          )

        path
    end
  end

  @app Mix.Project.config()[:app]
  def start(:normal, []) do
    File.mkdir_p!(config_dir())

    Application.put_env(:babylon, Babylon.Repo,
      database: Path.join(config_dir(), "/database.sq3")
    )

    :session = :ets.new(:session, [:named_table, :public, read_concurrency: true])

    children = [
      Babylon.Repo,
      {Phoenix.PubSub, name: Babylon.PubSub},
      {Finch, name: Babylon.Finch},
      BabylonWeb.Endpoint
    ]

    opts = [strategy: :one_for_one, name: Babylon.Supervisor]
    {:ok, sup} = Supervisor.start_link(children, opts)

    Babylon.Repo.migration()

    {:ok, {_ip, port}} = Bandit.PhoenixAdapter.server_info(BabylonWeb.Endpoint, :http)

    {:ok, _} =
      Supervisor.start_child(sup, {
        Desktop.Window,
        [
          app: @app,
          id: BabylonWindow,
          title: "babylon",
          size: {400, 800},
          url: "http://localhost:#{port}"
        ]
      })
  end

  def config_change(changed, _new, removed) do
    BabylonWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
