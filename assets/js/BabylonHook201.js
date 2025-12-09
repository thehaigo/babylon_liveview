import { createAttachment } from "./util";

const BabylonHook201 = {
  mounted() {
    const canvas = document.getElementById("renderCanvas");
    const engine = new BABYLON.Engine(canvas, true);
    const scene = new BABYLON.Scene(engine);
    createAttachment(scene, canvas);
    const ground = buildGround(scene);
    const box = buildBox(scene, "box");
    const roof = buildRoof(scene, "roof");

    const house = BABYLON.Mesh.MergeMeshes(
      [box, roof],
      true, // disposeSource
      false, // allow32BitsIndices
      null, // meshSubclass
      false, // subdivideWithSubMeshes
      true // multiMultiMaterials
    );

    engine.runRenderLoop(() => {
      scene.render();
    });
  },
};

const buildGround = (scene) => {
  const ground = BABYLON.MeshBuilder.CreateGround(
    "ground",
    {
      width: 10,
      height: 10,
    },
    scene
  );

  const groundMat = new BABYLON.StandardMaterial("groundMat");
  groundMat.diffuseColor = new BABYLON.Color3(0, 1, 0);
  ground.material = groundMat;

  return ground;
};

const buildBox = (scene, name) => {
  const faceUV = [];
  faceUV[0] = new BABYLON.Vector4(0.6, 0.0, 1.0, 1.0); //rear face
  faceUV[1] = new BABYLON.Vector4(0.0, 0.0, 0.4, 1.0); //front face
  faceUV[2] = new BABYLON.Vector4(0.4, 0, 0.6, 1.0); //right side
  faceUV[3] = new BABYLON.Vector4(0.4, 0, 0.6, 1.0); //left side

  const box = BABYLON.MeshBuilder.CreateBox(
    name,
    {
      width: 2,
      faceUV: faceUV,
      wrap: true,
    },
    scene
  );
  box.position.y = 0.5;

  const boxMat = new BABYLON.StandardMaterial(`${name}Mat`);
  boxMat.diffuseTexture = new BABYLON.Texture(
    "https://assets.babylonjs.com/environments/semihouse.png"
  );
  box.material = boxMat;

  return box;
};

const buildRoof = (sence, name) => {
  const roof = BABYLON.MeshBuilder.CreateCylinder(
    name,
    {
      diameter: 1.3,
      height: 1.2,
      tessellation: 3,
    },
    sence
  );
  roof.scaling.x = 0.75;
  roof.scaling.y = 2;
  roof.rotation.z = Math.PI / 2;
  roof.position.y = 1.22;

  const roofMat = new BABYLON.StandardMaterial(`${name}Mat`);
  roofMat.diffuseTexture = new BABYLON.Texture(
    "https://assets.babylonjs.com/environments/roof.jpg"
  );

  roof.material = roofMat;

  return roof;
};

export default BabylonHook201;
