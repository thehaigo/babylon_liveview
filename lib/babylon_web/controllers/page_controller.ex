defmodule BabylonWeb.PageController do
  use BabylonWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
