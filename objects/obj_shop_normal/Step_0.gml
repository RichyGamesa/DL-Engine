
/// obj_shop Step Event


// ==================================================
// SOUL CREATION
// ==================================================

if (image_index < 1 && !sell_mode && !talk)
{
    if (!instance_exists(obj_soul))
    {
        var _soul = scr_menu_soul_create(t_x + 233, t_y + 133, -2);
        _soul.image_xscale = 0.5;
        _soul.image_yscale = 0.5;
    }
    else if (obj_soul.x < 233)
    {
        scr_menu_soul_destroy();

        var _soul = scr_menu_soul_create(t_x + 233, t_y + 133, -2);
        _soul.image_xscale = 0.5;
        _soul.image_yscale = 0.5;
    }
}


// ==================================================
// BUY MENU SOUL POSITION
// ==================================================

if (buying_mode)
{
    if (!confirm_buy && obj_soul.x > 27)
    {
        scr_menu_soul_destroy();
        var _soul = scr_menu_soul_create(15, 142, -2);

        _soul.image_xscale = 0.5;
        _soul.image_yscale = 0.5;
    }
}


// ==================================================
// MAIN MENU NAVIGATION
// ==================================================

if (!confirm_buy && !sell_mode && !soul_buy)
{
    if (scr_input_check_pressed(global.up, global.gamepad_up))
    {
        if (selected_button != 0)
        {
            selected_button = (selected_button - 1 + button_count) % button_count;
            obj_soul.y -= 20;
        }

        audio_play_sound(snd_menumove, 10, false);
    }
    else if (scr_input_check_pressed(global.down, global.gamepad_down))
    {
        if (selected_button != 3)
        {
            selected_button = (selected_button + 1) % button_count;
            obj_soul.y += 20;
        }

        audio_play_sound(snd_menumove, 10, false);
    }
}


// ==================================================
// MAIN MENU SELECTION
// ==================================================

if (image_index < 1)
{
    if (scr_input_check_pressed(global.confirm, global.gamepad_confirm))
    {
        if (!sell_mode && !talk && !soul_buy)
        {
            audio_play_sound(snd_select, 10, false);

            keyboard_clear(vk_enter);
            keyboard_clear(global.confirm);

            displayed_current_index = 0;

            switch (selected_button)
            {
                case 0:
                    // BUY
                    buying_mode = true;
                    image_index = 1;
                    current_text = buy_message;
                    break;

                case 1:
                    // SELL
                    sell_mode = true;
                    current_text = sell_message;

                    scr_menu_soul_position(t_x + 25, t_y + 138);
                    break;

                case 2:
                    // TALK
                    keyboard_clear(global.confirm);
                    keyboard_clear(vk_enter);

                    audio_play_sound(snd_select, 10, false);

                    Last_pos = obj_soul.y;
                    talk = true;

                    if (choose_talk)
                    {
                        scr_menu_soul_position(t_x + 20, t_y + 144);

                        last_y = t_y + 144;
                        selected_button = 0;

                        current_text = talk_message;
                        displayed_current_index = 0;
                        confirm_buy = false;
                    }
                    else
                    {
                        image_index = 2;
                        scr_menu_soul_destroy();

                        shop_talk(dialogue);
                    }
                    break;

                case 3:
                    // EXIT
                    current_text = leave_message;
                    alarm[1] = 30;
                    break;
            }
        }
    }
}


// ==================================================
// BUYING
// ==================================================

if (buying_mode)
{
    // Menu animation
    if (menu_shop_pos != 0)
        menu_shop_pos += 5;


    // Shopkeeper movement
    if (shop_keeper_idle != noone)
    {
        if (shop_keeper_x > shop_keeper_target_x)
            shop_keeper_x -= 1;
    }


    if (!confirm_buy)
    {
        if (keyboard_check_pressed(vk_enter) ||
            scr_input_check_pressed(global.confirm, global.gamepad_confirm))
        {
            Last_pos = obj_soul.y;

            scr_menu_soul_position(t_x + 230, t_y + 188);

            confirm_buy = true;

            keyboard_clear(vk_enter);
            keyboard_clear(global.confirm);
        }

        if (scr_input_check(global.cancel, global.gamepad_cancel))
        {
            scr_menu_soul_position(t_x + 233, t_y + 133);

            image_index = 0;
            displayed_current_index = 0;

            current_text = welcome_message;
            buying_mode = false;
            selected_button = 0;

            keyboard_clear(vk_shift);
            keyboard_clear(global.cancel);

            menu_shop_pos = -90;
        }
    }


    if (confirm_buy)
    {
        // YES / NO navigation
        if (scr_input_check(global.up, global.gamepad_up))
        {
            if (soul_buy != 0)
            {
                soul_buy = 0;
                obj_soul.y -= 15;
            }

            scr_sound_play(snd_menumove);
            keyboard_clear(global.up);
        }

        if (scr_input_check(global.down, global.gamepad_down))
        {
            if (soul_buy != 1)
            {
                soul_buy = 1;
                obj_soul.y += 15;
            }

            scr_sound_play(snd_menumove);
            keyboard_clear(global.down);
        }


        // Confirm purchase
        if (scr_input_check(global.confirm, global.gamepad_confirm))
        {
            keyboard_clear(vk_enter);
            keyboard_clear(global.confirm);

            if (soul_buy == 0)
            {
                if (global.gold > shop_prices[selected_button])
                {
                    audio_play_sound(snd_heavyswing, 2, false);

                    global.gold -= shop_prices[selected_button];

                    show_debug_message("Selected = " + string(shop_items[selected_button]));
                    show_debug_message("Type = " + string(shop_desc_type[selected_button]));

                    if (shop_desc_type[selected_button] == "Item")
                    {
                        add_items_dark(shop_items[selected_button]);
                    }

                    if (shop_desc_type[selected_button] == "Weapon")
                    {
                        add_weapon(shop_items[selected_button]);
                    }

                    if (shop_desc_type[selected_button] == "Armor")
                    {
                        add_armor(shop_items[selected_button]);
                    }

                    current_text = buy_confirm;
                }

                if (global.gold < shop_prices[selected_button])
                {
                    current_text = buy_0_dollars;
                }

                scr_menu_soul_position(15, Last_pos);

                confirm_buy = false;
                soul_buy = 0;

                audio_play_sound(snd_select, 1, false);
            }


            if (soul_buy == 1)
            {
                current_text = buy_refuse;
                displayed_current_index = 0;

                scr_menu_soul_position(15, Last_pos);

                confirm_buy = false;
                soul_buy = 0;

                scr_sound_play(snd_heavyswing);
            }
        }


        // Cancel purchase
        if (keyboard_check(vk_shift) ||
            scr_input_check(global.cancel, global.gamepad_cancel))
        {
            scr_menu_soul_position(15, Last_pos);

            confirm_buy = false;
            current_text = buy_refuse;
            displayed_current_index = 0;
            soul_buy = 0;

            audio_play_sound(snd_heavyswing, 1, false);

            keyboard_clear(vk_shift);
            keyboard_clear(global.cancel);
        }
    }
}


// ==================================================
// SHOPKEEPER RETURN MOVEMENT
// ==================================================

if (shop_keeper_idle != noone && !buying_mode)
{
    if (shop_keeper_x < shop_keeper_home_x)
        shop_keeper_x += 1;
}


// ==================================================
// SELLING
// ==================================================

if (sell_mode)
{
    if (!selected_an_option_sell)
    {
        // Category navigation
        if (scr_input_check_pressed(global.up, global.gamepad_up))
        {
            if (selected_option_sell != 0)
            {
                selected_option_sell -= 1;
                obj_soul.y -= 20;
            }

            audio_play_sound(snd_menumove, 10, false);
        }
        else if (scr_input_check_pressed(global.down, global.gamepad_down))
        {
            if (selected_option_sell != 4)
            {
                selected_option_sell += 1;
                obj_soul.y += 20;
            }

            audio_play_sound(snd_menumove, 10, false);
        }


        // Select category
        if (scr_input_check_pressed(global.confirm, global.gamepad_confirm))
        {
            keyboard_clear(vk_enter);
            keyboard_clear(global.confirm);

            last_y = obj_soul.y;

            switch (selected_option_sell)
            {
                case 0:
                    array_sell = global.items_dark;
                    array_lenght = count_non_empty_elements(array_sell);
                    current_text = sell_item;
                    selected_an_option_sell = true;

                    scr_menu_soul_position(t_x + 25, t_y + 145);
                    break;

                case 1:
                    array_sell = global.weapons;
                    array_lenght = count_non_empty_elements(array_sell);
                    current_text = sell_weapon;
                    selected_an_option_sell = true;

                    scr_menu_soul_position(t_x + 25, t_y + 145);
                    break;

                case 2:
                    array_sell = global.armors;
                    array_lenght = count_non_empty_elements(array_sell);
                    current_text = sell_armor;
                    selected_an_option_sell = true;

                    scr_menu_soul_position(t_x + 25, t_y + 145);
                    break;

                case 3:
                    array_sell = global.items_dark_save;
                    array_lenght = count_non_empty_elements(array_sell);
                    current_text = sell_item;
                    selected_an_option_sell = true;

                    scr_menu_soul_position(t_x + 25, t_y + 145);
                    break;

                case 4:
                    sell_mode = false;

                    scr_menu_soul_position(t_x + 233, t_y + 153);

                    selected_button = 1;
                    selected_option_sell = 0;
                    selected_an_option_sell = false;

                    displayed_current_index = 0;
                    current_text = welcome_message;
                    break;
            }

            scr_sound_play(snd_select);
        }


        // Return to main menu
        if (keyboard_check(vk_shift) ||
            scr_input_check(global.cancel, global.gamepad_cancel))
        {
            sell_mode = false;

            scr_menu_soul_position(t_x + 233, t_y + 153);

            selected_option_sell = 0;
            selected_button = 1;

            displayed_current_index = 0;
            current_text = welcome_message;

            keyboard_clear(vk_shift);
            keyboard_clear(global.cancel);
        }
    }


    if (selected_an_option_sell)
    {
        // Empty inventory
        if (array_lenght <= 0 && selected_option_sell != 4)
        {
            selected_an_option_sell = false;
            displayed_current_index = 0;
            current_text = sell_empty;
        }


        if (!confirm_buy)
        {
            // Item navigation
            if (scr_input_check_pressed(global.up, global.gamepad_up))
            {
                if (selected_sell != 0)
                {
                    selected_sell -= 1;
                    scroll_y -= item_height;
                }

                audio_play_sound(snd_menumove, 10, false);
            }
            else if (scr_input_check_pressed(global.down, global.gamepad_down))
            {
                if (selected_sell != array_lenght - 1)
                {
                    selected_sell += 1;
                    scroll_y += item_height;
                }

                audio_play_sound(snd_menumove, 10, false);
            }


            // Select item
            if (scr_input_check_pressed(global.confirm, global.gamepad_confirm))
            {
                keyboard_clear(vk_enter);
                keyboard_clear(global.confirm);

                Last_pos = obj_soul.y;

                scr_menu_soul_position(t_x + 230, t_y + 188);

                confirm_buy = true;

                scr_sound_play(snd_select);

                keyboard_clear(vk_enter);
                keyboard_clear(global.confirm);
            }


            // Return to categories
            if (scr_input_check(global.cancel, global.gamepad_cancel))
            {
                selected_an_option_sell = false;
                selected_sell = 0;
                scroll_y = 0;

                scr_menu_soul_position(obj_soul.x, last_y);

                current_text = sell_message;
                displayed_current_index = 0;

                keyboard_clear(vk_shift);
                keyboard_clear(global.cancel);
            }
        }


        if (confirm_buy)
        {
            // YES / NO navigation
            if (scr_input_check(global.up, global.gamepad_up))
            {
                if (soul_buy != 0)
                {
                    soul_buy = 0;
                    obj_soul.y -= 15;
                }

                scr_sound_play(snd_menumove);
                keyboard_clear(global.up);
            }

            if (scr_input_check(global.down, global.gamepad_down))
            {
                if (soul_buy != 1)
                {
                    soul_buy = 1;
                    obj_soul.y += 15;
                }

                scr_sound_play(snd_menumove);
                keyboard_clear(global.down);
            }


            // Confirm selling
            if (scr_input_check_pressed(global.confirm, global.gamepad_confirm))
            {
                keyboard_clear(vk_enter);
                keyboard_clear(global.confirm);

                if (soul_buy == 0)
                {
                    scr_menu_soul_position(t_x + 25, t_y + 145);

                    global.gold += value;

                    array_delete(array_sell, selected_sell, 1);

                    array_lenght -= 1;

                    current_text = sell_yes;
                    confirm_buy = false;
                    soul_buy = 0;

                    if (array_lenght == 0)
                        scr_menu_soul_position(t_x + 25, last_y);

                    scr_sound_play(snd_swing);
                    audio_sound_pitch(snd_swing, 0.5);
                }

                if (soul_buy == 1)
                {
                    scr_menu_soul_position(t_x + 25, Last_pos);

                    confirm_buy = false;
                    displayed_current_index = 0;
                    current_text = sell_no;
                    soul_buy = 0;

                    scr_sound_play(snd_swing);
                }
            }


            // Cancel selling
            if (keyboard_check(vk_shift) ||
                scr_input_check(global.cancel, global.gamepad_cancel))
            {
                keyboard_clear(vk_shift);
                keyboard_clear(global.cancel);

                scr_menu_soul_position(t_x + 25, Last_pos);

                confirm_buy = false;
                displayed_current_index = 0;
                current_text = sell_no;
                soul_buy = 0;

                scr_sound_play(snd_swing);
            }
        }
    }
}


// ==================================================
// TALKING
// ==================================================

if (talk == true)
{
    if (!choose_talk)
    {
        if (!instance_exists(oTextbox_shop))
        {
            image_index = 0;

            if (!instance_exists(obj_soul))
            {
                var _soul = scr_menu_soul_create(t_x + 20, Last_pos, -2);
                _soul.image_xscale = 0.5;
                _soul.image_yscale = 0.5;
            }

            talk = false;
        }
    }
    else
    {
        if (soul_buy == false)
        {
            image_index = 0;

            if (!instance_exists(obj_soul))
            {
                var _soul = scr_menu_soul_create(t_x + 20, last_y, -2);
                _soul.image_xscale = 0.5;
                _soul.image_yscale = 0.5;
            }

            if (scr_input_check(global.confirm, global.gamepad_confirm))
            {
                keyboard_clear(global.confirm);
                keyboard_clear(vk_enter);

                shop_talk(talk_choices[selected_button]);

                soul_buy = true;
                last_y = obj_soul.y;
            }

            if (scr_input_check(global.cancel, global.gamepad_cancel))
            {
                scr_menu_soul_position(t_x + 233, Last_pos);

                image_index = 0;
                displayed_current_index = 0;

                current_text = welcome_message;
                confirm_buy = false;
                selected_button = 2;
                talk = false;

                keyboard_clear(vk_shift);
                keyboard_clear(global.cancel);
            }
        }

        if (soul_buy)
        {
            image_index = 2;
            scr_menu_soul_destroy();
        }
    }
}


// ==================================================
// TEXT DISPLAY
// ==================================================

if (displayed_current_index < string_length(current_text))
{
    displayed_current_index += display_speed;

    displayed_current = string_copy(
        current_text,
        1,
        displayed_current_index
    );

    shop_keeper_current_sprite = shop_keeper_talk;
}
else
{
    displayed_current = current_text;

    if (!soul_buy)
        shop_keeper_current_sprite = shop_keeper_idle;
}


if (!soul_buy)
{
    shop_keeper_image_index += 0.25;
}





// ==================================================
// INVENTORY SPACE
// ==================================================

// ITEM SPACE

var _item_space = scr_shop_get_item_space();

empty_longness = _item_space.total;
empty_longness_save = _item_space.storage;

empty_longness_weapon = 48 - count_non_empty_elements(global.weapons);
empty_longness_armor = 48 - count_non_empty_elements(global.armors);
