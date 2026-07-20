draw_set_font(fnt_menu);
draw_set_valign(fa_middle);

var _gui_width  = display_get_gui_width();
var _gui_height = display_get_gui_height();
var _center_x   = _gui_width / 2;
var _start_y    = _gui_height * 0.35;
var _line_space = 50;

draw_set_halign(fa_center);
draw_set_color(c_yellow);
draw_text(_center_x, _gui_height * 0.15, "--- GAME CONTROLS ---");

var _actions = ["Move Up", "Move Down", "Move Left", "Move Right", "Action / Select"];
var _keys    = ["W / Up Arrow", "S / Down Arrow", "A / Left Arrow", "D / Right Arrow", "Space / Enter"];

for (var i = 0; i < array_length(_actions); i++) {
    var _item_y = _start_y + (i * _line_space);
    
    draw_set_halign(fa_right);
    draw_set_color(c_white);
    draw_text(_center_x - 40, _item_y, _actions[i]);
    
    draw_set_halign(fa_left);
    draw_set_color(make_color_rgb(200, 200, 200));
    draw_text(_center_x + 40, _item_y, _keys[i]);
}

draw_set_halign(fa_center);
draw_set_color(c_yellow);
draw_text(_center_x, _gui_height * 0.85, "Press [ESC] or [BACKSPACE] to Go Back");
