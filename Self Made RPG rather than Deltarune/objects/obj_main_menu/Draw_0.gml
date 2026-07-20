draw_set_font(fnt_menu);
draw_set_valign(fa_middle);

var _gui_width  = display_get_gui_width();
var _gui_height = display_get_gui_height();
var _center_x   = _gui_width / 2;
var _y_start    = _gui_height / 2;

// Draw standard menu selections
for (var i = 0; i < menu_length; i++) {
    var _y_pos = _y_start + (i * op_space);
    draw_set_halign(fa_center);
    
    // Check if the "Continue" row is completely locked out
    if (i == 0 && !file_exists("save_data.ini")) {
        draw_set_color(c_grey); // Dark gray indicates locked
        draw_text(_center_x, _y_pos, "Continue Game");
    } else {
        if (i == menu_index && !confirm_prompt) {
            draw_set_color(c_yellow);
            draw_text(_center_x, _y_pos, "> " + menu_options[i] + " <");
        } else {
            draw_set_color(c_white);
            draw_text(_center_x, _y_pos, menu_options[i]);
        }
    }
}

// Draw the Confirmation Overlay Prompt over the top if active
if (confirm_prompt) {
    // Dim the background screen behind the box slightly
    draw_set_color(c_black);
    draw_set_alpha(0.75);
    draw_rectangle(0, 0, _gui_width, _gui_height, false);
    draw_set_alpha(1.0); // Reset alpha back to normal
    
    // Draw Prompt Box Area
    var _box_w = 500;
    var _box_h = 200;
    draw_set_color(#222222); // Hex dark gray panel background
    draw_rectangle(_center_x - (_box_w/2), (_gui_height/2) - (_box_h/2), _center_x + (_box_w/2), (_gui_height/2) + (_box_h/2), false);
    
    draw_set_color(c_white);
    draw_rectangle(_center_x - (_box_w/2), (_gui_height/2) - (_box_h/2), _center_x + (_box_w/2), (_gui_height/2) + (_box_h/2), true);
    
    // Draw Warn text strings
    draw_set_halign(fa_center);
    draw_set_color(c_yellow);
    draw_text(_center_x, (_gui_height/2) - 40, "Overwrite existing save data?");
    
    // Render YES switch selection option
    draw_set_halign(fa_right);
    if (confirm_index == 0) {
        draw_set_color(c_red); // Bold Red highlights deletion confirm
        draw_text(_center_x - 40, (_gui_height/2) + 30, "> YES <");
    } else {
        draw_set_color(c_white);
        draw_text(_center_x - 40, (_gui_height/2) + 30, "YES");
    }
    
    // Render NO switch selection option
    draw_set_halign(fa_left);
    if (confirm_index == 1) {
        draw_set_color(c_green); // Bold Green highlights safety keep
        draw_text(_center_x + 40, (_gui_height/2) + 30, "> NO <");
    } else {
        draw_set_color(c_white);
        draw_text(_center_x + 40, (_gui_height/2) + 30, "NO");
    }
}
