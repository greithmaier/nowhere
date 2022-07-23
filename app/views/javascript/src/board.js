import BoardMesh from './board_mesh.js';

var THREE = require('three');

import { GLTFLoader } from 'three/examples/jsm/loaders/GLTFLoader';


// update BoardMesh data on receiving update via action cable broadcast
board.updateDataOnReceiveBroadcast = (data) => {
  // try to match received mesh to an existing one
  data.objects.forEach(new_mesh => {
    let found = false;
    board.meshes.forEach(existing_mesh => {
      if (existing_mesh.name == new_mesh.name) {
        found = true;
        // update position
        existing_mesh.position.set(new_mesh.x, new_mesh.y, new_mesh.z);
        existing_mesh.rotation.set(new_mesh.rot_x, new_mesh.rot_y, new_mesh.rot_z);
        existing_mesh.scale.set(new_mesh.scaling_factor, new_mesh.scaling_factor, new_mesh.scaling_factor);
        existing_mesh.material.color.setHex(new_mesh.color);
        existing_mesh.label = new_mesh.label;
      }
    });
    if (!found) {
      // add mesh if not matched to an existing one
      board.addNewObject(new_mesh.name, new_mesh.three_d_figure_id, new_mesh.x, new_mesh.y, new_mesh.z,
        new_mesh.rot_x, new_mesh.rot_y, new_mesh.rot_z, new_mesh.scaling_factor, new_mesh.color, false, new_mesh.label);
    }
  });
}


board.saveMeshAndCloseModals = () => {
  $("#modal-window").modal('hide');
  board.selectedObject.saveInDB();
}


// reset all modes
board.resetModes = () => {
  board.selectedObject = undefined;
  board.modeRotate = false;
  board.modeRecolor = false;
  board.modeResize = false;
  board.draggableObject = undefined;
  gfx.controls.enable = true;
  gfx.controls.enableRotate  = true;
  $('#toolbox').html('');
}

// add new geometry to scene
// TODO @fs move code to board_mesh constructor?
// TODO refactor monsterlange parameter liste
board.addNewObject = (name, figure_id, x, y, z, rot_x, rot_y, rot_z, scaling_factor, color, markAsSelected = false, label = '') => {
  let geometry, material;

  if (!color) {
    color = util.getRandomColor();
  }

  material = new THREE.MeshPhongMaterial({color: color, shininess: 60});
  app.originalColor = color; // @gr @fs atm nur verwendet für color dialog box -> evtl anders?
  const loader = new GLTFLoader();

  loader.load('/three_d_figures/' + figure_id, function (gltf) {
    geometry = board.traverseGltfGroup(gltf.scene);
    let mesh = new BoardMesh(geometry, material);
    mesh.rotation.set(rot_x, rot_y, rot_z);
    mesh.position.set(x, y, z);
    mesh.scale.set(scaling_factor, scaling_factor, scaling_factor);
    mesh.name = name;
    mesh.isDraggable = true;
    mesh.castShadow = true;
    mesh.figure_id = figure_id;
    mesh.label = label;
    gfx.scene.add(mesh);
    board.meshes.push(mesh);

    if (markAsSelected) {
      board.selectedObject = mesh;
      board.draggableObject = mesh;
      mesh.markAsSelectedObject();
    }
  }, undefined, function (error) {
    console.error(error);
  });
}

// recursive magic - gltf loader doesnt return geometry directly, but multiple nested groups instead
board.traverseGltfGroup = (group_or_child_obj) => {
  if (group_or_child_obj.type == 'Mesh') {
    return group_or_child_obj.geometry;
  } else {
    for (let i = 0; i < group_or_child_obj.children.length; i++) {
      let mesh_child = board.traverseGltfGroup(group_or_child_obj.children[i]);
      if (mesh_child) return mesh_child;
    }
  }
}
