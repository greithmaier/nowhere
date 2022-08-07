
var THREE = require('three');

import { OrbitControls } from 'three/examples/jsm/controls/OrbitControls';
import { GLTFLoader } from 'three/examples/jsm/loaders/GLTFLoader';

// Global variables
let renderer;

// additional global vars
let camera_x = -1400;
let camera_y = 900;
let camera_z = 1400;
let request_filter = 0;
let max_viewing_distance = 10000;
let background_color = 0x000000;
board.meshes = new Array();

window.initRenderer = () => {

  gfx.camera = new THREE.PerspectiveCamera(50, window.innerWidth / window.innerHeight, 0.1, max_viewing_distance);
  gfx.camera.position.set(camera_x, camera_y, camera_z);

	gfx.scene = new THREE.Scene();
  gfx.scene.background = new THREE.Color(background_color);

	renderer = new THREE.WebGLRenderer({antialias: true});
  renderer.setPixelRatio(window.devicePixelRatio);
  renderer.setSize(window.innerWidth, window.innerHeight);
	renderer.setAnimationLoop(animation);
  renderer.shadowMap.enabled = true;
  renderer.shadowMap.type = THREE.PCFSoftShadowMap
	document.body.appendChild(renderer.domElement);

  // CAMERA MOVEMENT CONTROLS
  gfx.controls = new OrbitControls(gfx.camera, renderer.domElement);
  gfx.controls.target.set(0, 55, 0);
  gfx.controls.enableDamping = true;
  gfx.controls.maxPolarAngle = Math.PI * 0.5;
  gfx.controls.maxDistance = max_viewing_distance * 0.8;
  gfx.controls.update();

  // LIGHTS
  let ambientLight = new THREE.AmbientLight(0xffffff, 0.30);
  let directionalLight = new THREE.DirectionalLight(0xffffff, 1);
  directionalLight.position.set(-300, 500, 1500);
  //directionalLight.castShadow = true;
  directionalLight.shadowDarkness = 0.5;
  directionalLight.shadow.camera.near = 0.5;
  directionalLight.shadow.camera.far = 5000;
  directionalLight.shadow.mapSize.width = 512;
  directionalLight.shadow.mapSize.height = 512;

  const d = 1000;
  directionalLight.shadow.camera.left = - d;
  directionalLight.shadow.camera.right = d;
  directionalLight.shadow.camera.top = d;
  directionalLight.shadow.camera.bottom = - d;

  gfx.scene.add(ambientLight);
  gfx.scene.add(directionalLight);

  // helper = new THREE.CameraHelper(directionalLight.shadow.camera);
  // gfx.scene.add(helper);


  // RAYCASTING (mouse functionality)
  gfx.raycaster = new THREE.Raycaster();

  // FLOOR
  let floor = new THREE.Mesh(
    new THREE.BoxBufferGeometry(1500, 3, 1500),
    new THREE.MeshStandardMaterial({ color: 0x1B8F06 })
  );
  floor.isDraggable = false;
  floor.receiveShadow = true;
  gfx.scene.add(floor);

  // load objects from backend
  $.get( '/scene?board_session_id=' + util.getSessionIDfromURL(), function( data ) {
    $.each(data['objects'], function( _i, obj ) {
      board.addNewObject(obj['name'], obj['three_d_figure_id'], obj['x'], obj['y'], obj['z'], obj['rot_x'], obj['rot_y'], obj['rot_z'], obj['scaling_factor'], obj['color'], false, obj['label']);
    });
  });

  // add event handlers - only after all relevant objects are initialized
  let canvas = document.getElementsByTagName("canvas");
  document.addEventListener('keydown', app.onDocumentKeyDown, false);
  canvas[0].addEventListener('click', app.onMouseClick);
  canvas[0].addEventListener('mousedown', app.onMouseDown);
  document.addEventListener('mousemove', app.onMouseMove);
}

function animation( time ) {
  gfx.controls.update();

  if (board.meshes.length > 0) {
    $.each(board.meshes, function(_i, mesh) {

      mesh.position.x += mesh.speed_x;
      mesh.position.z += mesh.speed_z;

      // @gr: better send in one request for all
      request_filter += 1;
      if (request_filter % 100 == 0) {
        board.action_cable.send({
          name: mesh.name,
          x: mesh.position.x,
          z: mesh.position.z
        });
      }

    });
  }

	renderer.render(gfx.scene, gfx.camera);
  //requestAnimationFrame(animation);
}

// Re-renders the gfx.scene upon window resize
app.onWindowResize = () => {
  gfx.camera.aspect = window.innerWidth / window.innerHeight;
  gfx.camera.updateProjectionMatrix();
  renderer.setSize(window.innerWidth, window.innerHeight);
}
