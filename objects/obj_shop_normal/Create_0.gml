
/// obj_shop Create Event


// ==================================================
// SHOP CONFIGURATION
// ==================================================

// Appearance
background = spr_background_shop_seam;

shop_keeper_x = (room_width / 2) - 80;
shop_keeper_y = (room_height / 2) - 110;

shop_keeper_idle = spr_seam_idle;
shop_keeper_talk = spr_seam_talk;

// Music
music = Seams_Shop_Theme___Delta_Rune_OST;

// Stock
shop_items = ["CD Bagel", "TensionBit", "Water", "Amber Card"];
shop_prices = [100, 125, 30, 50];

shop_desc_type = ["Item", "Item", "Item", "Armor"];

shop_desc = [
    "Musical CD",
    "A bit that gives you TP",
    "A glass of water that raises Defense.",
    "An orange and black sword."
];

// Messages
welcome_message = "Welcome to my humble shop";
leave_message = "See you later, or maybe not. Ha ha";


// ==================================================
// GENERAL SETUP
// ==================================================

audio_stop_all();

t_x = camera_get_view_x(view_camera[0]);
t_y = camera_get_view_y(view_camera[0]);

depth = -1;

shop_keeper_image_index = 0;
shop_keeper_current_sprite = shop_keeper_idle;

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
// TALK
// ==================================================

talk = false;
choose_talk = true;

talk_choices = [
    "How are you?",
    "What do you sell?",
    "Determination?",
    "What should i ask you about?"
];

if (global.flag[2])
    talk_choices[0] = "Nihilism";

talk_new = [false, false, false, false];

dialogue = "Inspection";


// ==================================================
// TEXT
// ==================================================

text_to_display = "Looking around the only thing you see is a mouse";
displayed_text = "";
index = 0;
display_speed = 1;
something = 0;

buy_message = "What are you interested in?";
buy_refuse = "Too good for you?";
buy_confirm = "Thank you";
buy_0_dollars = "You don't have enough money...";
buy_empty = "I don't have any";

sell_message = "What do you have?";
sell_empty = "You don't have anything there";
sell_item = "What ITEMs do you have?";
sell_weapon = "What WEAPONs do you have?";
sell_armor = "What ARMORs do you have?";
sell_no = "Changed your mind?";
sell_yes = "Thank you";

talk_message = "Not like i have anything better to do";

current_text = welcome_message;
displayed_current = "";
displayed_current_index = 0;

Last_pos = 0;

// TEXT COLORS
shop_text_foreground_top = c_white;
shop_text_foreground_bottom = c_white;
shop_text_background_top = #21215F;
shop_text_background_bottom = #03037D;


// ==================================================
// MUSIC
// ==================================================

if (music != noone && !audio_is_playing(music))
{
    audio_play_sound(music, 1, true);
}
