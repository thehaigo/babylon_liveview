defmodule BabylonWeb.HomeLive do
  use BabylonWeb, :live_view

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <div class="flex flex-col w-1/2 gap-4">
        <.button navigate={~p"/ch101"}>Chapter1-01</.button>
        <.button navigate={~p"/ch103"}>Chapter1-03</.button>
        <.button navigate={~p"/ch201"}>Chapter2-01</.button>
        <.button navigate={~p"/ch203"}>Chapter2-03</.button>
        <.button navigate={~p"/ch210"}>Chapter2-10</.button>
      </div>
    </Layouts.app>
    """
  end
end
