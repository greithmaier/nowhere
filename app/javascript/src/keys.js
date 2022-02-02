var xSpeed = 10;
var ySpeed = 10;

function onDocumentKeyDown(event) {
  var key = event.key;
  cube = meshes[1];

  if (key == 'w') {
    camera_z += ySpeed;
  } else if (key == 's') {
    camera_z -= ySpeed;
  } else if (key == 'a') {
    camera_y -= ySpeed;
  } else if (key == 'd') {
    camera_y += ySpeed;
  }
  camera.position.set(camera_x, camera_y, camera_z);
};
