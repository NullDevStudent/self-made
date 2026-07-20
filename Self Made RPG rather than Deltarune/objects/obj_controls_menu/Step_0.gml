// Read keyboard return inputs safely
var _back_key = keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_backspace);

if (_back_key) {
    room_goto(rm_menu);
}
