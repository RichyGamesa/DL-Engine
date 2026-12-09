// Draw Event (obj_menu_dark)
//draw_self();

if (instance_exists(obj_menu_dark))
{
    var t_x = camera_get_view_x(view_camera[0]);
    var t_y = camera_get_view_y(view_camera[0]);
	var font = fnt_dt_mono_text_dark;


    var _y = t_y + 150; // Starting y position for the first item
    var _x = 0; // Starting x position for the first item
	
	draw_sprite(sMenu_dark,selected_button,t_x,t_y -6)
	if (key_menu or item_menu or toss) or (selecting_bars) or (selecting_weapon or selecting_armor)
	draw_sprite(sMenu_dark,8,t_x,t_y -6)


    draw_set_font(font);
    draw_set_color(c_white);

    if !selecting_item and (!key_menu and !item_menu and !toss) and !selecting_bars and (!selecting_armor) and !selecting_weapon
    draw_text(t_x + 520, t_y + 19, "D$ " + string(global.gold));
	
	/*
	show_debug_message("selecting item = " + string(selecting_item))
	show_debug_message("key_menu = " + string(key_menu))
	show_debug_message("item_menu = " + string(item_menu))
	show_debug_message("toss = " + string(toss))
	*/



// ==================================================
// PARTY HP PANELS
// ==================================================

var _party_count = array_length(global.party_order);

// Panel dimensions.
var _bar_width = 100;
var _bar_height = 10;
var _bar_y = t_y + 423;

// Positioning.
var _start_x = t_x + 120;
var _spacing = 150;

// Center a single member.
if (_party_count == 1)
{
    _start_x = t_x + 270;
}

// Space two members apart.
else if (_party_count == 2)
{
    _spacing = 270;
}

// Distribute three or more members.
else if (_party_count >= 3)
{
    _start_x = t_x + 70;
    _spacing = 200;
}


// ==================================================
// DRAW EACH PARTY MEMBER
// ==================================================

for (var i = 0; i < _party_count; i++)
{
    var _member_name = global.party_order[i];
    var _member = scr_get_member_data(_member_name);

    if (is_undefined(_member))
        continue;


    // --------------------------------------------------
    // HP VALUES
    // --------------------------------------------------

    var _hp = variable_global_get(_member.hpVar);
    var _max_hp = variable_global_get(_member.maxHpVar);

    var _hp_ratio = 0;

    if (_max_hp > 0)
    {
        _hp_ratio = clamp(_hp / _max_hp, 0, 1);
    }

    var _filled_width = _bar_width * _hp_ratio;


    // --------------------------------------------------
    // PANEL POSITION
    // --------------------------------------------------

    var _bar_x = _start_x + i * _spacing;


    // --------------------------------------------------
    // HP BAR
    // --------------------------------------------------

    draw_set_color(_member.hpBarColor);

    draw_rectangle(
        _bar_x,
        _bar_y,
        _bar_x + _filled_width,
        _bar_y + _bar_height,
        false
    );

    draw_set_color(c_red);

    draw_rectangle(
        _bar_x + _filled_width,
        _bar_y,
        _bar_x + _bar_width,
        _bar_y + _bar_height,
        false
    );


    // --------------------------------------------------
    // HP TEXT
    // --------------------------------------------------

    draw_set_color(c_white);
    draw_set_font(fnt_mainbig);

    draw_text(
        _bar_x,
        _bar_y - 20,
        "HP " + string(_hp) + "/" + string(_max_hp)
    );


    // --------------------------------------------------
    // FACE AND NAME
    // --------------------------------------------------

    var _selected = (
        selecting_member
        && !selecting_item
        && (
            selected_party_member == i
            || global.itemtarget == 2
        )
    );

    var _face = _member.faceSprite;

    if (_selected)
    {
        _face = spr_soulb_face;
    }

    draw_sprite(
        _face,
        0,
        _bar_x - 38,
        _bar_y - 10
    );

    draw_text(
        _bar_x - 30,
        _bar_y + 15,
        _member.name
    );


    // --------------------------------------------------
    // CHARACTER REACTIONS
    // --------------------------------------------------

    if (acomment)
    {
        var _reaction = "";
        var _show_reaction = false;

        // Equipment reaction.
        if (equip_menu_active && i == reaction_member_index)
        {
            _reaction = _member.reaction;
            _show_reaction = (_reaction != "");
        }

        // Item reaction.
        else if (item_menu_active)
        {
            if (old_reactions || old_selected_member == i)
            {
                _reaction = variable_instance_get(id, _member.reactionVar);
                _show_reaction = (_reaction != "");
            }
        }

        if (_show_reaction)
        {
            draw_set_font(fnt_dt_mono);
            draw_set_alpha(amessagetemp_alpha);

            draw_text_ext(
                _bar_x - 30,
                _bar_y + 35,
                _reaction,
                10,
                _member.reactionWidth
            );

            draw_set_alpha(1);
        }
    }
}


// Restore drawing settings.
draw_set_alpha(1);
draw_set_color(c_white);
draw_set_font(fnt_mainbig);


			

/// Draw healing numbers above the affected party members.
if (draw_hp)
{
    draw_set_font(fnt_mainbig);
    draw_set_color(c_lime);
    draw_set_alpha(hp_alpha);

    var _party_count = array_length(global.party_order);

    var _bar_y = t_y + 423;
    var _bar_width = 100;
    var _spacing = (_party_count == 2) ? 270 : 150;
    var _start_x = (_party_count <= 1) ? t_x + 270 : t_x + 120;

    for (var i = 0; i < _party_count; i++)
    {
        // Individual items only affect the selected member.
        if (global.itemtarget == 1 && i != old_selected_member)
            continue;

        var _bar_x = _start_x + i * _spacing;

        if (_party_count >= 3)
            _bar_x = t_x + 70 + i * 200;

        draw_text(
            _bar_x + 20,
            _bar_y - move_hp,
            "+" + string(previous_hp)
        );
    }

    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_font(font);
}



//item menu
if (item_menu_active) 
{
        draw_sprite_ext(spr_menu_item, image_index, t_x + 60, t_y + 77, 2, 2, 0, c_white, 1);
		
		
		var menu_words_y = 109
		
		draw_set_font(font);
		
		
		draw_set_colour(c_white)
		
		if item_menu
		draw_set_colour(#FFA040)
		
		if toss or key_menu
		draw_set_colour(#808080)
		
		draw_text(t_x + 180, t_y + menu_words_y, "USE");
		
		draw_set_colour(c_white)
		
		if toss
		draw_set_colour(#FFA040)
		
		if item_menu or key_menu
		draw_set_colour(#808080)
		
		draw_text(t_x + 300, t_y + menu_words_y, "TOSS");
		
		draw_set_colour(c_white)
		
		if key_menu
		draw_set_colour(#FFA040)
		
		if item_menu or toss
		draw_set_colour(#808080)
		
		draw_text(t_x + 420, t_y + menu_words_y, "KEY");
		
		draw_set_colour(c_white)

        
		// ==================================================
		// DRAW ITEM LIST
		// ==================================================

		var _menu_disabled = (
		    !item_menu
		    && !toss
		    && !key_menu
		);

		if (selected_other < 2)
		{
		    // Normal items.
		    for (var i = 0; i < array_length(global.items_dark); i++)
		    {
		        var _item_index = i % max_items_per_row;
		        var _row_index = floor(i / max_items_per_row);

		        var _item_x = t_x + 151 + _item_index * item_width;
		        var _item_y = t_y + 151 + _row_index * (item_height + item_spacing);

		        var _item_name = global.items_dark[i];

		        // Normal items are currently considered usable.
		        var _usable = true;
		        var _foreground = c_white;

		        if (!_usable)
		            _foreground = #C0C0C0;

		        scr_draw_darkworld_character_text(
		            _item_x - 5,
		            _item_y,
		            _item_name,
		            _foreground,
		            _foreground,
		            #332033,
		            #332033,
		            _menu_disabled
		        );
		    }
		}
		else
		{
		    // Key items.
		    for (var n = 0; n < array_length(global.items_key); n++)
		    {
		        var _item_index = n % max_items_per_row;
		        var _row_index = floor(n / max_items_per_row);

		        var _item_x = t_x + 151 + _item_index * item_width;
		        var _item_y = t_y + 151 + _row_index * (item_height + item_spacing);

		        var _item_name = global.items_key[n];

		        // Get item-specific information.
		        var _info = scr_key_info(_item_name);

		        var _foreground = _info.foreground;

		        // Unusable items always use the disabled foreground.
		        if (!_info.usable)
		            _foreground = #C0C0C0;

		        scr_draw_darkworld_character_text(
		            _item_x - 5,
		            _item_y,
		            _item_name,
		            _foreground,
		            _foreground,
		            #332033,
		            #332033,
		            _menu_disabled
		        );
		    }
		}


		// ==================================================
		// KEY ITEM DESCRIPTION
		// ==================================================

		if (key_menu)
		{
		    if (key_selected >= 0
		        && key_selected < array_length(global.items_key))
		    {
		        var _selected_key = global.items_key[key_selected];
		        var _info = scr_key_info(_selected_key);

		        draw_set_font(font);
		        draw_set_color(c_white);

		        scr_draw_instant_darkworld_text(
		            t_x + 20,
		            t_y + 10,
		            _info.description
		        );
		    }

		    // Draw all owned key-item characters.
		    for (var i = 0; i < array_length(global.items_key); i++)
		    {
		        var _info = scr_key_info(global.items_key[i]);

		        if (_info.character_sprite != noone)
		        {
		            draw_sprite_ext(
		                _info.character_sprite,
		                0,
		                t_x + _info.character_x,
		                t_y + _info.character_y,
		                _info.character_scale,
		                _info.character_scale,
		                _info.character_rotation,
		                _info.character_color,
		                _info.character_alpha
		            );
		        }
		    }
		}


	    if (item_menu || toss) 
		{
	        if (selecting_item || selecting_member) 
			{
	            // Check if the selected item is within bounds
	            if (item_selected >= 0 && item_selected < array_length(global.items_dark)) 
				{
	                // Display the description of the selected key item
	                scr_iteminfo(global.items_dark[item_selected]);

					draw_set_font(font);

					scr_draw_instant_darkworld_text(
					    t_x + 20,
					    t_y + 10,
					    global.item_desc
					);
	            }
	        }
	        show_debug_message("item target = " + string(global.itemtarget));
	    }
}

// ==================================================
// EQUIP MENU
// ==================================================

if (equip_menu_active)
{
    // Menu background.
    draw_sprite_ext(
        spr_menu_weapons,
        image_index,
        t_x + 50,
        t_y + 79,
        2,
        2,
        0,
        c_white,
        1
    );

    // Stat labels.
    scr_equip_draw_stat_labels(t_x, t_y, font);

    // Party members, equipment and stat previews.
    scr_equip_draw_members(t_x, t_y, font);
	
	// Equipment descriptions.
	scr_equip_draw_descriptions(t_x, t_y,font);	

    // Confirmation reactions.
    //scr_equip_draw_reactions(t_x, t_y);
}

// Equipment list.
scr_equip_draw_list();

scr_equip_draw_scroll_indicator();

// Info menu
if (power_menu_active) 
{
    draw_sprite_ext(spr_menu_power, 0, t_x + 86, t_y + 100, 2, 2, 0, c_white, 1);
    var member_name; // Define outside the loop
    var member_index; // Define outside the loop
    var kris_face_x = t_x + 270 - 110; // Corrected variable assignment
    var kris_face_y = t_y + 276 - 5 - 102;
    var simbol_atk = spr_symbol_mini_sword;
    var empty_text = "---------";
	// Get the current time in milliseconds
    var time = current_time;

    if (selecting_magic == true) // Write description of the spell regardless if there are party members or not
    {
        // Draw the spell description
        draw_set_font(font);
        if (spell_desc != "") 
        {
            draw_text_ext(t_x + 30, t_y + 20, spell_desc, 20, 450);
        }
    }

    draw_set_font(font);
    draw_text_transformed(kris_face_x - 35, kris_face_y + 58,  "Attack:  ", 1.05, 1.05, 0);
    draw_text_transformed(kris_face_x - 35, kris_face_y + 82,  "Defense: ", 1.05, 1.05, 0);
    draw_text_transformed(kris_face_x - 35, kris_face_y + 105, "Magic:   ", 1.05, 1.05, 0);
    draw_sprite_ext(spr_symbol_mini_shield, 0, kris_face_x - 55, kris_face_y + 82, 1.9, 1.9, 0, c_white, 1);
    draw_sprite_ext(spr_symbol_mini_mag, 0, kris_face_x - 55, kris_face_y + 105, 1.9, 1.9, 0, c_white, 1);

    var atk, df, mag; // Variables to hold stats

    if (scr_is_member_active("Kris")) 
    {
        if (global.num_active_members == 1) 
        {
            draw_set_font(font);
            draw_text(kris_face_x, kris_face_y - 45, "Kris");
            draw_text(kris_face_x + 130, kris_face_y - 35, "LV " + string(draw_lv) + " - " + string(draw_title));
            draw_text_ext(kris_face_x + 130, kris_face_y - 20, global.member_info, 18, 230);
            draw_sprite_ext(simbol_atk, 0, kris_face_x - 55, kris_face_y + 58, 1.9, 1.9, 0, c_white, 1);
            
            // Empty text lines for Kris with a 10% chance for "DOG"
            draw_set_color(c_gray);
            var line_1_info = draw_text_transformed(kris_face_x - 35, kris_face_y + 129, empty_text, 1.15, 1.15, 0);
			if dog < 9
			{
            var line_2_info = draw_text_transformed(kris_face_x - 35, kris_face_y + 153, empty_text, 1.15, 1.15, 0);
			}
			if dog >= 9
			{
			draw_set_color(c_white)
		    
			draw_sprite_ext(spr_symbol_mini_dog, 0, kris_face_x - 55, kris_face_y + 153, 1.9, 1.9, 0, c_white, 1);
            var line_2_info = draw_text_transformed(kris_face_x - 35, kris_face_y + 153, "Dog", 1.15, 1.15, 0);
			// Calculate whether 1.5 seconds (1500 ms) have passed
            if ((time div 1500) mod 2 == 0) {
            // Draw the first frame (index 0)
           draw_sprite_ext(spr_dog_sleep,0,kris_face_x + 85, kris_face_y + 153, 1.5, 1.5, 0,c_white,1);
           } else {
           // Draw the second frame (index 1)
            draw_sprite_ext(spr_dog_sleep,1,kris_face_x + 85, kris_face_y + 153, 1.5, 1.5, 0,c_white,1);
           }
			draw_set_color(c_gray);
			}
		    
            draw_set_color(c_white);
			draw_sprite_ext(spr_symbol_mini_guts, 0, kris_face_x - 55, kris_face_y + 174, 1.9, 1.9, 0, c_white, 1);
		    var line_3_info = draw_text_transformed(kris_face_x - 35, kris_face_y + 174, "Guts:    ", 1.15, 1.15, 0);
            draw_sprite_ext(spr_symbol_mini_guts, 0, kris_face_x + 85, kris_face_y + 174, 1.9, 1.9, 0, c_white, 1);
			draw_sprite_ext(spr_symbol_mini_guts, 0, kris_face_x + 105, kris_face_y + 174, 1.9, 1.9, 0, c_white, 1);

            // Fetch Kris's stats
            atk = global.real_atk_K;
            df = global.real_df_K;
            mag = global.real_mag_K;

            draw_text_transformed(kris_face_x + 85, kris_face_y + 58, string(atk), 1.05, 1.05, 0);
            draw_text_transformed(kris_face_x + 85, kris_face_y + 82, string(df), 1.05, 1.05, 0);
            draw_text_transformed(kris_face_x + 85, kris_face_y + 105, string(mag), 1.05, 1.05, 0);

            // Get the selected party member's name
            var members_name = global.party_order[selected_info];

            // Ensure member_name is correctly used here
            var member_spells = global.spells_map[? members_name];

            // Draw the spells and descriptions
            for (var k = 0; k < array_length(member_spells); k++) 
            {
                var spell = member_spells[k]; // Define the spell variable here
                var spell_text = string(spell.tpCost) + "% " + string(spell.name);
                draw_set_color(c_gray);
                draw_text_transformed(t_x + 335, t_y + 245 + (k * 25), spell_text, 1.1, 1.1, 0);
                draw_set_color(c_white);
                if (k == selected_power) 
                {
                    spell_desc = spell.description;
                }
            }
        } 
        else 
        {
            kris_face_x = t_x + 270 - 160;
        }
        draw_sprite_ext(spr_kris_head, 0, kris_face_x, kris_face_y, 2, 2, 0, c_white, 1);
    }

    // Draw other members based on global.party_order
    for (var i = 0; i < array_length(global.party_order); i++) 
    {
        var member_order = global.party_order[i]; // Correct assignment of member name
        member_index = -1;

        // Find the index of the member in global.memberData
        for (var j = 1; j < array_length(global.memberData); j++) 
        {
            if (global.memberData[j].name == member_order) 
            {
                member_index = j;
                break;
            }
        }

        if (member_index != -1 && global.member[member_index]) 
        {
            var member = global.memberData[member_index];
            var power_face_sprite = member.face;
            var power_face_x = 0;
            var power_face_y = t_y + 276 - 5 - 102;

            if (global.num_active_members == 2) 
            {
                power_face_x = t_x + 315 - 150;
            } 
            else 
            {
                power_face_x = t_x + 100 + i * 50;
            }

            // Fetch the stats for the member
            if (member.name == "Kris") 
			{
                atk = global.real_atk_K;
                df = global.real_df_K;
                mag = global.real_mag_K;
            } 
			else if (member.name == "Susie") 
			{
                simbol_atk = spr_simbol_axe;
                atk = global.real_atk_S;
                df = global.real_df_S;
                mag = global.real_mag_S;
            } 
			else if (member.name == "Ralsei") 
			{
                simbol_atk = spr_simbol_scarf;
                atk = global.real_atk_R;
                df = global.real_df_R;
                mag = global.real_mag_R;
            } 
			else if (member.name == "Toriel")
			{
                simbol_atk = spr_simbol_book;
                atk = global.real_atk_T;
                df = global.real_df_T;
                mag = global.real_mag_T;
             }

            // Check if this is the selected member
            if (i == selected_info) 
            {
                draw_text_transformed(kris_face_x + 135, kris_face_y + 58,  string(atk), 1.05, 1.05, 0);
                draw_text_transformed(kris_face_x + 135, kris_face_y + 82,  string(df), 1.05, 1.05, 0);
                draw_text_transformed(kris_face_x + 135, kris_face_y + 105, string(mag), 1.05, 1.05, 0);
                draw_sprite_ext(simbol_atk, 0, kris_face_x - 5, kris_face_y + 58, 1.6, 1.6, 0, c_white, 1);

             // Draw different texts and sprites for each party member
            if (member.name == "Susie")
			{
				draw_sprite_ext(spr_symbol_mini_evil, 0, kris_face_x - 5, kris_face_y + 129, 1.9, 1.9, 0, c_white, 1);
                var susie_line_1 = draw_text_transformed(kris_face_x + 15, kris_face_y + 129, "Rudeness:", 1.15, 1.15, 0);
				draw_text_transformed(kris_face_x + 135, kris_face_y + 129, "89", 1.05, 1.05, 0);
				draw_sprite_ext(spr_symbol_mini_evil, 0, kris_face_x - 5, kris_face_y + 153, 1.9, 1.9, 0, c_white, 1);
                var susie_line_2 = draw_text_transformed(kris_face_x + 15, kris_face_y + 153, "Purple:  ", 1.15, 1.15, 0);
				draw_text_transformed(kris_face_x + 135, kris_face_y + 153, "Yes", 1.05, 1.05, 0);
				draw_sprite_ext(spr_symbol_mini_guts, 0, kris_face_x - 5, kris_face_y + 174, 1.9, 1.9, 0, c_white, 1);
                var susie_line_3 = draw_text_transformed(kris_face_x + 15, kris_face_y + 174, "Guts:    ", 1.15, 1.15, 0);
                draw_sprite_ext(spr_symbol_mini_guts, 0, kris_face_x + 135, kris_face_y + 174, 1.9, 1.9, 0, c_white, 1);
				draw_sprite_ext(spr_symbol_mini_guts, 0, kris_face_x + 155, kris_face_y + 174, 1.9, 1.9, 0, c_white, 1);
			} 
			else if (member.name == "Ralsei") 
			{
                draw_sprite_ext(spr_symbol_mini_sweet, 0, kris_face_x - 5, kris_face_y + 129, 1.9, 1.9, 0, c_white, 1);
                var ralsei_line_1 = draw_text_transformed(kris_face_x + 15, kris_face_y + 129, "Sweetness:  ", 1.05, 1.05, 0);
				draw_text_transformed(kris_face_x + 135, kris_face_y + 129, "97", 1.05, 1.05, 0);
				draw_sprite_ext(spr_symbol_mini_fluffy, 0, kris_face_x - 5, kris_face_y + 153, 1.9, 1.9, 0, c_white, 1);
                var ralsei_line_2 = draw_text_transformed(kris_face_x + 15, kris_face_y + 153, "Fluffiness: ", 0.9, 0.9, 0);
				draw_sprite_ext(spr_symbol_mini_fluffy, 0, kris_face_x + 135, kris_face_y + 153, 1.9, 1.9, 0, c_white, 1);
				draw_sprite_ext(spr_symbol_mini_fluffy, 0, kris_face_x + 155, kris_face_y + 153, 1.9, 1.9, 0, c_white, 1);
                draw_sprite_ext(spr_symbol_mini_guts, 0, kris_face_x - 5, kris_face_y + 174, 1.9, 1.9, 0, c_white, 1);
		        var ralsei_line_3 = draw_text_transformed(kris_face_x + 15, kris_face_y + 174, "Guts:    ", 1.15, 1.15, 0);

            } 
			else if (member.name == "Toriel") 
			{

                var toriel_line_1 = draw_text_transformed(kris_face_x + 15, kris_face_y + 129, "Fireness:        ", 1.15, 1.15, 0);
                var toriel_line_2 = draw_text_transformed(kris_face_x + 15, kris_face_y + 153, "Protectiveness:  ", 1.15, 1.15, 0);
                var toriel_line_3 = draw_text_transformed(kris_face_x + 15, kris_face_y + 174, "Guts:            ", 1.15, 1.15, 0);

            }

            //Draw party member names and description
            draw_text(kris_face_x + 35, power_face_y - 45, member.name);
            draw_text(kris_face_x + 180, kris_face_y - 35, "LV " + string(draw_lv) + " - " + string(draw_title));
            draw_text_ext(kris_face_x + 180, kris_face_y - 20, global.member_info, 18, 230);


                // Draw the spells and descriptions
                var members_name = global.party_order[selected_info];
                var member_spells = global.spells_map[? members_name];
                for (var k = 0; k < array_length(member_spells); k++) 
                {
                    var spell = member_spells[k]; // Define the spell variable here
                    var spell_text = string(spell.tpCost) + "% " + string(spell.name);
                    draw_set_color(c_gray);
                    draw_text_ext_transformed(t_x + 335, t_y + 245 + (k * 25), spell_text,17,250, 1.05, 1.05, 0);
                    draw_set_color(c_white);
                    if (k == selected_power) 
                    {
                        spell_desc = spell.description;
                    }
                }
            }

            //Draw the face
			draw_sprite_ext(power_face_sprite, 0, power_face_x, power_face_y - 8, 2, 2, 0, c_white, 1);
           


        }
    }

    // Draw Kris stats and spells if Kris is selected
    if (selected_info == 0 && global.num_active_members > 1) 
    {
        draw_set_font(font);
		draw_text(kris_face_x + 35, power_face_y - 45, "Kris");  //draw the name
		draw_text(kris_face_x + 180, kris_face_y - 35, "LV " + string(draw_lv) + " - " + string(draw_title));
        draw_text_ext(kris_face_x + 180, kris_face_y - 20, global.member_info, 18, 230);
			
        draw_sprite_ext(spr_symbol_mini_sword, 0, kris_face_x - 5, kris_face_y + 58, 1.9, 1.9, 0, c_white, 1);

            // Fetch Kris's stats
            atk = global.real_atk_K;
            df = global.real_df_K;
            mag = global.real_mag_K;

        draw_text_transformed(kris_face_x + 135, kris_face_y + 58, string(atk), 1.05, 1.05, 0);
        draw_text_transformed(kris_face_x + 135, kris_face_y + 82, string(df), 1.05, 1.05, 0);
        draw_text_transformed(kris_face_x + 135, kris_face_y + 105, string(mag), 1.05, 1.05, 0);
        
		    // Empty text lines for Kris with a 10% chance for "DOG"
            draw_set_color(c_gray);
            var line_1_info = draw_text_transformed(kris_face_x + 15, kris_face_y + 129, empty_text, 1.15, 1.15, 0);
			if dog < 9
			{
            var line_2_info = draw_text_transformed(kris_face_x + 15, kris_face_y + 153, empty_text, 1.15, 1.15, 0);
			}
			if dog >= 9
			{
			draw_set_color(c_white)
			draw_sprite_ext(spr_symbol_mini_dog,0,kris_face_x - 5, kris_face_y + 153,1.9,1.9,0,c_white,1)
            var line_2_info = draw_text_transformed(kris_face_x + 15, kris_face_y + 153, "Dog", 1.15, 1.15, 0);
			// Calculate whether 1.5 seconds (1500 ms) have passed
            if ((time div 1500) mod 2 == 0) {
            // Draw the first frame (index 0)
           draw_sprite_ext(spr_dog_sleep,0,kris_face_x + 135, kris_face_y + 153, 1.5, 1.5, 0,c_white,1);
           } else {
           // Draw the second frame (index 1)
            draw_sprite_ext(spr_dog_sleep,1,kris_face_x + 135, kris_face_y + 153, 1.5, 1.5, 0,c_white,1);
           }
			draw_set_color(c_gray);
			}
			draw_set_color(c_white);
			draw_sprite_ext(spr_symbol_mini_guts, 0, kris_face_x - 5, kris_face_y + 174, 1.9, 1.9, 0, c_white, 1);
		    var line_3_info = draw_text_transformed(kris_face_x + 15, kris_face_y + 174, "Guts:    ", 1.15, 1.15, 0);
            draw_sprite_ext(spr_symbol_mini_guts, 0, kris_face_x + 135, kris_face_y + 174, 1.9, 1.9, 0, c_white, 1);
			draw_sprite_ext(spr_symbol_mini_guts, 0, kris_face_x + 155, kris_face_y + 174, 1.9, 1.9, 0, c_white, 1);
            
		
        // Draw the spells and descriptions
        var member_spells = global.spells_map[? "Kris"];
        for (var k = 0; k < array_length(member_spells); k++) 
        {
            var spell = member_spells[k]; // Define the spell variable here
            var spell_text = string(spell.tpCost) + "% " + string(spell.name);
            draw_set_color(c_gray);
            draw_text_transformed(t_x + 335, t_y + 245 + (k * 25), spell_text, 1.1, 1.1, 0);
            draw_set_color(c_white);
            if (k == selected_power) 
            {
                spell_desc = spell.description;
            }
        }
    }
}


//Option menu
if options_menu_active == true
{
  draw_sprite_ext(spr_menu_settings, 0, t_x + 86, t_y + 100, 2, 2, 0, c_white, 1);
  
  draw_set_font(fnt_dt_mono)
  if !controls
  {
  draw_text_transformed(t_x + 265,t_y + 108,"Config     ",2,2,0)
  if selected_volume
  {draw_set_color(c_yellow)}
  else
  {draw_set_color(c_white)}
  draw_text_transformed(t_x + 170,t_y + 150,"Master Volume     " + string(global.volume)+"%",2,2,0)
  draw_set_color(c_white)
  draw_text_transformed(t_x + 170,t_y + 180,"Controls",2,2,0)
  draw_text_transformed(t_x + 170,t_y + 210,"Simplify VFX      " + string(val),2,2,0)
  draw_text_transformed(t_x + 170,t_y + 240,"Fullscreen        " + string(fullscreen),2,2,0)
  draw_text_transformed(t_x + 170,t_y + 270,"AutoRun           " + string(run),2,2,0)
  draw_text_transformed(t_x + 170,t_y + 300,"Return to Title",2,2,0)
  draw_text_transformed(t_x + 170,t_y + 330,"Back",2,2,0)
  }
  else
  {
  draw_text_transformed(t_x + 120,t_y + 108,"Function      " + "Key    " + "Gamepad",1.9,1.9,0)
  if option_selected == 0
  {
	draw_set_color(selected_color)  
  }
  else
  {
	draw_set_color(c_white)  
  }
  draw_text_transformed(t_x + 120,t_y + 150,"DOWN           " + key_to_string(global.down),1.8,1.8,0)
  draw_sprite_ext(controller_down,0,t_x + 480, t_y + 150,1.2,1.2,0,c_white,1)
  draw_set_color(c_white) 
  
  if option_selected == 1
  {
	draw_set_color(selected_color)  
  }
  else
  {
	draw_set_color(c_white)  
  }
  draw_text_transformed(t_x + 120,t_y + 175,"RIGHT          " + key_to_string(global.right),1.8,1.8,0) 
  draw_sprite_ext(controller_right,0,t_x + 480, t_y + 175,1.2,1.2,0,c_white,1)
  draw_set_color(c_white)
  
  if option_selected == 2
  {
	draw_set_color(selected_color)  
  }
  else
  {
	draw_set_color(c_white)  
  }
  draw_text_transformed(t_x + 120,t_y + 200,"UP             " + key_to_string(global.up),1.8,1.8,0)
  draw_sprite_ext(controller_up,0,t_x + 480, t_y + 200,1.2,1.2,0,c_white,1)
  draw_set_color(c_white) 
  
  if option_selected == 3
  {
	draw_set_color(selected_color)  
  }
  else
  {
	draw_set_color(c_white)  
  }
  draw_text_transformed(t_x + 120,t_y + 225,"LEFT           " + key_to_string(global.left),1.8,1.8,0) 
  draw_sprite_ext(controller_left,0,t_x + 480, t_y + 225,1.2,1.2,0,c_white,1)
  draw_set_color(c_white)
  
    if option_selected == 4
  {
	draw_set_color(selected_color)  
  }
  else
  {
	draw_set_color(c_white)  
  }
  draw_text_transformed(t_x + 120,t_y + 250,"CONFIRM        " + key_to_string(global.confirm),1.8,1.8,0)
  draw_sprite_ext(button_xbox_a,0,t_x + 485, t_y + 255,1.4,1.4,0,c_white,1)
  draw_set_color(c_white) 
  
  if option_selected == 5
  {
	draw_set_color(selected_color)  
  }
  else
  {
	draw_set_color(c_white)  
  }
  draw_text_transformed(t_x + 120,t_y + 275,"CANCEL         " + key_to_string(global.cancel),1.8,1.8,0) 
  draw_sprite_ext(button_xbox_b,0,t_x + 485, t_y + 280,1.4,1.4,0,c_white,1)
  draw_set_color(c_white)
  
    if option_selected == 6
  {
	draw_set_color(selected_color)  
  }
  else
  {
	draw_set_color(c_white)  
  }
  draw_text_transformed(t_x + 120,t_y + 300,"MENU           " + key_to_string(global.menu),1.8,1.8,0)
  draw_sprite_ext(button_xbox_y,0,t_x + 485, t_y + 305,1.4,1.4,0,c_white,1)
  draw_set_color(c_white) 
  
  if option_selected == 7
  {
	draw_set_color(selected_color)  
  }
  else
  {
	draw_set_color(c_white)  
  }
  draw_text_transformed(t_x + 120,t_y + 325,"Reset to Default",1.8,1.8,0) 
  draw_set_color(c_white)
  
  if option_selected == 8
  {
	draw_set_color(selected_color)  
  }
  else
  {
	draw_set_color(c_white)  
  }
  draw_text_transformed(t_x + 120,t_y + 350,"Finish",1.8,1.8,0) 
  
  }
	
}





}
