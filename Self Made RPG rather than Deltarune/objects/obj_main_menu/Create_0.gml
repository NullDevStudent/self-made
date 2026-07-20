// Updated options array
menu_options = ["Continue Game", "Start New Game", "Controls", "Options", "Quit"];

// Selection tracking (defaults to Start Game if no save file exists)
menu_index = 1; 
menu_length = array_length(menu_options);

// Layout spacing
op_space = 40; 

// Confirmation prompt tracking state
confirm_prompt = false;
confirm_index = 1; // Defaults to "No" (Safe option)

// Safely initialize global variables if not already done
if (!variable_global_exists("vol_master")) {
    global.vol_master = 0.8;
    global.vol_music  = 0.7;
    global.vol_sfx    = 1.0;
}
