 //obj_menu_dark
// Create Event
x = camera_get_view_x(view_camera[0]);
y = camera_get_view_y(view_camera[0]);
menu_width = 640; // Width of the menu
item_height = 25; // Height of each item
item_spacing = 5; // Vertical spacing between items
max_items_per_row = 2; // Maximum number of items per row
item_width = (menu_width - 220) / max_items_per_row; // Width of each item
selected_button = global.darkmenu_button; //So it remembers what button was previously selected even when it deletes itself
selected_other = 0;
button_count = 4; // Assuming there are four buttons (ITEMS, EQUIP, POWER, OPTIONS)
active = true
disabled = false;

down_value = sprite_get_height(sMenu_dark);
down_speed = 15;

depth = -9999; 

draw_hp = false;
hp_alpha = 1;
move_hp = 0;
previous_hp = 0;
old_selected_member = 0;

amessage2temp = ""
amessage3temp = ""
amessage5temp= "" // Initialize with appropriate default global.value or empty string

amessagetemp_alpha = 1; // fully opaque initially
amessagetemp_duration = 4.5; // display duration in seconds
amessagetemp_fade_speed = 0.5; // fade speed in alpha per second§
acomment = false;



//info menu
selected_info = 0; //selected party member
name_selected = scr_get_spells; //the name of the selected party member
selected_power = -999; //selected power
selecting_magic = false;
distance_soul = 0;
dog = 0;
draw_lv = "";
draw_title = "";
tp = 0;
spell = [];
spell_desc = "";
members_when = global.num_active_members;
array_spell = global.spells_Kris;

//Item menu
item_menu_active = false;
equip_menu_active = false;
power_menu_active = false;
options_menu_active = false;
key_menu = false;
item_menu = false;
key_selected = 0;
item_selected = 0;
toss = false;
last_x = 0;    //Where the SOUL was
selected_party_member = 999; // Initialize to the first party member
old_selected_member = selected_party_member
selecting_item = false;
selecting_member = false;
using_item = false; // New variable to track if the item is being used
eaten = false
length = array_length(global.items_dark);
lenght_key = array_length(global.items_key);
selected_old = selected_other;
isUneven = (key_selected % 2)
isUneven_item = (item_selected % 2)
more_reactions = false
old_reactions = false;
replaceable = false;
hp = 0
previous_hp = hp;
draw_hp = false;
move_hp = 0;
hp_alpha = 1;
last_item_x = 0;
last_item_y = 0;


//Equip menu
reaction_member_index = -1;
selected_member_equip = 0;
selecting_person = false;
selecting_weapon = false
selected_weapon = 0;
selecting_armor = false;
selected_weapon = 0;
selecting_bars = false;
selected_bar = 0;

weapon = 0;
armor_I = 0;
armor_II = 0;
line_1 = 0
line_2 = 0
line_3 = 0
weapon_selected = 0
armor_selected = 0;
equipping_armor_slot = 0;
item_height = 28; // Height of each item
view_height = 170; // Height of the viewport
view_x = x + 363;
view_y = y + 230;
view_width = 250; // Width of the viewport
viewport_surface = surface_create(view_width, view_height); // Create the viewport surface
last_y = 0; //The last Y of the SOUL
scroll_y = 0

// Equipment list memory.
equipment_list_type = "";
equipment_y = -1;

equip_reaction_text = "";
            
weaponnametemp = stringsetloc("Little sword")
weaponchar1temp = false  //Kris can equip
weaponchar2temp = false //Susie can equip
weaponchar3temp = false //Ralsei can equip
weaponchar4temp = false //Noelle can equip
weaponchar5temp = false//Toriel can equip
			
armornametemp = stringsetloc(" ")
armorchar1temp = true
armorchar2temp = true
armorchar3temp = true
armorchar4temp = true
armorchar5temp = true
			


//Options
option_selected = 0;
selected_volume = false;
val = "OFF";
fullscreen = "";
run = "";
controls = false;
selected_a_control = false;
selected_a_gamepad_control = false;
selected_color = c_aqua //The color of the selected option 

settings_enabled = true;

image_alpha = 0;

mainchara = obj_mainchara
