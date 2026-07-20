draw_set_font(fnt_menu);
draw_set_valign(fa_middle);

var _gui_width  = display_get_gui_width();
var _gui_height = display_get_gui_height();
var _center_x   = _gui_width / 2;
var _start_y    = _gui_height * 0.3;

draw_set_halign(fa_center);
draw_set_color(c_yellow);
draw_text(_center_x, _gui_height * 0.15, "--- SETTINGS OPTIONS ---");

for (var i = 0; i < menu_length; i++) {
    var _item_y = _start_y + (i * op_space);
    
    if (i == menu_index) {
        draw_set_color(c_yellow);
    } else {
        draw_set_color(c_white);
    }
    
    if (i <= 2) {
        draw_set_halign(fa_right);
        var _label = (i == menu_index) ? "> " + options[i] : options[i];
        draw_text(_center_x - 50, _item_y, _label);
        
        var _target_val = 0;
        if (i == 0) _target_val = global.vol_master;
        if (i == 1) _target_val = global.vol_music;
        if (i == 2) _target_val = global.vol_sfx;
        
        draw_set_halign(fa_left);
        var _percentage = string(round(_target_val * 100)) + "%";
        draw_text(_center_x + 50, _item_y, _percentage);
        
        var _bar_fill = "";
        var _bar_segments = round(_target_val * 10);
        repeat(_bar_segments) { _bar_fill += "|"; }
        draw_text(_center_x + 130, _item_y, " [" + _bar_fill + "]");
        
    } else {
        draw_set_halign(fa_center);
        var _nav_label = (i == menu_index) ? "> " + options[i] + " <" : options[i];
        draw_text(_center_x, _item_y, _nav_label);
    }
}

draw_set_halign(fa_center);
draw_set_color(make_color_rgb(210, 210, 210));
draw_text(_center_x, _gui_height * 0.85, "Use W/S or Arrows to Scroll. A/D to Adjust Volume values.");
