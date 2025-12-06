defmodule BabylonWeb.Ch103Live do
  use BabylonWeb, :live_view

  def render(assigns) do
    ~H"""
    <div class="p-4">
      <.header>
        Chapter 1-03
        <:actions><.button navigate={~p"/"}>Back</.button></:actions>
      </.header>
    </div>
    <canvas class="w-screen h-[90vh]" id="renderCanvas" phx-hook="BabylonHook103" phx-update="ignore">
    </canvas>
    """
  end

  def mount(_params, _session, socket) do
    {:ok, socket}
  end
end
