/// obj_chest - Create Event

// CHEST SETTINGS
// "Loot" = inventory chest
// "Empty" = bug chest
chest_mode = "Loot";

open = false;
openable = true;

contains = " ";
type = "Item";

flag_index = 4;

// INVENTORY
empty_longness_item = 12 - count_non_empty_elements(global.items_dark);
empty_longness_weapon = 48 - count_non_empty_elements(global.weapons);
empty_longness_armor = 48 - count_non_empty_elements(global.armors);

inventory = global.items_dark;
inventory_space = empty_longness_item;

// EMPTY CHEST
myinteract = false;
close = 0;

// SPRITE
image_xscale = 2;
image_yscale = 2;
image_speed = 0;

// WALL SETTINGS
wall_offset_x = -0.5;
wall_offset_y = 1;
wall_scale_x = 0.5;
wall_scale_y = 0.3;

wall = instance_create_depth(x + wall_offset_x, y + wall_offset_y, depth, oWall);

text_found = "*You find {CY}"
text_put = "*You put {CY}"

text_chest_empty = "*There is nothing more than&dust in this chest";