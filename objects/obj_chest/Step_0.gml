/// obj_chest - Step Event

// DEPTH
depth = -y;

// WALL
if (instance_exists(wall))
{
    wall.x = x + wall_offset_x;
    wall.y = y + wall_offset_y;
    wall.depth = depth;

    wall.image_xscale = wall_scale_x;
    wall.image_yscale = wall_scale_y;
}

// UPDATE INVENTORY SPACE
empty_longness_item = 12 - count_non_empty_elements(global.items_dark);
empty_longness_weapon = 48 - count_non_empty_elements(global.weapons);
empty_longness_armor = 48 - count_non_empty_elements(global.armors);


// INTERACTION
if (place_meeting(x, y, obj_mainchara)
&& obj_mainchara.can_move
&& !instance_exists(oTextbox_dark))
{
    if (scr_input_check(global.confirm, global.gamepad_confirm)) || keyboard_check(vk_enter)
    {
        keyboard_clear(vk_enter);
        keyboard_clear(global.confirm);

        // ==========================================
        // LOOT CHEST
        // ==========================================
        if (chest_mode == "Loot")
        {
            if (openable)
            {
                image_index = 1;

                if (!global.flag[flag_index])
                {
                    open = true;
                    scr_sound_play(snd_locker);

                    // SELECT INVENTORY
                    if (type == "Item")
                    {
                        inventory = global.items_dark;
                        inventory_space = empty_longness_item;
                    }
                    else if (type == "Weapon")
                    {
                        inventory = global.weapons;
                        inventory_space = empty_longness_weapon;
                    }
                    else if (type == "Armor")
                    {
                        inventory = global.armors;
                        inventory_space = empty_longness_armor;
                    }

                    // CREATE TEXTBOX
                    if (!instance_exists(oTextbox_dark))
                    {
                        instance_create_depth(x, y, -100, oTextbox_dark);
                    }

                    oTextbox_dark.text[0] =
                        string(text_found) + string(contains) + "{CW}";

                    // ADD ITEM
                    if (inventory_space > 0)
                    {
                        if (type == "Item")
                        {
                            add_items_dark(contains);
                        }
                        else if (type == "Weapon")
                        {
                            add_weapon(contains);
                        }
                        else if (type == "Armor")
                        {
                            add_armor(contains);
                        }

                        oTextbox_dark.text[1] =
                           string(text_put) + string(contains) +
                            "{CW} in your " + string(type) + "s";

                        global.flag[flag_index] = true;
                    }
                    else
                    {
                        oTextbox_dark.text[1] =
                            "*Your Inventory is full so you put it back";

                        open = false;
                        alarm[0] = 30;
                    }

                    obj_mainchara.can_move = true;

                    show_debug_message("inventory = " + string(inventory));
                    show_debug_message("Inventory space = " + string(inventory_space));
                }
                else
                {
					if text_chest_empty != ""
					{
                    if (!instance_exists(oTextbox_dark))
                    {
                        instance_create_depth(x, y, -100, oTextbox_dark);
                    }

                    oTextbox_dark.text[0] =
                       string(text_chest_empty);
					}
                }
            }
        }

        // ==========================================
        // EMPTY CHEST
        // ==========================================
        else if (chest_mode == "Empty")
        {
            if (!global.flag[flag_index])
            {
                if (close == 1)
                {
                    image_index = 0;
                }

                close = 0;

                if (image_index == 0)
                {
                    scr_sound_play(snd_locker);

                    for (var i = 0; i < 5; i++)
                    {
                        var _bug = instance_create_depth(
                            x + 20,
                            y + 20,
                            obj_mainchara.depth - 1,
                            obj_chest_bug
                        );

                        _bug.direction = random(180);
                        _bug.speed = random(2) + 4;
                        _bug.sprite_index = spr_minybug;
                        _bug.depth = depth - 1;
                    }

                    image_index = 1;
                    myinteract = true;

                    global.flag[flag_index] = true;
                }
            }
        }
    }
}


// LOCK CHEST WHILE TEXTBOX EXISTS
if (instance_exists(oTextbox_dark))
{
    openable = false;
    alarm[1] = 45;
}


// KEEP CHEST OPEN IF FLAG IS SET
if (global.flag[flag_index])
{
    image_index = 1;
}