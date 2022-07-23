
// globally used helper functions
util.getSessionIDfromURL = () => {
  let url_tokens = window.location.href.split("/");
  return url_tokens.pop();
}

// generate id for newly created mesh
util.generateMeshID = (three_d_figure_id) => {
  return three_d_figure_id + Date.now();
}

// for color modal: setter for color for currently selected 
// TODO @fs move to board_mesh
app.updateMeshColor = (new_color) => {
  console.log("setting new mesh color ", new_color)
  if (board.selectedObject) {
    board.selectedObject.material.color.setHex(new_color);
  } else {
    console.warn("WARNING: Call to set color but no object selected")
  }
}

// random color generator
util.getRandomColor = () => {
  var letters = '0123456789ABCDEF';
  var color = '#';
  for (var i = 0; i < 6; i++) {
    color += letters[Math.floor(Math.random() * 16)];
  }
  return color;
}

