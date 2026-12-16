
/// scr_shop_create()

function scr_shop_create()
{
    // ==================================================
    // GENERAL SETUP
    // ==================================================

    audio_stop_all();

    t_x = camera_get_view_x(view_camera[0]);
    t_y = camera_get_view_y(view_camera[0]);

    depth = -1;


    // ==================================================
    // SHOPKEEPER
    // ==================================================

    shop_keeper_image_index = 0;
    shop_keeper_current_sprite = shop_keeper_idle;
	shop_keeper_home_x = shop_keeper_x;
	shop_keeper_target_x = shop_keeper_home_x - 40;


    // ==================================================
    // MAIN MENU
    // ==================================================

    selected_button = 0;
    button_count = 4;


    // ==================================================
    // BUYING
    // ==================================================

    confirm_buy = false;
    soul_buy = 0;
    buying_mode = false;
    menu_shop_pos = -90;


    // ==================================================
    // SELLING
    // ==================================================

    sell_mode = false;
    selected_option_sell = 0;
    selected_sell = 0;
    selected_an_option_sell = false;

    array_lenght = 12 - count_non_empty_elements(global.items_dark);
    array_sell = global.items_dark;

    item_height = 25;
    view_height = 150;
    view_width = 250;

    view_x = t_x + 20;
    view_y = t_y + 140;

    viewport_surface = surface_create(view_width, view_height);

    last_y = 0;
    scroll_y = 0;

    global.value = 0;
    value = 0;
    eaten = false;


    // ==================================================
    // INVENTORY SPACE
    // ==================================================

    length = array_length(global.items_dark);
    longness_save = array_length(global.items_dark_save);

    empty_longness = 12 - count_non_empty_elements(global.items_dark);
    empty_longness_save = 45 - count_non_empty_elements(global.items_dark_save);
    empty_longness_weapon = 48 - count_non_empty_elements(global.weapons);
    empty_longness_armor = 48 - count_non_empty_elements(global.armors);


    // ==================================================
    // TALK MENU
    // ==================================================

    talk = false;
    choose_talk = true;

    talk_new = [false, false, false, false];


    // ==================================================
    // TEXT
    // ==================================================

    text_to_display = "Looking around the only thing you see is a mouse";
    displayed_text = "";

    index = 0;
    display_speed = 1;
    something = 0;

    current_text = welcome_message;
    displayed_current = "";
    displayed_current_index = 0;

    Last_pos = 0;


    // ==================================================
    // MUSIC
    // ==================================================

    if (music != noone && !audio_is_playing(music))
    {
        audio_play_sound(music, 1, true);
    }
}
