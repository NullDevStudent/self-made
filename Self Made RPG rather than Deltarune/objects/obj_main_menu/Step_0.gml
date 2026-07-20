var _up_key   = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
var _down_key = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
var _left_key  = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
var _right_key = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));
var _select_key = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);

// --- SCENARIO A: CONFIRMATION PROMPT IS ACTIVE ---
if (confirm_prompt) {
    // Navigate Left/Right between Yes and No
    confirm_index += _right_key - _left_key;
    if (confirm_index > 1) confirm_index = 0;
    if (confirm_index < 0) confirm_index = 1;
    
    if (_select_key) {
        if (confirm_index == 0) { // YES - Delete save and start fresh
            if (file_exists("save_data.ini")) {
                file_delete("save_data.ini");
            }
            confirm_prompt = false;
            room_goto(rm_game);
        } else { // NO - Cancel and go back
            confirm_prompt = false;
        }
    }
    exit; // Stop processing normal menu inputs while prompt is open
}

// --- SCENARIO B: NORMAL MENU NAVIGATION ---
menu_index += _down_key - _up_key;
if (menu_index >= menu_length) menu_index = 0;
if (menu_index < 0) menu_index = menu_length - 1;

// Skip "Continue" option entirely if no save exists and player attempts to scroll to it
if (!file_exists("save_data.ini") && menu_index == 0) {
    menu_index = (_down_key) ? 1 : menu_length - 1;
}

if (_select_key) {
    switch(menu_index) {
        case 0: // CONTINUE GAME
            if (file_exists("save_data.ini")) {
                ini_open("save_data.ini");
                var _saved_room_name = ini_read_string("Progress", "current_room", "rm_game");
                ini_close();
                
                var _target_room = asset_get_index(_saved_room_name);
                if (room_exists(_target_room)) {
                    room_goto(_target_room);
                } else {
                    room_goto(rm_game);
                }
            }
            break;
            
        case 1: // START NEW GAME
            if (file_exists("save_data.ini")) {
                confirm_prompt = true; // Open the safety pop-up box
                confirm_index = 1;     // Default choice to "No"
            } else {
                room_goto(rm_game); 
            }
            break;
            
        case 2: // CONTRLS
            room_goto(rm_controls); 
            break;
		
        case 3: // OPTIONS
            room_goto(rm_options); 
            break;
            
        case 4: // QUIT
            game_end(); 
            break;
    }
}
