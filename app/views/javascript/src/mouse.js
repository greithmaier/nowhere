var THREE = require('three');

app.clickMouse = new THREE.Vector2();
app.moveMouse = new THREE.Vector2();

/**
 * Event handling for UI
 */
app.onButtonClick = async (event) => {
  // store position of mouse click for mouse move eventhandling later
  app.MousedownX = event.clientX;
  app.MousedownY = event.clientY;
  switch (event.target.id) {
    case 'id_create_mesh':
      let three_d_figure_id = $('.selected-figure').first().attr('id');
      let mesh_id = util.generateMeshID(three_d_figure_id);
      board.addNewObject(mesh_id, three_d_figure_id, 0, 0, 0, (-1) * Math.PI * 0.5, 0, 0, 100, null, true);
    case 'id_cancel':
      $("#modal-window").modal('hide');
      break;
    case 'id_rotate':
      board.modeRotate = true;
      $('#toolbox').html('');
      break;
    case 'id_resize':
      board.modeResize = true;
      $('#toolbox').html('');
      break;
    case 'id_move':
      board.draggableObject = board.selectedObject;
      $('#toolbox').html('');
      break;
  }
}

// Checks if the user is 'holding' an object. If true, app.updates object's location based on mouse position
// @fs TODO move?
app.dragObject = () => {
  // If 'holding' an object, move the object
  if (board.draggableObject) {
    gfx.raycaster.setFromCamera(app.moveMouse, gfx.camera);
    const found = gfx.raycaster.intersectObjects(gfx.scene.children);
    if (found.length) {
      for (let obj3d of found) {
        if (!obj3d.object.isDraggable) {
          board.draggableObject.position.x = obj3d.point.x;
          board.draggableObject.position.z = obj3d.point.z;
          break;
        }
      }
    }
  }
};

// Allows user to pick up and drop objects on-click events
app.onMouseDown = (event) => {
  app.MouseDragged = false;
  app.DragStartX = event.clientX;
  app.DragStartY = event.clientY;

  let rightClick = event.button == 2;
  if (rightClick) {
    $('.mesh-label').remove();

    // @gr: die nächsten 4 zeielen zusammen mit den gleichen 4 zeilen aus onMouseClick in Methode reinrefactoren!
    app.clickMouse.x = (event.clientX / window.innerWidth) * 2 - 1;
    app.clickMouse.y = - (event.clientY / window.innerHeight) * 2 + 1;
    gfx.raycaster.setFromCamera(app.clickMouse, gfx.camera);
    const found = gfx.raycaster.intersectObjects(gfx.scene.children, true);

    if (found.length && found[0].object.isDraggable) {
      var fadeDelay = 2500;
      var fadeDuration = 1000;
      var div = $('<div class="mesh-label">')
                  .css({
                      "left": event.pageX + 'px',
                      "top": event.pageY + 'px'
                  })
                  .append($('<p>' + found[0].object.label + '</p>'))
                  .appendTo(document.body);
      setTimeout(function() {
          div.addClass('fade-out');
          setTimeout(function() { div.remove(); }, fadeDuration);
      }, fadeDelay);

      // @gr: show label perspektivisch on Mouse Over implementieren, fadeOut drinnen lassen, ist geil :)
    }
  }
}

// Allows user to pick up and drop objects on-click events
app.onMouseClick = (event) => {

  // if the mouse was dragged before it was released, don't do anything
  let dragDistance = Math.sqrt(Math.pow(app.DragStartX - event.clientX, 2) + Math.pow(app.DragStartY - event.clientY, 2))
  console.log("drag start x: ", app.DragStartX)
  console.log("event x: ", event.clientX)
  console.log("drag distance: ", dragDistance)
  if (app.MouseDragged && dragDistance > 15) {
    return
  }

  // @fs code from here on in new board. function?
  // If an element is selected right now, de-select it
  if (board.selectedObject) {
    board.selectedObject.markAsDeSelectedObject(); // before saving so the mesh has its original color
    if (board.modeRotate || board.modeResize || board.draggableObject || board.modeRecolor) {
      board.selectedObject.saveInDB();
    }
    board.resetModes(); // after save so we can check the modes in if above
    $("#modal-window").modal('hide');
    return;
  }

  // if not holding object for position/rotate and not selected: check if a new object was selected
  app.clickMouse.x = (event.clientX / window.innerWidth) * 2 - 1;
  app.clickMouse.y = - (event.clientY / window.innerHeight) * 2 + 1;
  gfx.raycaster.setFromCamera(app.clickMouse, gfx.camera);
  const found = gfx.raycaster.intersectObjects(gfx.scene.children, true);
  if (found.length && found[0].object.isDraggable) {
    board.selectedObject = found[0].object;
    found[0].object.markAsSelectedObject();

    // load toolbox from server (send mouse position)
    $.get('/toolbox?x=' + event.clientX + '&y=' + event.clientY);

    gfx.controls.enable = false;
    gfx.controls.enableRotate  = false;
  }
}

// Constantly updates the mouse location for use in `dragObject()`
app.onMouseMove = (event) => {
  app.MouseDragged = true;
  if (board.draggableObject) {
    app.moveMouse.x = (event.clientX / window.innerWidth) * 2 - 1;
    app.moveMouse.y = - (event.clientY / window.innerHeight) * 2 + 1;
  } else {
    // for rotate and scale: calculate a value in a range from 0 to 1 based on the distance of the mouse from the initial button click
    app.moveMouse.x = (event.clientX - app.MousedownX) / (window.innerWidth / 2);
    app.moveMouse.y = -1 * (event.clientY - app.MousedownY) / (window.innerWidth / 2);
  }

  if (board.modeRotate) {
    board.selectedObject.rotation.set((-1) * Math.PI * 0.5, 0, app.moveMouse.x * 5);

  } else if (board.modeResize) {
    let mouseDelta = 500 * Math.sqrt(Math.pow(app.moveMouse.x, 2) + Math.pow(app.moveMouse.y, 2));
    board.selectedObject.scale.set(mouseDelta, mouseDelta, mouseDelta);

  } else if (board.draggableObject) {
    app.dragObject(); // Updates the objects postion every time the mouse moves
  }
}
