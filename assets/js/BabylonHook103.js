const BabylonHook103 = {
  mounted() {
    const canvas = document.getElementById("renderCanvas");
    const engine = new BABYLON.Engine(canvas, true);
    const scene = new BABYLON.Scene(engine);
    createAttachment(scene, canvas);
    loadScene(scene);

    engine.runRenderLoop(() => {
      scene.render();
    });
  },
};

const createAttachment = ({ scene, canvas }) => {
  const camera = new BABYLON.ArcRotateCamera(
    "camera",
    -Math.PI / 2,
    Math.PI / 2.5,
    15,
    new BABYLON.Vector3(0, 0, 0),
    scene
  );
  camera.attachControl(canvas, true);
  new BABYLON.HemisphericLight("light", new BABYLON.Vector3(1, 1, 0), scene);
};

const loadScene = (scene) => {
  // モデル読み込み
  BABYLON.SceneLoader.ImportMeshAsync(
    "",
    "https://assets.babylonjs.com/meshes/",
    "both_houses_scene.babylon",
    scene
  ).then((result) => {
    // 読み込みが完了したら
    const house1 = scene.getMeshByName("detached_house");
    house1.position.y = 2; // y 軸方向(↑)に +2
    const house2 = result.meshes[2];
    house2.position.y = 1;
  });
};

export default BabylonHook103;
