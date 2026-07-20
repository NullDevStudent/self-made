// Check if the current room we just entered is a gameplay room and NOT the title menu
if (room != rm_menu && room != rm_options && room != rm_controls) {
    // Only load stats if we came here via clicking the Continue button
    if (file_exists("save_data.ini") && room_get_name(room) != "rm_game") {
        scr_load_game();
    }
}
// use scr_save_game() when adding the save system