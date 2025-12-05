defmodule Babylon.Repo do
  use Ecto.Repo,
    otp_app: :babylon,
    adapter: Ecto.Adapters.SQLite3

  def migration do
    migrations()
    |> Enum.sort_by(&elem(&1, 0))
    |> Enum.each(fn {version, mod} ->
      Ecto.Migrator.up(__MODULE__, version, mod)
    end)
  end

  defp migrations do
    {:ok, modules} = :application.get_key(:babylon, :modules)

    Enum.filter(modules, fn mod ->
      Atom.to_string(mod) |> String.contains?("Babylon.Migrations.")
    end)
    |> Enum.map(&{&1.version(), &1})
  end
end
