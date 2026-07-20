function scr_save_game() {
    ini_open("save_data.ini");
    
    // 1. Save Room
    ini_write_string("Progress", "current_room", room_get_name(room));
    
    // 2. Save Position (Only save if an instance of obj_player_file_file_file actually exists)
    if (instance_exists(obj_player_file)) {
        ini_write_real("PlayerPosition", "x_pos", obj_player_file.x);
        ini_write_real("PlayerPosition", "y_pos", obj_player_file.y);
        
        // 3. Save Stats (Replace variables below with your actual game variables)
        ini_write_real("PlayerStats", "health", obj_player_file.hp);
        ini_write_real("PlayerStats", "score", global.player_score);
    }
    
    ini_close();
}

function scr_load_game() {
    if (file_exists("save_data.ini")) {
        ini_open("save_data.ini");
        
        // Load positions and stats back into instance fields if obj_player exists
        if (instance_exists(obj_player_file)) {
            obj_player_file.x  = ini_read_real("PlayerPosition", "x_pos", obj_player_file.x);
            obj_player_file.y  = ini_read_real("PlayerPosition", "y_pos", obj_player_file.y);
            obj_player_file.hp = ini_read_real("PlayerStats", "health", 100);
            
            global.player_score = ini_read_real("PlayerStats", "score", 0);
        }
        
        ini_close();
    }
}
