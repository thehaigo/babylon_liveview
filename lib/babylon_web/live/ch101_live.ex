defmodule BabylonWeb.Ch101Live do
  use BabylonWeb, :live_view

  def render(assigns) do
    ~H"""
    <div class="p-4">
      <.header>
        Chapter 1-01
        <:actions><.button navigate={~p"/"}>Back</.button></:actions>
      </.header>
    </div>
    <canvas class="w-screen h-[88vh]" id="renderCanvas" phx-hook="BabylonHook101" phx-update="ignore">
    </canvas>
    """
  end

  def mount(_params, _session, socket) do
    {:ok, socket}
  end
end
