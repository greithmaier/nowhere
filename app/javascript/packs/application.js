// This file is automatically compiled by Webpack, along with any other files
// present in this directory. You're encouraged to place your actual application logic in
// a relevant structure within app/javascript and only use these pack files to reference
// that code so it'll be compiled.

require("@rails/ujs").start()
require("turbolinks").start()
require("@rails/activestorage").start()

window.app = {}; // generic namespace
window.util = {}; // generic namespace for helper functions
window.board = {}; // namespace for board mechanics
window.ui = {}; // all UI related functionality
window.gfx = {}; // for all global three.js elements

import "bootstrap";
import "../../assets/stylesheets/application";

require("src/utils")
require("channels")
require("jquery")
require("src/main")
require("src/keys")
require("src/mouse")
require("src/board_mesh")
require("src/board")


$( document ).ready(function() {
  window.addEventListener('resize', app.onWindowResize, false);
});
