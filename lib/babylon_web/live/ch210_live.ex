defmodule BabylonWeb.Ch210Live do
  use BabylonWeb, :live_view

  def render(assigns) do
    ~H"""
    <script :type={Phoenix.LiveView.ColocatedHook} name=".Viewer">
      BabylonViewer.viewerManager.getViewerPromiseById('babylon').then((viewer) => {
          viewer.onSceneInitObservable.add(() => {
              viewer.sceneManager.camera.radius = 15; // カメラの半径をセット
              viewer.sceneManager.camera.beta = Math.PI / 2.2; // 伏角
          });
          viewer.onEngineInitObservable.add((scene) => {
              viewer.loadModel({
                  url: "https://assets.babylonjs.com/meshes/village.glb"
              });
          });
      });
    </script>
    <div class="p-4">
      <.header>
        Chapter 2-10
        <:actions><.button navigate={~p"/"}>Back</.button></:actions>
      </.header>
    </div>

    <babylon
      id="babylon"
      class="block w-screen h-[88vh]"
      phx-update="ignore"
      phx-hook=".Viewer"
      extends="minimal"
    >
    </babylon>
    """
  end

  def mount(_params, _session, socket) do
    {:ok, socket}
  end
end
