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
mainchara.can_move = false;

// Follow the camera.
x = camera_get_view_x(view_camera[0]);
y = camera_get_view_y(view_camera[0]);

if !(disabled)
{
if down_value > 0
{
down_value-= down_speed;
scr_sound_play(snd_smallswing)
}
if down_value < 0
down_value = 0;


}
if disabled
{
if down_value < 80
down_value+= down_speed;

if down_value > 80
instance_destroy()
}


// ==================================================
// 2. MAIN MENU NAVIGATION
// ==================================================

if (active)
{
    if (scr_input_check_pressed(global.left, global.gamepad_left))
    {
        if (selected_button > 0)
            selected_button--;
        else
            selected_button = 3;

        audio_play_sound(snd_menumove, 10, false);

    }
    else if (scr_input_check_pressed(global.right, global.gamepad_right))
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
        if (scr_input_check_pressed(global.left, global.gamepad_left))
        {
            if (selected_other > 0)
            {
                    selected_other--;

                    if (instance_exists(obj_soul))
                        scr_menu_soul_position(obj_soul.x - 120, obj_soul.y);
						
						audio_play_sound(snd_menumove, 10, false);
               }
			else
			{
			   selected_other = 2;	
			   
			    if (instance_exists(obj_soul))
                        scr_menu_soul_position(x + 403, obj_soul.y);   //163 (start soul x) + 120 + 120 = 403
						audio_play_sound(snd_menumove, 10, false);
			}

            }
        else if (scr_input_check_pressed(global.right, global.gamepad_right))
        {
            if (selected_other < 2)
            {
                    selected_other++

                    if (instance_exists(obj_soul))
                        scr_menu_soul_position(obj_soul.x + 120, obj_soul.y);
						audio_play_sound(snd_menumove, 10, false);
                }
			else
			{
			       selected_other = 0

                    if (instance_exists(obj_soul))
                        scr_menu_soul_position(x + 163, obj_soul.y);
						audio_play_sound(snd_menumove, 10, false);
			}

        }
            
    }

//show_debug_message("selected other = " + string(selected_other))

    // --------------------------------------------------
    // Key item navigation
    // --------------------------------------------------

    if (key_menu)
    {
        if (scr_input_check_pressed(global.left, global.gamepad_left))
        {
            if (key_selected % max_items_per_row != 0)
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
        else if (scr_input_check_pressed(global.right, global.gamepad_right))
        {
				
		 if (key_selected % max_items_per_row != max_items_per_row - 1
             && key_selected < length - 1
              )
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

        if (scr_input_check_pressed(global.down, global.gamepad_down))
        {
            if (key_selected + 2 < lenght_key)
            {
                key_selected += 2;

                if (instance_exists(obj_soul))
                    scr_menu_soul_position(obj_soul.x, obj_soul.y + 33);

                audio_play_sound(snd_menumove, 10, false);
            }
        }

        if (scr_input_check_pressed(global.up, global.gamepad_up))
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
            if (scr_input_check_pressed(global.left, global.gamepad_left))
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
            else if (scr_input_check_pressed(global.right, global.gamepad_right))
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

            if (scr_input_check_pressed(global.up, global.gamepad_up))
            {
                if (item_selected - max_items_per_row >= 0)
                {
                    item_selected -= max_items_per_row;

                    if (instance_exists(obj_soul))
                        scr_menu_soul_position(obj_soul.x, obj_soul.y - 33);

                    audio_play_sound(snd_menumove, 10, false);
                }
            }

            if (scr_input_check_pressed(global.down, global.gamepad_down))
            {
                if (item_selected + max_items_per_row < length)
                {
                    item_selected += max_items_per_row;

                    if (instance_exists(obj_soul))
                        scr_menu_soul_position(obj_soul.x, obj_soul.y + 33);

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
    if (scr_input_check_pressed(global.cancel, global.gamepad_cancel))
    {
        //obj_mainchara.can_move = true;
        active = false;
		disabled = true;
		global.darkmenu_button = selected_button;
        //instance_destroy();
    }
}
else if (scr_input_check_pressed(global.cancel, global.gamepad_cancel))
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

            keyboard_clear(global.cancel);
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
                //image_index = 0;

                key_selected = 0;
                item_selected = 0;

                key_menu = false;
                item_menu = false;
                toss = false;

                item_menu_active = true;
				
				selecting_item = false;

                scr_menu_soul_position(last_x, y + 127);

                keyboard_clear(global.cancel);
                keyboard_clear(vk_shift);
            }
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
			
			selecting_weapon = false;
            selecting_armor = false;
			
			scroll_y = 0;

			weapon_selected = 0;
			armor_selected = 0;

			equipment_y = -1;

            scr_menu_soul_destroy();
        }
        else if (selecting_bars)
		{
		    scr_menu_soul_position(last_x, y + 150);

		    selecting_bars = false;
		    selecting_person = true;

		    // Clear the previous equipment list state.
		    //selecting_weapon = false;
		    //selecting_armor = false;

		    //equipment_y = -1;
		    //equipment_list_type = "";
		    //scroll_y = 0;

		    keyboard_clear(global.cancel);
		    keyboard_clear(global.cancel);
		    keyboard_clear(vk_shift);
		}
        else if (selecting_weapon || selecting_armor)
		{
		    // Remember the current position in the equipment list.
		    equipment_y = obj_soul.y - y;

		    scr_menu_soul_position(x + 315, last_y);

            selecting_bars = true;

            keyboard_clear(global.cancel);
            keyboard_clear(vk_shift);
        }
    }
	
	
	// --------------------------------------------------
	// Power submenu
	// --------------------------------------------------

	if (power_menu_active)
	{
	    if (!selecting_magic)
	    {
	        //selected_info = 0;

	        power_menu_active = false;
	        active = true;

	        selected_button -= 4;

	        scr_menu_soul_destroy();

	        keyboard_clear(global.cancel);
	        keyboard_clear(vk_shift);
	    }
	    else
	    {
	        // Return to the previously selected character.
	        selecting_magic = false;
	        selected_power = -999;

	        scr_menu_soul_position(last_x, y + 150);

	        keyboard_clear(global.cancel);
	        keyboard_clear(vk_shift);
	        keyboard_clear(global.cancel);
	    }
	}


    // --------------------------------------------------
    // Options submenu
    // --------------------------------------------------

    if (options_menu_active && settings_enabled)
    {
        if (selected_volume)
        {
            selected_volume = false;

            keyboard_clear(global.cancel);
            keyboard_clear(vk_shift);
        }
        else if (!controls)
        {
            options_menu_active = false;
            active = true;

            option_selected = 0;
            selected_button -= 4;

            scr_menu_soul_destroy();

            keyboard_clear(global.cancel);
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
        || scr_input_check_pressed(global.confirm, global.gamepad_confirm)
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

                    keyboard_clear(global.confirm);
                    keyboard_clear(vk_enter);
                break;


                case 1: // Equip
                    active = false;

                    equip_menu_active = true;
                    selected_member_equip = 0;

                    selecting_person = true;
                    selecting_weapon = false;
                    selecting_armor = false;

                    keyboard_clear(global.confirm);
                    keyboard_clear(vk_enter);
                break;


                case 2: // Power
                    active = false;

                    power_menu_active = true;
                    //selected_info = 0;
                    selecting_magic = false;

                    dog = random_range(1, 10);

                    keyboard_clear(global.confirm);
                    keyboard_clear(vk_enter);
                break;


                case 3: // Options
                    active = false;
                    options_menu_active = true;

                    keyboard_clear(global.confirm);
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
    scr_menu_soul_create(x + 163, y + 127, -99991);


    // --------------------------------------------------
    // Key item category
    // --------------------------------------------------

    if (selected_other > 1 && !key_menu)
    {
        if (keyboard_check_pressed(vk_enter)|| scr_input_check_pressed(global.confirm, global.gamepad_confirm))
        {
            keyboard_clear(global.confirm);
            keyboard_clear(vk_enter);

            last_x = obj_soul.x;

            key_menu = true;

            scr_menu_soul_position(x + 128, y + 167);

            //image_index = 4;
        }
    }


    // --------------------------------------------------
    // Normal item / toss categories
    // --------------------------------------------------

    if (selected_other >= 0 && selected_other <= 2)
    {
        if (!item_menu && !toss)
        {
            if (keyboard_check(vk_enter)|| scr_input_check_pressed(global.confirm, global.gamepad_confirm))
            {
                if (selected_other == 0 && length > 0)
                {
                    keyboard_clear(global.confirm);
                    keyboard_clear(vk_enter);

                    item_menu = true;

                    last_x = obj_soul.x;

                    scr_menu_soul_position(x + 128, y + 167);

                    //image_index = 4;
                }

                if (selected_other == 1 && length > 0)
                {
                    keyboard_clear(global.confirm);
                    keyboard_clear(vk_enter);

                    toss = true;

                    last_x = obj_soul.x;

                    scr_menu_soul_position(x + 128, y + 167);

                    //image_index = 4;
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

        scr_key_inventory_update();

        if (scr_input_check_pressed(global.confirm, global.gamepad_confirm))
        {
            keyboard_clear(global.confirm);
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
            scr_input_check_pressed(global.confirm, global.gamepad_confirm)
            || keyboard_check_pressed(vk_enter)
        )
        {
            if (item_selected >= 0 && item_selected < length)
            {
                // Save the SOUL position next to the selected item.
				last_item_x = obj_soul.x;
				last_item_y = obj_soul.y;

				selecting_item = false;
				selecting_member = true;

				selected_party_member = 0;

				scr_menu_soul_alpha(0);

                keyboard_clear(global.confirm);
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
	// Return from party member selection
	// --------------------------------------------------

	if (selecting_member && (scr_input_check_pressed(global.cancel, global.gamepad_cancel)
	        || keyboard_check_pressed(vk_shift)))
	{
	    // Return to item selection.
	    selecting_member = false;
	    selecting_item = true;

	    // Restore the SOUL next to the previously selected item.
	    scr_menu_soul_position(last_item_x, last_item_y);
	    scr_menu_soul_alpha(1);

	    keyboard_clear(global.cancel);
	    keyboard_clear(vk_shift);
	}


    // --------------------------------------------------
    // Party member selection
    // --------------------------------------------------

    if (selecting_member)
    {
        scr_iteminfo(global.items_dark[item_selected]);

        // Previous party member.
        if (scr_input_check_pressed(global.left, global.gamepad_left))
        {
            if (selected_party_member > 0)
                selected_party_member--;
            else
                selected_party_member = global.num_active_members - 1;

            audio_play_sound(snd_menumove, 2, false);
        }

        // Next party member.
        if (scr_input_check_pressed(global.right, global.gamepad_right))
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
            scr_input_check_pressed(global.confirm, global.gamepad_confirm)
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

            //image_index = 0;

            key_selected = 0;
            item_selected = 0;

            item_menu = false;

            scr_menu_soul_position(last_x, y + 133);
            scr_menu_soul_alpha(1);

            selected_party_member = 999;

            alarm[0] = 10;
            alarm[1] = 180;

            keyboard_clear(global.confirm);
            keyboard_clear(vk_enter);
        }
    }
}


// ==================================================
// 9. TOSS ITEMS
// ==================================================

if (toss)
{
    if (scr_input_check_pressed(global.confirm, global.gamepad_confirm))
	{
        keyboard_clear(global.confirm);
        keyboard_clear(vk_enter);

        array_delete(global.items_dark, item_selected, 1);

        show_debug_message(string(global.items_dark));

        audio_play_sound(snd_heavyswing, 2, false);

        //image_index = 0;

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

    // Get the currently selected party member.
	if (
	    selected_member_equip < 0
	    || selected_member_equip >= array_length(global.party_order)
	)
	{
	    selected_member_equip = 0;
	}

	var _member_name = global.party_order[selected_member_equip];
	var _member_data = scr_get_member_data(_member_name);

	// Validate member data.
	if (is_undefined(_member_data))
	    exit;

	// Validate equipment index.
	if (!variable_struct_exists(_member_data, "equipIndex"))
	{
	    show_debug_message(
	        "ERROR: Missing equipIndex for member: " + string(_member_name)
	    );
	    exit;
	}

	var _member_index = _member_data.equipIndex;

	// Update the equipment displayed for this character.
	scr_find_equipment(_member_name);


    // --------------------------------------------------
    // Create SOUL
    // --------------------------------------------------

    if (!instance_exists(obj_soul))
    {
        if (global.num_active_members == 1)
        {
            scr_menu_soul_create(_soul_x + 48, y + 150, -999999);
        }
        else if (global.num_active_members == 2)
        {
            distance_soul = 100;
            scr_menu_soul_create(_soul_x - 5, _soul_y - 15, -999999);
        }
        else if (global.num_active_members == 3)
        {
            distance_soul = 50;
            scr_menu_soul_create(_soul_x - 5, _soul_y - 15, -999999);
        }
    }


    // Only one party member means there is no selection to make.
    if (global.num_active_members == 1)
    {
        selected_member_equip = 0;
    }


    // --------------------------------------------------
    // Select party member
    // --------------------------------------------------

    if (selecting_person)
    {
		obj_soul.sprite_index = spr_soul_arrows;
		obj_soul.menu_animation = true;
		obj_soul.image_speed = 1;
		
        // Previous party member.
		if (scr_input_check_pressed(global.left, global.gamepad_left))
		{
		    keyboard_clear(global.left);

		    if (array_length(global.party_order) > 1)
		    {
		        if (selected_member_equip > 0)
		        {
		            selected_member_equip--;

		            scr_menu_soul_position(
		                obj_soul.x - distance_soul,
		                obj_soul.y
		            );
		        }
		        else
		        {
		            selected_member_equip = array_length(global.party_order) - 1;

		            scr_menu_soul_position(
		                obj_soul.x + distance_soul * (selected_member_equip),
		                obj_soul.y
		            );
		        }

		        scr_sound_play(snd_menumove);
		    }
		}


		// Next party member.
		if (scr_input_check_pressed(global.right, global.gamepad_right))
		{
		    keyboard_clear(global.right);

		    if (array_length(global.party_order) > 1)
		    {
		        if (selected_member_equip < array_length(global.party_order) - 1)
		        {
		            selected_member_equip++;

		            scr_menu_soul_position(
		                obj_soul.x + distance_soul,
		                obj_soul.y
		            );
		        }
		        else
		        {
		            selected_member_equip = 0;

		            scr_menu_soul_position(
		                obj_soul.x - distance_soul * (array_length(global.party_order) - 1),
		                obj_soul.y
		            );
		        }

		        scr_sound_play(snd_menumove);
		    }
		}

        if (scr_input_check_pressed(global.confirm, global.gamepad_confirm))
        {
			snd_play(snd_select);
			
            // The selected character is already determined by party_order.
            selecting_person = false;
            selecting_bars = true;

            last_x = obj_soul.x;
            
			if last_y == 0
            scr_menu_soul_position(x + 315, y + 276 - 145);
			else
			scr_menu_soul_position(x + 315, last_y);
			obj_soul.sprite_index = spr_soul;
			obj_soul.menu_animation = false;
			obj_soul.image_speed = 0;
			obj_soul.image_index = 0;

            //image_index = 4;

            keyboard_clear(global.confirm);
            keyboard_clear(vk_enter);
        }
    }


    // --------------------------------------------------
    // Select equipment slot
    // --------------------------------------------------

    else if (selecting_bars)
    {
        line_1 = (selected_bar == 0);
        line_2 = (selected_bar == 1);
        line_3 = (selected_bar == 2);
		
		last_y = obj_soul.y;

        if (scr_input_check_pressed(global.up, global.gamepad_up))
        {
            keyboard_clear(global.up);

            if (selected_bar > 0)
            {
                selected_bar--;

                scr_menu_soul_position(
                    obj_soul.x,
                    obj_soul.y - 30
                );
            }
			else
			{
                selected_bar = 2;

                scr_menu_soul_position(
                    obj_soul.x,
                    obj_soul.y + 60
                );
            }

            scr_sound_play(snd_menumove);
        }

        if (scr_input_check_pressed(global.down, global.gamepad_down))
        {
            keyboard_clear(global.down);

            if (selected_bar < 2)
            {
                selected_bar++;

                scr_menu_soul_position(
                    obj_soul.x,
                    obj_soul.y + 30
                );
				
            }
			else
			{
                selected_bar = 0;

                scr_menu_soul_position(
                    obj_soul.x,
                    obj_soul.y - 60
                );
            }

            scr_sound_play(snd_menumove);
        }
		
		if (selected_bar == 0)
            {
                selecting_weapon = true;
				selecting_armor = false;
            }
            else
            {
                selecting_armor = true;
				selecting_weapon = false;
            }

        if (scr_input_check_pressed(global.confirm, global.gamepad_confirm))
        {
			
			snd_play(snd_select);
			
            selecting_bars = false;
			
			// Determine which equipment list is being opened.
			var _next_equipment_list = "armor";

			if (selected_bar == 0)
			    _next_equipment_list = "weapon";

			// Reset only when changing between weapon and armor lists.
			if (equipment_list_type != _next_equipment_list)
			{
			    scroll_y = 0;

			    if (_next_equipment_list == "weapon")
			        weapon_selected = 0;
			    else
			        armor_selected = 0;

			    equipment_y = -1;
			}

			// Remember the currently selected list.
			equipment_list_type = _next_equipment_list;

			// Enter the selected list.
			selecting_bars = false;

			if (_next_equipment_list == "weapon")
			{
			    selecting_weapon = true;
			    selecting_armor = false;
			}
			else
			{
			    selecting_weapon = false;
			    selecting_armor = true;
			}

			// Restore the SOUL's previous position if this is the same list.
			if (equipment_y >= 0)
			    scr_menu_soul_position(x + 350, y + equipment_y);
			else
			    scr_menu_soul_position(x + 350, y + 250);

            keyboard_clear(global.confirm);
            keyboard_clear(vk_enter);
        }
    }


    // --------------------------------------------------
    // Select weapon
    // --------------------------------------------------

    else if (selecting_weapon)
    {
        var _weapon_count = array_length(global.weapons);

        // Update information for the currently highlighted weapon.
        if (weapon_selected >= 0 && weapon_selected < _weapon_count)
        {
            scr_weaponinfo(global.weapons[weapon_selected]);
        }

        // Navigation.
		if (scr_input_check_pressed(global.up, global.gamepad_up))
		{
		    if (weapon_selected > 0)
		    {
		        var _previous_scroll = scroll_y;

		        weapon_selected--;

		        keyboard_clear(global.up);
		        scr_sound_play(snd_menumove);

		        scr_equip_update_scroll(weapon_selected, _weapon_count);

		        // Move the SOUL only if the viewport did not change.
		        if (scroll_y == _previous_scroll)
		        {
		            scr_menu_soul_position(
		                obj_soul.x,
		                obj_soul.y - item_height
		            );
		        }
		    }
		}
		else if (scr_input_check(global.down, global.gamepad_down))
		{
		    if (weapon_selected < _weapon_count - 1)
		    {
		        var _previous_scroll = scroll_y;

		        weapon_selected++;

		        keyboard_clear(global.down);
		        scr_sound_play(snd_menumove);

		        scr_equip_update_scroll(weapon_selected, _weapon_count);

		        // Move the SOUL only if the viewport did not change.
		        if (scroll_y == _previous_scroll)
		        {
		            scr_menu_soul_position(
		                obj_soul.x,
		                obj_soul.y + item_height
		            );
		        }
		    }
		}


        // --------------------------------------------------
        // Equip selected weapon
        // --------------------------------------------------

        if (scr_input_check_pressed(global.confirm, global.gamepad_confirm))
        {
            amessagetemp_alpha = 1;

            if (weapon_selected >= 0 && weapon_selected < _weapon_count)
            {
                // Check whether this weapon can be used by this character.
                if (global.weapon_characters[_member_index])
                {
                    // Swap the selected weapon with the equipped one.
                    global.weapons[weapon_selected] = global.weapon[_member_index];
                    global.weapon[_member_index] = weaponnametemp;

                    // Apply the new weapon's stats.
                    scr_equip_weapon(_member_name);

                    //weapon_selected = 0;

                    selecting_weapon = false;
                    selecting_bars = true;
					
					equipment_y = obj_soul.y - y;
                    scr_menu_soul_position(x + 315, last_y);


                    if (!audio_is_playing(snd_smallswing))
                    {
                        audio_play_sound(snd_smallswing, 2, false);
                    }
                }
                else
                {
                    if (!audio_is_playing(snd_cantselect))
                    {
                        audio_play_sound(snd_cantselect, 2, false);
                    }
                }
            }

            scr_equip_save_weapon_reaction(_member_name);

            keyboard_clear(global.confirm);
            keyboard_clear(vk_enter);
        }
    }


    // --------------------------------------------------
    // Select armor
    // --------------------------------------------------

    else if (selecting_armor)
    {
        var _armor_count = array_length(global.armors);

        // Update information for the currently highlighted armor.
        if (armor_selected >= 0 && armor_selected < _armor_count)
        {
            scr_armorinfo(global.armors[armor_selected]);
        }

        // Navigation.
		if (scr_input_check(global.up, global.gamepad_up))
		{
		    if (armor_selected > 0)
		    {
		        var _previous_scroll = scroll_y;

		        armor_selected--;

		        keyboard_clear(global.up);
		        scr_sound_play(snd_menumove);

		        scr_equip_update_scroll(armor_selected, _armor_count);

		        if (scroll_y == _previous_scroll)
		        {
		            scr_menu_soul_position(
		                obj_soul.x,
		                obj_soul.y - item_height
		            );
		        }
		    }
		}
		else if (scr_input_check(global.down, global.gamepad_down))
		{
		    if (armor_selected < _armor_count - 1)
		    {
		        var _previous_scroll = scroll_y;

		        armor_selected++;

		        keyboard_clear(global.down);
		        scr_sound_play(snd_menumove);

		        scr_equip_update_scroll(armor_selected, _armor_count);

		        if (scroll_y == _previous_scroll)
		        {
		            scr_menu_soul_position(
		                obj_soul.x,
		                obj_soul.y + item_height
		            );
		        }
		    }
		}


        // --------------------------------------------------
        // Equip selected armor
        // --------------------------------------------------

        if (scr_input_check_pressed(global.confirm, global.gamepad_confirm))
        {
            amessagetemp_alpha = 1;

            if (armor_selected >= 0 && armor_selected < _armor_count)
            {
                // Check whether this armor can be used by this character.
                if (global.armor_characters[_member_index])
                {
                    // The selected bar determines which armor slot is used.
                    equipping_armor_slot = selected_bar;

                    if (equipping_armor_slot == 1)
                    {
                        global.armors[armor_selected] = global.armor_1[_member_index];
                        global.armor_1[_member_index] = armornametemp;
                    }
                    else if (equipping_armor_slot == 2)
                    {
                        global.armors[armor_selected] = global.armor_2[_member_index];
                        global.armor_2[_member_index] = armornametemp;
                    }

                    // Apply the new armor's stats.
                    scr_equip_armor(_member_name, equipping_armor_slot);

                    //armor_selected = 0;

                    selecting_armor = false;
                    selecting_bars = true;

                    equipment_y = obj_soul.y - y;
                    scr_menu_soul_position(x + 315, last_y);

                    if (!audio_is_playing(snd_smallswing))
                    {
                        audio_play_sound(snd_smallswing, 2, false);
                    }
                }
                else
                {
                    if (!audio_is_playing(snd_cantselect))
                    {
                        audio_play_sound(snd_cantselect, 2, false);
                    }
                }
            }

            // Store the reaction for the currently selected member.
			var _reaction_text = variable_instance_get(id, _member_data.reactionVar);

			_member_data.reaction = _reaction_text;
			reaction_member_index = selected_member_equip;

			acomment = (_reaction_text != "");

            keyboard_clear(global.confirm);
            keyboard_clear(vk_enter);
        }
    }
}

// ==================================================
// 11. POWER / INFO MENU
// ==================================================

if (power_menu_active)
{
    // ==================================================
    // INITIALIZATION
    // ==================================================

    // Validate the selected party member.
    if (
        selected_info < 0
        || selected_info >= array_length(global.party_order)
    )
    {
        selected_info = 0;
    }

    // Get the selected character.
    name_selected = global.party_order[selected_info];

    // Get this character's spells.
    var _spell_array = scr_get_spells(name_selected);

    array_spell = array_length(_spell_array);

    if (global.num_active_members == 1)
        array_spell = 1;



		
    
	// ==================================================
	// SOUL POSITION
	// ==================================================

	var _soul_x = x + 270 - 150;
	var _soul_y = y + 276 - 5 - 102;

	// Use the same spacing as the Equip menu.
	if (global.num_active_members == 2)
		   distance_soul = 100;
	else if (global.num_active_members == 3)
		   distance_soul = 50;


	// ==================================================
	// CREATE SOUL
	// ==================================================

	if (!instance_exists(obj_soul))
	{
		   if (global.num_active_members == 1)
		   {
		       scr_menu_soul_create(_soul_x + 48, y + 150, -999999);
		   }
		   else
		   {
		       scr_menu_soul_create(_soul_x - 5, _soul_y - 15, -999999);
		   }
	}


    // ==================================================
    // SELECT PARTY MEMBER
    // ==================================================

    if (!selecting_magic)
    {
        // Only one party member means there is no selection to make.
        if (global.num_active_members == 1)
        {
            selected_info = 0;
        }

        // Use the animated arrows while selecting a character.
        obj_soul.sprite_index = spr_soul_arrows;
        obj_soul.menu_animation = true;
        obj_soul.image_speed = 1;


        // --------------------------------------------------
        // Navigation
        // --------------------------------------------------
        
		var max_member = array_length(global.party_order) - 1;
		
        if (scr_input_check_pressed(global.left, global.gamepad_left))
        {
			scr_sound_play(snd_menumove);
			
            if (selected_info > 0)
            {
                selected_info--;
 
            }
			else
			{
				selected_info = max_member
			}

            keyboard_clear(global.left);
        }

        if (scr_input_check_pressed(global.right, global.gamepad_right))
        {
			scr_sound_play(snd_menumove);
			
            if (selected_info < max_member)
            {
                selected_info++;

                dog = random_range(1, 10);

                
            }
			else
			{
				selected_info = 0;
			}

            keyboard_clear(global.right);
        }
		
		// --------------------------------------------------
		// Calculate SOUL position
		// --------------------------------------------------

		if (global.num_active_members == 1)
		{
		    scr_menu_soul_position(
		        _soul_x + 48,
		        y + 150
		    );
		}
		else
		{
		    scr_menu_soul_position(
		        _soul_x - 5 + (selected_info * distance_soul),
		        _soul_y - 15
		    );
		}



        // --------------------------------------------------
        // Enter abilities
        // --------------------------------------------------

        if (
            scr_input_check_pressed(global.confirm, global.gamepad_confirm)
            || keyboard_check_pressed(vk_enter)
        )
        {
            selecting_magic = true;
            selected_power = 0;

            // Use the normal SOUL for the abilities list.
            obj_soul.sprite_index = spr_soul;
            obj_soul.menu_animation = false;
            obj_soul.image_speed = 0;
            obj_soul.image_index = 0;

            scr_menu_soul_position(x + 327, y + 252);

            snd_play(snd_select);

            keyboard_clear(global.confirm);
            keyboard_clear(vk_enter);
        }
    }


    // ==================================================
    // SELECT MAGIC / ABILITIES
    // ==================================================

    else if (selecting_magic)
    {
        // Keep the normal SOUL sprite while selecting abilities.
        obj_soul.sprite_index = spr_soul;
        obj_soul.menu_animation = false;
        obj_soul.image_speed = 0;

        if (scr_input_check_pressed(global.up, global.gamepad_up))
        {
            if (selected_power > 0)
            {
                selected_power--;

                scr_menu_soul_position(
                    obj_soul.x,
                    obj_soul.y - 25
                );

                scr_sound_play(snd_menumove);
            }

            keyboard_clear(global.up);
        }

        if (scr_input_check_pressed(global.down, global.gamepad_down))
        {
            if (selected_power < array_spell - 1)
            {
                selected_power++;

                scr_menu_soul_position(
                    obj_soul.x,
                    obj_soul.y + 25
                );

                scr_sound_play(snd_menumove);
            }

            keyboard_clear(global.down);
        }
    }
}

// ==================================================
// 12. OPTIONS MENU
// ==================================================

if (options_menu_active) and settings_enabled
{
    // Create SOUL if it does not exist.
    scr_menu_soul_create(x + 153, y + 167, -999999999);

    // --------------------------------------------------
    // Main options navigation
    // --------------------------------------------------

    if (!selected_volume && !controls)
    {
        if (scr_input_check_pressed(global.up, global.gamepad_up))
        {
            if (option_selected > 0)
            {
                option_selected--;

                scr_menu_soul_position(obj_soul.x, obj_soul.y - 35);

            }
			/*else
			{
				option_selected = 6
				scr_menu_soul_position(x + 153, y + 167 + 6*35);
			}*/
            
			scr_sound_play(snd_menumove);
            keyboard_clear(global.up);
        }

        if (scr_input_check_pressed(global.down, global.gamepad_down))
        {
            if (option_selected < 6)
            {
                option_selected++;

                scr_menu_soul_position(obj_soul.x, obj_soul.y + 35);

            }
			/*else
			{
				option_selected = 0;
				scr_menu_soul_position(x + 153, y + 167);
			}*/
            
			
			scr_sound_play(snd_menumove);
            keyboard_clear(global.down);
        }
    }

    // --------------------------------------------------
    // Controls menu navigation
    // --------------------------------------------------

    if (controls && !selected_a_control)
    {
        if (scr_input_check_pressed(global.up, global.gamepad_up))
        {
            if (option_selected > 0)
            {
                option_selected--;

                scr_menu_soul_position(obj_soul.x, obj_soul.y - 28);

                scr_sound_play(snd_menumove);
            }

            keyboard_clear(global.up);
        }

        if (scr_input_check_pressed(global.down, global.gamepad_down))
        {
            if (option_selected < 8)
            {
                option_selected++;

                scr_menu_soul_position(obj_soul.x, obj_soul.y + 28);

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
                || scr_input_check_pressed(global.confirm, global.gamepad_confirm))
            {
                selected_volume = !selected_volume;

                keyboard_clear(global.confirm);
                keyboard_clear(vk_enter);

				snd_play(snd_select)
            }

            if (selected_volume)
            {
                if (scr_input_check(global.left, global.gamepad_left))
                {
                    if (global.volume > 0)
                        global.volume--;
						
						snd_play(snd_select)
                }

                if (scr_input_check(global.right, global.gamepad_right))
                {
                    if (global.volume < 100)
                        global.volume++;
						
						audio_play_sound(snd_noise,1,false)
                }
            }
        }


        // Controls.
        if (option_selected == 1)
        {
            if scr_input_check_pressed(global.confirm, global.gamepad_confirm)
            {
                keyboard_clear(global.confirm);
                keyboard_clear(vk_enter);

                controls = true;
                option_selected = 0;

                scr_menu_soul_position(x + 88, y + 155);
            }
        }


        // VFX.
        if (option_selected == 2)
        {
            if scr_input_check_pressed(global.confirm, global.gamepad_confirm)
            {
                global.simplify = !global.simplify;
				
				ini_open("configurations.ini")
				ini_write_real("PLAYER", "Simplify", global.simplify);
				ini_close();

                keyboard_clear(global.confirm);
                keyboard_clear(vk_enter);

                scr_sound_play(snd_select);
            }
        }


        // Fullscreen.
        if (option_selected == 3)
        {
            if (scr_input_check_pressed(global.confirm, global.gamepad_confirm))
            {
                global.fullscreen = !global.fullscreen;

                window_set_fullscreen(global.fullscreen);
				
				ini_open("configurations.ini")
				ini_write_real("SCREEN", "Fullscreen", global.fullscreen);
				ini_close();
    

                keyboard_clear(global.confirm);
                keyboard_clear(vk_enter);

                scr_sound_play(snd_select);
            }
        }


        // Run.
        if (option_selected == 4)
        {
            if (scr_input_check_pressed(global.confirm, global.gamepad_confirm))
            {
                global.autorun = !global.autorun;
				
				ini_open("configurations.ini")
				ini_write_real("PLAYER", "AutoRun", global.autorun);
				ini_close();

                keyboard_clear(global.confirm);
                keyboard_clear(vk_enter);

                scr_sound_play(snd_select);
            }
        }
		
		//Return to Title
		if (option_selected == 5)
		{
			if scr_input_check_pressed(global.confirm, global.gamepad_confirm)
            {
				settings_enabled = false;
				scr_menu_soul_destroy()
				
				if !instance_exists(oTransition_room)
				{
					var tr = instance_create_depth(x,y,-6000,oTransition_room)
					tr.does_fade = false;
					//tr.target_room = rm_legend; 
					tr.target_room = room;
					tr.target_x = 9999999;
					tr.can_move_after = false;
					tr.transition_number = 0.025;
					tr.ignore_menu = true;
					audio_stop_all();
					scr_sound_play(snd_select);

					
					tr.reset_game = true;  // will be reactivated when the engine is complete so every chapter can be separated
				}
				//game_restart();
				
			}
		}


        // Back
        if (option_selected == 6)
        {
            if scr_input_check_pressed(global.confirm, global.gamepad_confirm)
            {
                options_menu_active = false;
	            active = true;

	            option_selected = 0;
	            selected_button -= 4;

	            scr_menu_soul_destroy();

	            keyboard_clear(global.cancel);
	            keyboard_clear(vk_shift);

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
        if keyboard_check(global.confirm) or keyboard_check(vk_enter)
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

                reset_defaults_keys();
            }

            // Save configuration and return to options.
            if (option_selected == 8)
            {
                save_key_config();
				save_gamepad_config();

                selected_a_control = false;
                option_selected = 1;
                controls = false;
				
				scr_sound_play(snd_select)
				scr_sound_play(snd_smallswing)

                scr_menu_soul_position(x + 153, y + 167 + 35);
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
				scr_sound_play(snd_select);
				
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
		
		
		//Confirm controls for the gamepad
		if (gamepad_is_connected(global.gamepad_id) && gamepad_button_check_pressed(global.gamepad_id, global.gamepad_confirm))
		{
            if (!selected_a_gamepad_control)
            {
                selected_a_gamepad_control = true;
                selected_color = c_red;

                keyboard_clear(vk_enter);
                keyboard_clear(global.confirm);

                io_clear();
            }

            // Reset defaults.
            if (option_selected == 7)
            {
                scr_sound_play(snd_save);

                selected_a_gamepad_control = false;
                selected_color = c_yellow;

                reset_defaults_gamepad();
				reset_defaults_keys();
            }

            // Save configuration and return to options.
            if (option_selected == 8)
            {
                save_gamepad_config();

                selected_a_gamepad_control = false;
                option_selected = 1;
                controls = false;
				
				scr_sound_play(snd_select)
				scr_sound_play(snd_smallswing)

                scr_menu_soul_position(x + 153, y + 167 + 35);
            }
        }
		
		// --------------------------------------------------
		// REMAP SELECTED GAMEPAD BUTTON
		// --------------------------------------------------

		if (selected_a_gamepad_control)
		{
		    // Create the controller input detector.
		    if (!instance_exists(obj_remapcontroller))
		    {
		        instance_create_depth(x, y, depth, obj_remapcontroller);
		    }

		    // Check whether a controller button was detected.
		    if (instance_exists(obj_remapcontroller))
		    {
		        if (obj_remapcontroller.button != -1)
		        {
		            var _new_button = obj_remapcontroller.button;

		            switch (option_selected)
		            {
		                case 0:
		                    scr_conflicting_gamepad_buttons("down", _new_button);
		                break;

		                case 1:
		                    scr_conflicting_gamepad_buttons("right", _new_button);
		                break;

		                case 2:
		                    scr_conflicting_gamepad_buttons("up", _new_button);
		                break;

		                case 3:
		                    scr_conflicting_gamepad_buttons("left", _new_button);
		                break;

		                case 4:
		                    scr_conflicting_gamepad_buttons("confirm", _new_button);
		                break;

		                case 5:
		                    scr_conflicting_gamepad_buttons("cancel", _new_button);
		                break;

		                case 6:
		                    scr_conflicting_gamepad_buttons("menu", _new_button);
		                break;
		            }

		            instance_destroy(obj_remapcontroller);

		            selected_a_gamepad_control = false;
		            selected_color = c_aqua;

		            scr_sound_play(snd_select);
		        }
		    }
		}

	}


    // --------------------------------------------------
    // Update option display values
    // --------------------------------------------------

    if (!global.autorun)
        run = "OFF";
    else
        run = "ON";

    if (!global.fullscreen)
        fullscreen = "OFF";
    else
        fullscreen = "ON";
		
	if (!global.simplify)
        val = "OFF";
    else
        val = "ON";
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