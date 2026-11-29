// ==================================================
// obj_menu - STEP EVENT
// ==================================================


// ==================================================
// 1. INITIALIZATION
// ==================================================

// Fade in menu sprite.
if (image_alpha < 1)
{
    image_alpha = min(image_alpha + 0.05, 1);
}

// Update inventory lengths before they are used.
lenght_key = array_length(global.items_key);
length = array_length(global.items_dark);

// Update selection states.
isUneven = key_selected % 2;
isUneven_item = item_selected % 2;

// Keep the player from moving while the menu is open.
obj_mainchara.can_move = false;

// Follow the camera.
x = camera_get_view_x(view_camera[0]);
y = camera_get_view_y(view_camera[0]);


// ==================================================
// 2. MAIN MENU NAVIGATION
// ==================================================

if (active)
{
    if (keyboard_check_pressed(global.left))
    {
        if (selected_button > 0)
            selected_button--;
        else
            selected_button = 3;

        audio_play_sound(snd_menumove, 10, false);

        if (image_index != 0)
            image_index--;
    }
    else if (keyboard_check_pressed(global.right))
    {
        if (selected_button < 3)
            selected_button++;
        else
            selected_button = 0;

        audio_play_sound(snd_menumove, 10, false);
    }
}


// ==================================================
// 3. SUBMENU NAVIGATION
// ==================================================

if (!active && item_menu_active)
{
    // --------------------------------------------------
    // Item category navigation
    // --------------------------------------------------

    if (!key_menu && !item_menu && !toss)
    {
        if (keyboard_check_pressed(global.left))
        {
            if (selected_other > 0)
            {
                if (selected_other == 1)
                {
                    selected_other--;

                    if (instance_exists(obj_soul))
                        scr_menu_soul_position(obj_soul.x - 90, obj_soul.y);
                }
                else
                {
                    selected_other--;

                    if (instance_exists(obj_soul))
                        scr_menu_soul_position(obj_soul.x - 110, obj_soul.y);
                }
            }

            audio_play_sound(snd_menumove, 10, false);
        }
        else if (keyboard_check_pressed(global.right))
        {
            if (selected_other < 3)
            {
                if (selected_other == 0)
                {
                    selected_other++;

                    if (instance_exists(obj_soul))
                        scr_menu_soul_position(obj_soul.x + 90, obj_soul.y);
                }
                else
                {
                    selected_other++;

                    if (instance_exists(obj_soul))
                        scr_menu_soul_position(obj_soul.x + 110, obj_soul.y);
                }
            }

            audio_play_sound(snd_menumove, 10, false);
        }
    }


    // --------------------------------------------------
    // Key item navigation
    // --------------------------------------------------

    if (key_menu)
    {
        if (keyboard_check_pressed(global.left))
        {
            if (key_selected > 0)
            {
                key_selected--;

                if (instance_exists(obj_soul))
                    scr_menu_soul_position(
                        obj_soul.x - ((item_width + item_spacing) - 5),
                        obj_soul.y
                    );

                audio_play_sound(snd_menumove, 10, false);
            }
        }
        else if (keyboard_check_pressed(global.right))
        {
            if (key_selected + 1 < lenght_key)
            {
                key_selected++;

                if (instance_exists(obj_soul))
                    scr_menu_soul_position(
                        obj_soul.x + ((item_width + item_spacing) - 5),
                        obj_soul.y
                    );

                audio_play_sound(snd_menumove, 10, false);
            }
        }

        if (keyboard_check_pressed(global.down))
        {
            if (key_selected + 2 < lenght_key)
            {
                key_selected += 2;

                if (instance_exists(obj_soul))
                    scr_menu_soul_position(obj_soul.x, obj_soul.y + 33);

                audio_play_sound(snd_menumove, 10, false);
            }
        }

        if (keyboard_check_pressed(global.up))
        {
            if (key_selected - 2 >= 0)
            {
                key_selected -= 2;

                if (instance_exists(obj_soul))
                    scr_menu_soul_position(obj_soul.x, obj_soul.y - 33);

                audio_play_sound(snd_menumove, 10, false);
            }
        }
    }


    // --------------------------------------------------
    // Item / toss navigation
    // --------------------------------------------------

    if (item_menu || toss)
    {
        if (selecting_item)
        {
            if (keyboard_check_pressed(global.left))
            {
                if (item_selected % max_items_per_row != 0)
                {
                    item_selected--;

                    if (instance_exists(obj_soul))
                        scr_menu_soul_position(
                            obj_soul.x - ((item_width + item_spacing) - 5),
                            obj_soul.y
                        );

                    audio_play_sound(snd_menumove, 10, false);
                }
            }
            else if (keyboard_check_pressed(global.right))
            {
                if (
                    item_selected % max_items_per_row != max_items_per_row - 1
                    && item_selected < length - 1
                )
                {
                    item_selected++;

                    if (instance_exists(obj_soul))
                        scr_menu_soul_position(
                            obj_soul.x + ((item_width + item_spacing) - 5),
                            obj_soul.y
                        );

                    audio_play_sound(snd_menumove, 10, false);
                }
            }

            if (keyboard_check_pressed(global.up))
            {
                if (item_selected - max_items_per_row >= 0)
                {
                    item_selected -= max_items_per_row;

                    if (instance_exists(obj_soul))
                        scr_menu_soul_position(obj_soul.x, obj_soul.y - 30);

                    audio_play_sound(snd_menumove, 10, false);
                }
            }

            if (keyboard_check_pressed(global.down))
            {
                if (item_selected + max_items_per_row < length)
                {
                    item_selected += max_items_per_row;

                    if (instance_exists(obj_soul))
                        scr_menu_soul_position(obj_soul.x, obj_soul.y + 30);

                    audio_play_sound(snd_menumove, 10, false);
                }
            }
        }
    }
}


// ==================================================
// 4. CANCEL / BACK NAVIGATION
// ==================================================

if (active)
{
    if (
        keyboard_check_pressed(global.cancel)
        || keyboard_check_pressed(vk_shift)
    )
    {
        obj_mainchara.can_move = true;
        active = false;
        instance_destroy();
    }
}
else if (
    keyboard_check(vk_shift)
    || keyboard_check(global.cancel)
)
{
    // --------------------------------------------------
    // Item submenu
    // --------------------------------------------------

    if (item_menu_active)
    {
        // Return to the main menu.
        if (!key_menu && !item_menu && !toss)
        {
            selected_other = 0;

            key_menu = false;
            item_menu = false;

            active = true;

            item_menu_active = false;
            equip_menu_active = false;
            power_menu_active = false;
            options_menu_active = false;

            scr_menu_soul_destroy();

            selected_button -= 4;

            keyboard_clear(ord("X"));
            keyboard_clear(vk_shift);
        }
        else
        {
            // Return from the item list to the item categories.
            if (
                key_menu
                || toss
                || (item_menu && selecting_item)
            )
            {
                image_index = 0;

                key_selected = 0;
                item_selected = 0;

                key_menu = false;
                item_menu = false;
                toss = false;

                item_menu_active = true;

                scr_menu_soul_position(last_x, y + 133);

                keyboard_clear(ord("X"));
                keyboard_clear(vk_shift);
            }
        }
    }


    // --------------------------------------------------
    // Power submenu
    // --------------------------------------------------

    if (power_menu_active)
    {
        if (!selecting_magic)
        {
            power_menu_active = false;
            active = true;

            selected_button -= 4;

            scr_menu_soul_destroy();

            keyboard_clear(ord("X"));
            keyboard_clear(vk_shift);
        }
        else
        {
            scr_menu_soul_position(last_x, y + 150);

            image_index = 2;
            selected_power = -999;
            selecting_magic = false;

            keyboard_clear(ord("X"));
            keyboard_clear(vk_shift);
        }
    }


    // --------------------------------------------------
    // Equip submenu
    // --------------------------------------------------

    if (equip_menu_active)
    {
        if (selecting_person)
        {
            selected_member_equip = 0;

            selecting_person = false;
            equip_menu_active = false;
            active = true;

            selected_button -= 4;

            scr_menu_soul_destroy();
        }
        else if (selecting_bars)
        {
            scr_menu_soul_position(last_x, y + 150);

            image_index = 1;
            selected_bar = 0;

            selecting_bars = false;
            selecting_person = true;

            keyboard_clear(ord("X"));
            keyboard_clear(vk_shift);
        }
        else if (selecting_weapon || selecting_armor)
        {
            scr_menu_soul_position(x + 326, last_y);

            selecting_weapon = false;
            selecting_armor = false;
            selecting_bars = true;

            keyboard_clear(ord("X"));
            keyboard_clear(vk_shift);
        }
    }


    // --------------------------------------------------
    // Options submenu
    // --------------------------------------------------

    if (options_menu_active)
    {
        if (selected_volume)
        {
            selected_volume = false;

            keyboard_clear(ord("X"));
            keyboard_clear(vk_shift);
        }
        else if (!controls)
        {
            options_menu_active = false;
            active = true;

            option_selected = 0;
            selected_button -= 4;

            scr_menu_soul_destroy();

            keyboard_clear(ord("X"));
            keyboard_clear(vk_shift);
        }
    }
}


// ==================================================
// 5. MAIN MENU CONFIRMATION
// ==================================================

if (active)
{
    if (
        keyboard_check_pressed(vk_enter)
        || keyboard_check_pressed(global.confirm)
    )
    {
        if (selected_button < 4)
        {
            scr_sound_play(snd_swing);

            switch (selected_button)
            {
                case 0: // Items
                    active = false;

                    item_menu_active = true;
                    item_menu = false;
                    toss = false;
                    key_menu = false;

                    keyboard_clear(ord("Z"));
                    keyboard_clear(vk_enter);
                break;


                case 1: // Equip
                    active = false;

                    equip_menu_active = true;
                    selected_member_equip = 0;

                    selecting_person = true;
                    selecting_weapon = false;
                    selecting_armor = false;

                    keyboard_clear(ord("Z"));
                    keyboard_clear(vk_enter);
                break;


                case 2: // Power
                    active = false;

                    power_menu_active = true;
                    selected_info = 0;
                    selecting_magic = false;

                    dog = random_range(1, 10);

                    keyboard_clear(ord("Z"));
                    keyboard_clear(vk_enter);
                break;


                case 3: // Options
                    active = false;
                    options_menu_active = true;

                    keyboard_clear(ord("Z"));
                    keyboard_clear(vk_enter);
                break;
            }

            selected_button += 4;
        }
    }
}


// ==================================================
// 6. ITEM MENU
// ==================================================

if (item_menu_active)
{
    // Create the SOUL if it does not exist.
    scr_menu_soul_create(x + 160, y + 125, -99991);

    // Keep the category selection within bounds.
    if (selected_other > 2)
    {
        selected_other = 2;
        scr_menu_soul_position(350, obj_soul.y);
    }


    // --------------------------------------------------
    // Key item category
    // --------------------------------------------------

    if (selected_other > 1 && !key_menu)
    {
        if (
            keyboard_check_pressed(vk_enter)
            || keyboard_check_pressed(global.confirm)
        )
        {
            keyboard_clear(ord("Z"));
            keyboard_clear(vk_enter);

            last_x = obj_soul.x;

            key_menu = true;

            scr_menu_soul_position(x + 128, y + 167);

            image_index = 4;
        }
    }


    // --------------------------------------------------
    // Normal item / toss categories
    // --------------------------------------------------

    if (selected_other >= 0 && selected_other <= 2)
    {
        if (!item_menu && !toss)
        {
            if (
                keyboard_check(vk_enter)
                || keyboard_check(ord("Z"))
            )
            {
                if (selected_other == 0 && length > 0)
                {
                    keyboard_clear(ord("Z"));
                    keyboard_clear(vk_enter);

                    item_menu = true;

                    last_x = obj_soul.x;

                    scr_menu_soul_position(x + 128, y + 167);

                    image_index = 4;
                }

                if (selected_other == 1 && length > 0)
                {
                    keyboard_clear(ord("Z"));
                    keyboard_clear(vk_enter);

                    toss = true;

                    last_x = obj_soul.x;

                    scr_menu_soul_position(x + 110, y + 165);

                    image_index = 4;
                }

                selecting_item = true;
            }
        }
    }
}


// ==================================================
// 7. KEY ITEMS
// ==================================================

if (key_menu)
{
    if (key_selected >= 0 && key_selected < lenght_key)
    {
        scr_key_info(global.items_key[key_selected]);

        if (array_contains(global.items_key, "Lancer"))
        {
            if (!instance_exists(obj_pocket_lancer))
            {
                instance_create_depth(
                    x + 300,
                    y + 279,
                    -10000,
                    obj_pocket_lancer
                );
            }
        }

        if (
            keyboard_check(global.confirm)
            || keyboard_check(vk_enter)
        )
        {
            keyboard_clear(ord("Z"));
            keyboard_clear(vk_enter);

            scr_key_use(global.items_key[key_selected]);
        }
    }
}


// ==================================================
// 8. NORMAL ITEM USE
// ==================================================

if (item_menu)
{
    // --------------------------------------------------
    // Confirm selected item
    // --------------------------------------------------

    if (selecting_item)
    {
        if (
            keyboard_check_pressed(global.confirm)
            || keyboard_check_pressed(vk_enter)
        )
        {
            if (item_selected >= 0 && item_selected < length)
            {
                selecting_item = false;
                selecting_member = true;

                selected_party_member = 0;

                scr_menu_soul_alpha(0);

                keyboard_clear(ord("Z"));
                keyboard_clear(vk_enter);

                show_debug_message("ITEM CONFIRMED");
                show_debug_message("itemtarget = " + string(global.itemtarget));
                show_debug_message("usable = " + string(global.usable));
                show_debug_message("hp amount = " + string(hp));
                show_debug_message("selected member index = " + string(selected_party_member));
            }
        }
    }


    // --------------------------------------------------
    // Return to item selection
    // --------------------------------------------------

    if (
        keyboard_check_pressed(global.cancel)
        || keyboard_check_pressed(vk_shift)
    )
    {
        scr_menu_soul_alpha(1);

        selecting_member = false;
        selecting_item = true;

        keyboard_clear(ord("X"));
        keyboard_clear(vk_shift);
    }


    // --------------------------------------------------
    // Party member selection
    // --------------------------------------------------

    if (selecting_member)
    {
        scr_iteminfo(global.items_dark[item_selected]);

        // Previous party member.
        if (keyboard_check_pressed(global.left))
        {
            if (selected_party_member > 0)
                selected_party_member--;
            else
                selected_party_member = global.num_active_members - 1;

            audio_play_sound(snd_menumove, 2, false);
        }

        // Next party member.
        if (keyboard_check_pressed(global.right))
        {
            selected_party_member++;

            if (selected_party_member >= global.num_active_members)
                selected_party_member = 0;

            audio_play_sound(snd_menumove, 2, false);
        }


        // --------------------------------------------------
        // Confirm item use
        // --------------------------------------------------

        if (
            keyboard_check_pressed(global.confirm)
            || keyboard_check_pressed(vk_enter)
        )
        {
            var _item_name = global.items_dark[item_selected];
            var _member_name = global.party_order[selected_party_member];

            // Recalculate the item's properties for the selected target.
            eaten = true;
            scr_iteminfo(_item_name);

            var _target_mode = global.itemtarget;
            var _can_use = global.usable;
            var _used = false;

            // --------------------------------------------------
            // Revival items
            // --------------------------------------------------

            if (_can_use && _target_mode != 0)
            {
                // Revive one character.
                if (_item_name == stringsetloc("ReviveMint"))
                {
                    var _member = scr_get_member_data(_member_name);

                    if (!is_undefined(_member))
                    {
                        var _current_hp = variable_global_get(_member.hpVar);
                        var _max_hp = variable_global_get(_member.maxHpVar);

                        if (_current_hp <= 0)
                        {
                            Scr_healtarget(_member_name, _max_hp, true);
                            _used = true;
                        }
                    }
                }

                // Revive fallen party members.
                else if (
                    _item_name == stringsetloc("ReviveDust")
                    || _item_name == stringsetloc("ReviveBrite")
                )
                {
                    var _revived_anyone = false;

                    for (var i = 0; i < array_length(global.party_order); i++)
                    {
                        var _party_name = global.party_order[i];
                        var _member = scr_get_member_data(_party_name);

                        if (is_undefined(_member))
                            continue;

                        var _current_hp = variable_global_get(_member.hpVar);
                        var _max_hp = variable_global_get(_member.maxHpVar);

                        if (_current_hp <= 0)
                        {
                            var _revive_hp = _max_hp;

                            if (_item_name == stringsetloc("ReviveDust"))
                                _revive_hp = ceil(_max_hp * 0.25);

                            Scr_healtarget(_party_name, _revive_hp, true);

                            _revived_anyone = true;
                        }
                    }

                    _used = _revived_anyone;
                }

                // Normal single-target healing.
                else if (_target_mode == 1)
                {
                    Scr_healtarget(_member_name, hp, false);
                    _used = true;
                }

                // Normal team healing.
                else if (_target_mode == 2)
                {
                    for (var i = 0; i < array_length(global.party_order); i++)
                    {
                        Scr_healtarget(global.party_order[i], hp, false);
                    }

                    _used = true;
                }
            }


            // --------------------------------------------------
            // Debug information
            // --------------------------------------------------

            show_debug_message("=== ITEM USE RESULT ===");
            show_debug_message("Item: " + string(_item_name));
            show_debug_message("Used: " + string(_used));
            show_debug_message("Target mode: " + string(_target_mode));
            show_debug_message("HP amount: " + string(hp));
            show_debug_message("Target: " + string(_member_name));

            var _debug_member = scr_get_member_data(_member_name);

            if (!is_undefined(_debug_member))
            {
                show_debug_message("Member HP variable name: " + string(_debug_member.hpVar));
            }

            show_debug_message("Global HP directly: " + string(global.hp_S));
            show_debug_message("Global max HP directly: " + string(global.maxhp_S));


            // --------------------------------------------------
            // Successful item use
            // --------------------------------------------------

            if (_used)
            {
                // Preserve the ClubsSandwich bonus.
                if (
                    _item_name == stringsetloc("ClubsSandwich")
                    && global.member[3] == true
                )
                {
                    Scr_healtarget("Kris", 70, false);
                }

                // DD-Burger transforms instead of disappearing.
                if (_item_name == stringsetloc("DD-Burger"))
                {
                    array_delete(global.items_dark, item_selected, 1);
                    array_insert(global.items_dark, item_selected, "Darkburger");
                }
                // Remove non-replaceable items.
                else if (!replaceable)
                {
                    array_delete(global.items_dark, item_selected, 1);
                }

                audio_play_sound(snd_power, 2, false);

                acomment = true;

                lastamessage2temp = amessage2temp;
                lastamessage3temp = amessage3temp;
                lastamessage5temp = amessage5temp;

                old_selected_member = selected_party_member;
                old_reactions = more_reactions;

                amessagetemp_alpha = 1;
                previous_hp = hp;

                draw_hp = true;
                move_hp = 0;
                hp_alpha = 1;
            }
            else
            {
                // Do not consume a revival item if nobody could be revived.
                eaten = false;
                scr_iteminfo(_item_name);
            }


            // --------------------------------------------------
            // Reset item selection
            // --------------------------------------------------

            selecting_member = false;

            image_index = 0;

            key_selected = 0;
            item_selected = 0;

            item_menu = false;

            scr_menu_soul_position(last_x, y + 133);
            scr_menu_soul_alpha(1);

            selected_party_member = 999;

            alarm[0] = 10;
            alarm[1] = 180;

            keyboard_clear(ord("Z"));
            keyboard_clear(vk_enter);
        }
    }
}


// ==================================================
// 9. TOSS ITEMS
// ==================================================

if (toss)
{
    if (
        keyboard_check(global.confirm)
        || keyboard_check(vk_enter)
    )
    {
        keyboard_clear(ord("Z"));
        keyboard_clear(vk_enter);

        array_delete(global.items_dark, item_selected, 1);

        show_debug_message(string(global.items_dark));

        audio_play_sound(snd_heavyswing, 2, false);

        image_index = 0;

        key_selected = 0;
        item_selected = 0;

        scr_menu_soul_position(last_x, y + 133);

        toss = false;

        show_debug_message("Tossed item");
    }
}


// ==================================================
// 10. EQUIP MENU
// ==================================================

if (equip_menu_active)
{
    var _soul_x = x + 270 - 150;
    var _soul_y = y + 276 - 5 - 102;

    scr_find_equipment(global.party_order[selected_member_equip]);


    // --------------------------------------------------
    // Create SOUL
    // --------------------------------------------------

    if (!instance_exists(obj_soul))
    {
        if (global.num_active_members == 1)
        {
            scr_menu_soul_create(_soul_x + 53, y + 150, -999999);
        }
        else if (global.num_active_members == 2)
        {
            distance_soul = 55;

            scr_menu_soul_create(_soul_x, _soul_y - 20, -999999);
        }
        else if (global.num_active_members == 3)
        {
            distance_soul = 45;

            scr_menu_soul_create(_soul_x, _soul_y - 20, -999999);
        }
    }


    // Only one party member means there is no selection to make.
    if (global.num_active_members == 1)
        selected_member_equip = 0;


    // --------------------------------------------------
    // Select party member
    // --------------------------------------------------

    if (selecting_person)
    {
        if (keyboard_check(global.left))
        {
            keyboard_clear(global.left);

            if (selected_member_equip > 0)
            {
                selected_member_equip--;

                scr_menu_soul_position(
                    obj_soul.x - distance_soul,
                    obj_soul.y
                );
            }

            scr_sound_play(snd_menumove);
        }

        if (keyboard_check(global.right))
        {
            keyboard_clear(global.right);

            if (selected_member_equip < global.num_active_members - 1)
            {
                selected_member_equip++;

                scr_menu_soul_position(
                    obj_soul.x + distance_soul,
                    obj_soul.y
                );
            }

            scr_sound_play(snd_menumove);
        }

        if (keyboard_check(ord("Z")) || keyboard_check(vk_enter))
        {
            scr_findmember(global.party_order[selected_member_equip]);

            selecting_person = false;
            selecting_bars = true;

            last_x = obj_soul.x;

            scr_menu_soul_position(x + 326, y + 276 - 138);

            image_index = 4;

            keyboard_clear(ord("Z"));
            keyboard_clear(vk_enter);
        }
    }


    // --------------------------------------------------
    // Select equipment slot
    // --------------------------------------------------

    else if (selecting_bars)
    {
        if (selected_bar == 0)
        {
            line_1 = true;
            line_2 = false;
            line_3 = false;
        }
        else if (selected_bar == 1)
        {
            line_1 = false;
            line_2 = true;
            line_3 = false;
        }
        else if (selected_bar == 2)
        {
            line_1 = false;
            line_2 = false;
            line_3 = true;
        }

        if (keyboard_check(global.up))
        {
            keyboard_clear(global.up);

            if (selected_bar > 0)
            {
                selected_bar--;

                scr_menu_soul_position(obj_soul.x, obj_soul.y - 25);
            }

            scr_sound_play(snd_menumove);
        }

        if (keyboard_check(global.down))
        {
            keyboard_clear(global.down);

            if (selected_bar < 2)
            {
                selected_bar++;

                scr_menu_soul_position(obj_soul.x, obj_soul.y + 25);
            }

            scr_sound_play(snd_menumove);
        }

        if (keyboard_check(ord("Z")) || keyboard_check(vk_enter))
        {
            last_y = obj_soul.y;

            selecting_bars = false;

            if (line_1)
            {
                scroll_y = 0;
                weapon_selected = 0;
                selecting_weapon = true;
            }
            else
            {
                scroll_y = 0;
                armor_selected = 0;
                selecting_armor = true;
            }

            scr_menu_soul_position(x + 332, y + 233);

            keyboard_clear(ord("Z"));
            keyboard_clear(vk_enter);
        }
    }


    // --------------------------------------------------
    // Select weapon
    // --------------------------------------------------

    else if (selecting_weapon)
    {
        var _max_scroll_y = max(
            0,
            array_length(global.weapons) * item_height - view_height
        );

        if (weapon_selected >= 0 && weapon_selected < array_length(global.weapons))
        {
            show_debug_message(
                "Selected weapon = " + string(global.weapons[weapon_selected])
            );

            scr_weaponinfo(global.weapons[weapon_selected]);
        }

        if (keyboard_check(global.up))
        {
            if (weapon_selected > 0)
            {
                weapon_selected--;

                scroll_y = max(scroll_y - item_height, 0);

                keyboard_clear(global.up);

                scr_sound_play(snd_menumove);
            }
        }
        else if (keyboard_check(global.down))
        {
            if (weapon_selected < array_length(global.weapons) - 1)
            {
                weapon_selected++;

                scroll_y = min(scroll_y + item_height, _max_scroll_y);

                keyboard_clear(global.down);

                scr_sound_play(snd_menumove);
            }
        }


        // --------------------------------------------------
        // Equip selected weapon
        // --------------------------------------------------

        if (keyboard_check(ord("Z")) || keyboard_check(vk_enter))
        {
            amessagetemp_alpha = 1;

            // Kris.
            if (equipping_kris)
            {
                if (weaponchar1temp)
                {
                    global.weapons[weapon_selected] = global.weapon[0];
                    global.weapon[0] = weaponnametemp;

                    scr_equip_weapon();

                    weapon_selected = 0;

                    selecting_weapon = false;
                    selecting_bars = true;

                    scr_menu_soul_position(x + 326, last_y);

                    if (!audio_is_playing(snd_heavyswing))
                        audio_play_sound(snd_heavyswing, 2, false);
                }
                else
                {
                    if (!audio_is_playing(snd_cantselect))
                        audio_play_sound(snd_cantselect, 2, false);
                }
            }

            // Susie.
            if (equipping_susie)
            {
                if (weaponchar2temp)
                {
                    global.weapons[weapon_selected] = global.weapon[1];
                    global.weapon[1] = weaponnametemp;

                    scr_equip_weapon();

                    weapon_selected = 0;

                    selecting_weapon = false;
                    selecting_bars = true;

                    scr_menu_soul_position(x + 326, last_y);

                    if (!audio_is_playing(snd_heavyswing))
                        audio_play_sound(snd_heavyswing, 2, false);
                }
                else
                {
                    if (!audio_is_playing(snd_cantselect))
                        audio_play_sound(snd_cantselect, 2, false);
                }

                acomment = true;
                lastamessage2temp = amessage2temp;
            }

            // Ralsei.
            if (equipping_ralsei)
            {
                if (weaponchar3temp)
                {
                    global.weapons[weapon_selected] = global.weapon[2];
                    global.weapon[2] = weaponnametemp;

                    scr_equip_weapon();

                    weapon_selected = 0;

                    selecting_weapon = false;
                    selecting_bars = true;

                    scr_menu_soul_position(x + 326, last_y);

                    if (!audio_is_playing(snd_heavyswing))
                        audio_play_sound(snd_heavyswing, 2, false);
                }
                else
                {
                    if (!audio_is_playing(snd_cantselect))
                        audio_play_sound(snd_cantselect, 2, false);
                }

                acomment = true;
                lastamessage3temp = amessage3temp;
            }

            // Toriel.
            if (equipping_toriel)
            {
                if (weaponchar5temp)
                {
                    global.weapons[weapon_selected] = global.weapon[3];
                    global.weapon[3] = weaponnametemp;

                    scr_equip_weapon();

                    weapon_selected = 0;

                    selecting_weapon = false;
                    selecting_bars = true;

                    scr_menu_soul_position(x + 326, last_y);

                    if (!audio_is_playing(snd_heavyswing))
                        audio_play_sound(snd_heavyswing, 2, false);
                }
                else
                {
                    if (!audio_is_playing(snd_cantselect))
                        audio_play_sound(snd_cantselect, 2, false);
                }

                acomment = true;
                lastamessage5temp = amessage5temp;
            }

            keyboard_clear(ord("Z"));
            keyboard_clear(vk_enter);
        }
    }


    // --------------------------------------------------
    // Select armor
    // --------------------------------------------------

    else if (selecting_armor)
    {
        var _max_scroll_y = max(
            0,
            array_length(global.armors) * item_height - view_height
        );

        if (armor_selected >= 0 && armor_selected < array_length(global.armors))
        {
            scr_armorinfo(global.armors[armor_selected]);
        }

        if (keyboard_check(global.up))
        {
            if (armor_selected > 0)
            {
                armor_selected--;

                scroll_y = max(scroll_y - item_height, 0);

                keyboard_clear(global.up);
            }
        }
        else if (keyboard_check(global.down))
        {
            if (armor_selected < array_length(global.armors) - 1)
            {
                armor_selected++;

                scroll_y = min(scroll_y + item_height, _max_scroll_y);

                keyboard_clear(global.down);
            }
        }


        // --------------------------------------------------
        // Equip selected armor
        // --------------------------------------------------

        if (keyboard_check(ord("Z")) || keyboard_check(vk_enter))
        {
            amessagetemp_alpha = 1;

            // Kris.
            if (equipping_kris)
            {
                if (armorchar1temp)
                {
                    if (line_2)
                    {
                        global.armors[armor_selected] = global.armor_1[0];
                        global.armor_1[0] = armornametemp;

                        equipping_armor_slot = 1;
                    }

                    if (line_3)
                    {
                        global.armors[armor_selected] = global.armor_2[0];
                        global.armor_2[0] = armornametemp;

                        equipping_armor_slot = 2;
                    }

                    scr_equip_armor();

                    armor_selected = 0;

                    selecting_armor = false;
                    selecting_bars = true;

                    scr_menu_soul_position(x + 326, last_y);

                    if (!audio_is_playing(snd_heavyswing))
                        audio_play_sound(snd_heavyswing, 2, false);
                }
                else
                {
                    scr_sound_play(snd_cantselect);
                }
            }

            // Susie.
            if (equipping_susie)
            {
                if (armorchar2temp)
                {
                    if (line_2)
                    {
                        global.armors[armor_selected] = global.armor_1[1];
                        global.armor_1[1] = armornametemp;

                        equipping_armor_slot = 1;
                    }

                    if (line_3)
                    {
                        global.armors[armor_selected] = global.armor_2[1];
                        global.armor_2[1] = armornametemp;

                        equipping_armor_slot = 2;
                    }

                    scr_equip_armor();

                    armor_selected = 0;

                    selecting_armor = false;
                    selecting_bars = true;

                    scr_menu_soul_position(x + 326, last_y);

                    if (!audio_is_playing(snd_heavyswing))
                        audio_play_sound(snd_heavyswing, 2, false);
                }
                else
                {
                    scr_sound_play(snd_cantselect);
                }

                acomment = true;
                lastamessage2temp = amessage2temp;
            }

            // Ralsei.
            if (equipping_ralsei)
            {
                if (armorchar3temp)
                {
                    if (line_2)
                    {
                        global.armors[armor_selected] = global.armor_1[2];
                        global.armor_1[2] = armornametemp;

                        equipping_armor_slot = 1;
                    }

                    if (line_3)
                    {
                        global.armors[armor_selected] = global.armor_2[2];
                        global.armor_2[2] = armornametemp;

                        equipping_armor_slot = 2;
                    }

                    scr_equip_armor();

                    armor_selected = 0;

                    selecting_armor = false;
                    selecting_bars = true;

                    scr_menu_soul_position(x + 326, last_y);

                    if (!audio_is_playing(snd_heavyswing))
                        audio_play_sound(snd_heavyswing, 2, false);
                }
                else
                {
                    if (!audio_is_playing(snd_cantselect))
                        audio_play_sound(snd_cantselect, 2, false);
                }

                acomment = true;
                lastamessage3temp = amessage3temp;
            }

            // Toriel.
            if (equipping_toriel)
            {
                if (armorchar5temp)
                {
                    if (line_2)
                    {
                        global.armors[armor_selected] = global.armor_1[3];
                        global.armor_1[3] = armornametemp;

                        equipping_armor_slot = 1;
                    }

                    if (line_3)
                    {
                        global.armors[armor_selected] = global.armor_2[3];
                        global.armor_2[3] = armornametemp;

                        equipping_armor_slot = 2;
                    }

                    scr_equip_armor();

                    armor_selected = 0;

                    selecting_armor = false;
                    selecting_bars = true;

                    scr_menu_soul_position(x + 326, last_y);

                    if (!audio_is_playing(snd_heavyswing))
                        audio_play_sound(snd_heavyswing, 2, false);
                }
                else
                {
                    if (!audio_is_playing(snd_cantselect))
                        audio_play_sound(snd_cantselect, 2, false);
                }

                acomment = true;
                lastamessage5temp = amessage5temp;
            }

            keyboard_clear(ord("Z"));
            keyboard_clear(vk_enter);
        }
    }
}


// ==================================================
// 11. POWER / INFO MENU
// ==================================================

if (power_menu_active)
{
    // Get the selected party member's spells.
    name_selected = global.party_order[selected_info];

    var _spell_array = scr_get_spells(name_selected);

    array_spell = array_length(_spell_array);

    if (global.num_active_members == 1)
        array_spell = 1;


    // --------------------------------------------------
    // Create SOUL
    // --------------------------------------------------

    var _soul_x = x + 270 - 150;
    var _soul_y = y + 276 - 5 - 102;

    if (!instance_exists(obj_soul))
    {
        if (global.num_active_members == 1)
        {
            scr_menu_soul_create(_soul_x + 53, y + 150, -999999);
        }
        else if (global.num_active_members == 2)
        {
            distance_soul = 55;

            scr_menu_soul_create(_soul_x, _soul_y - 20, -999999);
        }
        else if (global.num_active_members == 3)
        {
            distance_soul = 45;

            scr_menu_soul_create(_soul_x, _soul_y - 20, -999999);
        }
    }


    // Only one party member means there is no selection to make.
    if (global.num_active_members == 1)
        selected_info = 0;

    if (instance_exists(obj_soul))
        show_debug_message("X SOUL = " + string(obj_soul.x));


    // --------------------------------------------------
    // Select party member
    // --------------------------------------------------

    if (!selecting_magic)
    {
        if (keyboard_check(global.left))
        {
            keyboard_clear(global.left);

            if (selected_info > 0)
            {
                selected_info--;

                scr_menu_soul_position(
                    obj_soul.x - distance_soul,
                    obj_soul.y
                );
            }

            audio_play_sound(snd_menumove, 2, false);
        }

        if (keyboard_check(global.right))
        {
            keyboard_clear(global.right);

            if (selected_info < global.num_active_members - 1)
            {
                selected_info++;

                scr_menu_soul_position(
                    obj_soul.x + distance_soul,
                    obj_soul.y
                );

                dog = random_range(1, 10);
            }

            audio_play_sound(snd_menumove, 2, false);
        }


        // Enter the magic selection.
        if (
            keyboard_check(vk_enter)
            || keyboard_check(ord("Z"))
        )
        {
            last_x = obj_soul.x;

            scr_menu_soul_position(x + 306, y + 245);

            selecting_magic = true;
            selected_power = 0;

            image_index = 4;
        }
    }


    // --------------------------------------------------
    // Select magic
    // --------------------------------------------------

    if (selecting_magic)
    {
        if (keyboard_check(global.up))
        {
            keyboard_clear(global.up);

            if (selected_power > 0)
            {
                selected_power--;

                scr_menu_soul_position(obj_soul.x, obj_soul.y - 25);
            }

            audio_play_sound(snd_menumove, 2, false);
        }

        if (keyboard_check(global.down))
        {
            keyboard_clear(global.down);

            if (selected_power < array_spell - 1)
            {
                selected_power++;

                scr_menu_soul_position(obj_soul.x, obj_soul.y + 25);
            }

            audio_play_sound(snd_menumove, 2, false);
        }
    }
}


// ==================================================
// 12. OPTIONS MENU
// ==================================================

if (options_menu_active)
{
    // Create SOUL if it does not exist.
    scr_menu_soul_create(x + 140, y + 160, -999999999);


    // --------------------------------------------------
    // Main options navigation
    // --------------------------------------------------

    if (!selected_volume && !controls)
    {
        if (keyboard_check(global.up))
        {
            if (option_selected > 0)
            {
                option_selected--;

                scr_menu_soul_position(obj_soul.x, obj_soul.y - 30);

                scr_sound_play(snd_menumove);
            }

            keyboard_clear(global.up);
        }

        if (keyboard_check(global.down))
        {
            if (option_selected < 6)
            {
                option_selected++;

                scr_menu_soul_position(obj_soul.x, obj_soul.y + 30);

                scr_sound_play(snd_menumove);
            }

            keyboard_clear(global.down);
        }
    }


    // --------------------------------------------------
    // Controls menu navigation
    // --------------------------------------------------

    if (controls && !selected_a_control)
    {
        if (keyboard_check(global.up))
        {
            if (option_selected > 0)
            {
                option_selected--;

                scr_menu_soul_position(obj_soul.x, obj_soul.y - 25);

                scr_sound_play(snd_menumove);
            }

            keyboard_clear(global.up);
        }

        if (keyboard_check(global.down))
        {
            if (option_selected < 8)
            {
                option_selected++;

                scr_menu_soul_position(obj_soul.x, obj_soul.y + 25);

                scr_sound_play(snd_menumove);
            }

            keyboard_clear(global.down);
        }
    }


    // --------------------------------------------------
    // Normal options
    // --------------------------------------------------

    if (!controls)
    {
        // Volume.
        if (option_selected == 0)
        {
            if (
                keyboard_check(vk_enter)
                || keyboard_check(ord("Z"))
            )
            {
                selected_volume = !selected_volume;

                keyboard_clear(ord("Z"));
                keyboard_clear(vk_enter);

                scr_sound_play(snd_select);
            }

            if (selected_volume)
            {
                if (keyboard_check(global.left))
                {
                    if (global.volume > 0)
                        global.volume--;
                }

                if (keyboard_check(global.right))
                {
                    if (global.volume < 100)
                        global.volume++;
                }
            }
        }


        // Controls.
        if (option_selected == 1)
        {
            if (
                keyboard_check(global.confirm)
                || keyboard_check(vk_enter)
            )
            {
                keyboard_clear(ord("Z"));
                keyboard_clear(vk_enter);

                controls = true;
                option_selected = 0;

                scr_menu_soul_position(98, 155);
            }
        }


        // VFX.
        if (option_selected == 2)
        {
            if (
                keyboard_check(vk_enter)
                || keyboard_check(ord("Z"))
            )
            {
                if (val == "No")
                    val = "Yes";
                else
                    val = "No";

                keyboard_clear(ord("Z"));
                keyboard_clear(vk_enter);

                scr_sound_play(snd_select);
            }
        }


        // Fullscreen.
        if (option_selected == 3)
        {
            if (
                keyboard_check(vk_enter)
                || keyboard_check(ord("Z"))
            )
            {
                global.fullscreen = !global.fullscreen;

                window_set_fullscreen(global.fullscreen);

                keyboard_clear(ord("Z"));
                keyboard_clear(vk_enter);

                scr_sound_play(snd_select);
            }
        }


        // Run.
        if (option_selected == 4)
        {
            if (
                keyboard_check(vk_enter)
                || keyboard_check(ord("Z"))
            )
            {
                obj_mainchara.autorun = !obj_mainchara.autorun;

                keyboard_clear(ord("Z"));
                keyboard_clear(vk_enter);

                scr_sound_play(snd_select);
            }
        }


        // Quit / close options.
        if (option_selected == 6)
        {
            if (
                keyboard_check(vk_enter)
                || keyboard_check(ord("Z"))
            )
            {
                options_menu_active = false;
                active = true;

                option_selected = 0;

                scr_menu_soul_destroy();

                keyboard_clear(ord("Z"));
                keyboard_clear(vk_enter);

                scr_sound_play(snd_select);
            }
        }
    }


    // --------------------------------------------------
    // Controls configuration
    // --------------------------------------------------

    else
    {
        // Cancel key remapping.
        if (keyboard_check(vk_shift) || !selected_a_control)
        {
            keyboard_clear(ord(global.cancel));
            keyboard_clear(vk_shift);

            selected_color = c_aqua;
            selected_a_control = false;
        }


        // Confirm controls menu selection.
        if (
            keyboard_check(vk_enter)
            || keyboard_check(global.confirm)
        )
        {
            if (!selected_a_control)
            {
                selected_a_control = true;
                selected_color = c_red;

                keyboard_clear(vk_enter);
                keyboard_clear(global.confirm);

                io_clear();
            }

            // Reset defaults.
            if (option_selected == 7)
            {
                scr_sound_play(snd_save);

                selected_a_control = false;
                selected_color = c_yellow;

                reset_defaults();
            }

            // Save configuration and return to options.
            if (option_selected == 8)
            {
                save_key_config();

                selected_a_control = false;
                option_selected = 1;
                controls = false;

                scr_menu_soul_position(x + 140, y + 190);
            }
        }


        // --------------------------------------------------
        // Remap selected key
        // --------------------------------------------------

        if (selected_a_control)
        {
            if (!instance_exists(obj_remapkey))
            {
                instance_create_depth(x, y, depth, obj_remapkey);
            }

            if (keyboard_check(vk_anykey))
            {
                switch (option_selected)
                {
                    case 0:
                        global.down = obj_remapkey.key;
                        conflicting_keys("down");
                    break;

                    case 1:
                        global.right = obj_remapkey.key;
                        conflicting_keys("right");
                    break;

                    case 2:
                        global.up = obj_remapkey.key;
                        conflicting_keys("up");
                    break;

                    case 3:
                        global.left = obj_remapkey.key;
                        conflicting_keys("left");
                    break;

                    case 4:
                        global.confirm = obj_remapkey.key;
                        conflicting_keys("confirm");
                    break;

                    case 5:
                        global.cancel = obj_remapkey.key;
                        conflicting_keys("cancel");
                    break;

                    case 6:
                        global.menu = obj_remapkey.key;
                        conflicting_keys("menu");
                    break;
                }
            }
        }
    }


    // --------------------------------------------------
    // Update option display values
    // --------------------------------------------------

    if (!obj_mainchara.autorun)
        run = "OFF";
    else
        run = "ON";

    if (!global.fullscreen)
        fullscreen = "No";
    else
        fullscreen = "Yes";
}


// ==================================================
// 13. MESSAGE FADE
// ==================================================

if (acomment)
{
    if (amessagetemp_alpha > 0)
    {
        amessagetemp_alpha -= 0.01;

        move_hp += 0.5;
        hp_alpha -= 0.03;
    }
    else
    {
        amessagetemp_alpha = 1;
        acomment = false;
    }
}


// ==================================================
// DEBUG
// ==================================================

/*
show_debug_message("Move hp = " + string(move_hp));
show_debug_message("draw hp = " + string(draw_hp));
show_debug_message("previous hp = " + string(previous_hp));
*/