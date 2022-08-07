var THREE = require('three');

class BoardMesh extends THREE.Mesh {
  constructor(geometry, material) {
    super(geometry, material);
    this.isDraggable = true;
    this.speed_x = 0;
    this.speed_z = 0;
  }

  // send all positions & rotations back to backend
  saveInDB () {
    let color_int = ((255 * this.material.color.r) << 16) + ((255 * this.material.color.g) << 8) + ((255 * this.material.color.b));
    $.post( '/save', {
      'board_session_id': util.getSessionIDfromURL(),
      'objects': JSON.stringify([
        {
        'name': this.name,
        'x': this.position.x,
        'y': this.position.y,
        'z': this.position.z,
        'three_d_figure_id': this.figure_id,
        'rot_x': this.rotation._x,
        'rot_y': this.rotation._y,
        'rot_z': this.rotation._z,
        'scaling_factor': this.scale.x,
        'color': color_int,
        'label': this.label,
        }
      ])
    } );
  }

  // mark object as selected visually
  markAsSelectedObject () {
    app.originalColor = this.material.color.getHex(); // @gr @fs atm nur verwendet für color dialog box -> evtl anders?
    this.material.emissive.setHex(0xfefefe);
  }

  // mark object as de-selected visually
  markAsDeSelectedObject () {
    this.material.emissive.setHex(0x000000);
  }

  // for color modal: setter for color for currently selected
  updateMeshColor (new_color) {
    this.material.color.setHex(new_color);
  }
}

export default BoardMesh;