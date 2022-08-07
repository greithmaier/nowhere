let step_x = 1;
let step_z = 1;

app.onDocumentKeyDown = async (event) => {
  let key = event.key;
  let mesh0 = board.meshes[0];
  let mesh1 = board.meshes[1];
  if (!mesh0 || !mesh1) return;

  if (key == 'w') {
    mesh0.speed_x += step_x;
  } else if (key == 's') {
    mesh0.speed_x -= step_x;
  } else if (key == 'a') {
    mesh0.speed_z -= step_z;
  } else if (key == 'd') {
    mesh0.speed_z += step_z;
  } else if (key == 'ArrowUp') {
    mesh1.speed_x += step_x;
  } else if (key == 'ArrowDown') {
    mesh1.speed_x -= step_x;
  } else if (key == 'ArrowLeft') {
    mesh1.speed_z -= step_z;
  } else if (key == 'ArrowRight') {
    mesh1.speed_z += step_z;
  }
};
