// obj_ui_menu Step Event
if (keyboard_check_pressed(vk_enter)) {
    switch(menu_choice) {
        case 0: scr_attack(); break;
        case 1: scr_defend(); break;
        case 2: scr_use_item(); break;
        case 3: if (!target_enemy.is_boss) scr_flee(); break;
    }
}
