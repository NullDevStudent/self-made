var _up_key    = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
var _down_key  = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
var _left_key  = keyboard_check(vk_left) || keyboard_check(ord("A"));
var _right_key = keyboard_check(vk_right) || keyboard_check(ord("D"));
var _select_key = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);
var _back_key   = keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_backspace);

var _vol_speed = 0.01; 

menu_index += _down_key - _up_key;
if (menu_index >= menu_length) menu_index = 0;
if (menu_index < 0) menu_index = menu_length - 1;

if (menu_index == 0) global.vol_master = clamp(global.vol_master + ((_right_key - _left_key) * _vol_speed), 0.0, 1.0);
if (menu_index == 1) global.vol_music = clamp(global.vol_music + ((_right_key - _left_key) * _vol_speed), 0.0, 1.0);
if (menu_index == 2) global.vol_sfx = clamp(global.vol_sfx + ((_right_key - _left_key) * _vol_speed), 0.0, 1.0);

if (_select_key) {
    switch(menu_index) {
        case 3: 
            keyboard_clear(vk_enter); // Clears key state to fix bleeding
            keyboard_clear(vk_space);
            room_goto(rm_controls);
            break;
            
        case 4: 
            keyboard_clear(vk_enter);
            keyboard_clear(vk_space);
            room_goto(rm_menu);
            break;
    }
}

if (_back_key) {
    keyboard_clear(vk_escape);
    keyboard_clear(vk_backspace);
    room_goto(rm_menu);
}
