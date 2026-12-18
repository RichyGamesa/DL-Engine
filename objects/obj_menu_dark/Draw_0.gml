// Draw Event (obj_menu_dark)
//draw_self();

if (instance_exists(obj_menu_dark))
{
    var t_x = camera_get_view_x(view_camera[0]);
    var t_y = camera_get_view_y(view_camera[0]);
	var font = fnt_dt_mono_text_dark;


    var _y = t_y + 150; // Starting y position for the first item
    var _x = 0; // Starting x position for the first item
	
	draw_sprite(sMenu_dark,selected_button,t_x,t_y -6 - down_value)
	if (key_menu or item_menu or toss) or ((selecting_bars) or (selecting_weapon or selecting_armor) and !selecting_person) or selecting_magic
	draw_sprite(sMenu_dark,8,t_x,t_y -6 - down_value)


    draw_set_font(font);
    draw_set_color(c_white);

    if !selecting_item and (!key_menu and !item_menu and !toss) and (!selecting_bars and ((!selecting_armor) and !selecting_weapon) or selecting_person) and !selecting_magic
    draw_text(t_x + 520, t_y + 19 - down_value, "D$ " + string(global.gold));
	
	draw_sprite(spr_bar_target,selected_button,t_x,t_y + down_value)


// ==================================================
// PARTY HP PANELS
// ==================================================

var _party_count = array_length(global.party_order);

// Panel dimensions.
var _bar_width = 70;
var _bar_height = 9;
var _bar_y = t_y + 440;

_bar_y += down_value; //transition to go up


// Positioning.
var _start_x = t_x + 100;
var _spacing = 150;

// Center a single member.
if (_party_count == 1)
{
    _start_x = t_x + 205;
}

// Space two members apart.
else if (_party_count == 2)
{
    _spacing = 213;
}

// Distribute three or more members.
else if (_party_count >= 3)
{
    _start_x = t_x - 9;
    _spacing = 213;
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

    var _bar_x = (_start_x + i * _spacing) + 60;
	
	
    // --------------------------------------------------
    // HP BAR
    // --------------------------------------------------

    draw_set_color(c_red);

    draw_rectangle(
        _bar_x + _filled_width + 77,
        _bar_y + 1,
        _bar_x + _bar_width + 82,
        _bar_y + _bar_height,
        false
    );
    
    draw_set_color(_member.hpBarColor);

    draw_rectangle(
        _bar_x + 77,
        _bar_y + 1,
        _bar_x + _filled_width + 82,
        _bar_y + _bar_height,
        false
    );

    
    // --------------------------------------------------
    // HP TEXT
    // --------------------------------------------------

    // HP numbers turn yellow at 25% health or lower.
	var _hp_text_color = c_white;

	if (_hp_ratio <= 0.25)
	{
	    _hp_text_color = c_yellow;
	}
	
	draw_set_color(c_white);
    draw_set_font(fnt_mainbig);

    draw_sprite(spr_hp_label, 0, _bar_x + 80 - sprite_get_width(spr_hp_label), _bar_y + _bar_height - 4);

	scr_draw_hp_number(_bar_x + 88, _bar_y - 8, _hp,1,0,_hp_text_color);

	draw_sprite(spr_hp_slash, 0, _bar_x + 116, _bar_y - 7);

	scr_draw_hp_number(_bar_x + 133, _bar_y - 8, _max_hp,1,0,_hp_text_color);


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

		var _face_x = _bar_x + _member.faceX;
		var _face_y = _bar_y + _member.faceY;

		var _face = _member.faceSprite;

		if (_selected)
		{
		    _face = spr_soulb_face;
			_face_x += 5
			_face_y += 1
		}

		draw_sprite(
		    _face,
		    0,
		    _face_x,
		    _face_y
		);

		// Draw character name.
		if (_member.nameSprite != noone)
		{
		    draw_sprite(
		        _member.nameSprite,
		        0,
		        _bar_x,
		        _bar_y
		    );
		}

		// --------------------------------------------------
		// SELECTED CHARACTER INDICATOR
		// --------------------------------------------------

		var _member_selected = false;

		// Item menu.
		if (item_menu_active && selecting_member)
		{
		    _member_selected = (selected_party_member == i);
		}

		// Equip menu.
		if (equip_menu_active)
		{
		    _member_selected = (selected_member_equip == i);
		}

		// Power menu.
		if (power_menu_active)
		{
		    _member_selected = (selected_info == i);
		}

		var _indicator_width = 199;
		var _indicator_height = 1;

		// Position above the character's face.
		var _indicator_x = _bar_x - 38;
		var _indicator_y = _bar_y - 22.8;

		// Selected characters use their own color.
		// Unselected characters use the dark background color.
		if (_member_selected)
		{
		    draw_set_color(_member.hpBarColor);
		}
		else
		{
		    draw_set_color(#332033);
		}

		draw_rectangle(
		    _indicator_x - 13,
		    _indicator_y,
		    _indicator_x + _indicator_width,
		    _indicator_y + _indicator_height,
		    false
		);

		draw_set_color(c_white);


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
                _bar_y + 12,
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
    //draw_set_color(c_lime);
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
			
		scr_draw_hp_number_fontbig(_bar_x + 20, _bar_y - move_hp, previous_hp,1,0,c_lime,hp_alpha);


        /*draw_text(
            _bar_x + 20,
            _bar_y - move_hp,
            "+" + string(previous_hp)
        );*/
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
        spr_menu_equip,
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

// ==================================================
// POWER MENU
// ==================================================

if (power_menu_active)
{
	 // Menu background.
    draw_sprite_ext(
        spr_menu_power,
        image_index,
        t_x + 50,
        t_y + 79,
        2,
        2,
        0,
        c_white,
        1
    );


    // Party members and their information.
    scr_power_draw_members(t_x, t_y, font);

    // Spell list.
    scr_power_draw_spells(t_x, t_y, font);
	
	//
	scr_power_draw_stat_labels(t_x, t_y, font);

    //
    scr_power_draw_members(t_x, t_y, font);

    //
    scr_power_draw_stats(
        t_x,
        t_y,
        font,
        global.party_order[selected_info]
    );

    // Selected spell description.
    scr_power_draw_descriptions(t_x, t_y, font);
	
	scr_power_draw_characteristics(t_x, t_y, font,global.party_order[selected_info])
}


//Option menu
if options_menu_active
{
  draw_sprite_ext(spr_menu_config, image_index, t_x + 50, t_y + 77, 2,2, 0, c_white, 1);
  
  if settings_enabled // just to recreate how the text disappears when you press the go to tile button
  {
  
	  draw_set_font(fnt_dt_mono)
	  if !controls
	  {
	  draw_text_transformed(t_x + 270,t_y + 99.5,"CONFIG",2,2,0)
	  if selected_volume
	  {draw_set_color(c_yellow)}
	  else
	  {draw_set_color(c_white)}
  
	  var _x_value = 430;
  
	  draw_text_transformed(t_x + 170,t_y + 149,"Master Volume",2,2,0)
	  draw_text_transformed(t_x + _x_value,t_y + 149,string(global.volume)+"%",2,2,0)
	  draw_set_color(c_white)
	  draw_text_transformed(t_x + 170,t_y + 184.5,"Controls",2,2,0)
  
	  draw_text_transformed(t_x + 170,t_y + 219.55,"Simplify VFX",2,2,0)
	  draw_text_transformed(t_x + _x_value,t_y + 219.55,string(val),2,2,0)
  
	  draw_text_transformed(t_x + 170,t_y + 255,"Fullscreen",2,2,0)
	  draw_text_transformed(t_x + _x_value,t_y + 255,string(fullscreen),2,2,0)

  
	  draw_text_transformed(t_x + 170,t_y + 290,"Auto-Run",2,2,0)
	  draw_text_transformed(t_x + _x_value,t_y + 290,string(run),2,2,0)
  
  
	  draw_text_transformed(t_x + 170,t_y + 325,"Return to Title",2,2,0)
	  draw_text_transformed(t_x + 170,t_y + 360,"Back",2,2,0)
	  }
	  else
	  {
		  draw_text_transformed(t_x + 105,t_y + 99,"Function",2,2,0)
		  draw_text_transformed(t_x + 325,t_y + 99,"Key",2,2,0)
		  if option_selected == 0
		  {
			draw_set_color(selected_color)  
		  }
		  else
		  {
			draw_set_color(c_white)  
		  }
		  draw_text_transformed(t_x + 105,t_y + 140,"DOWN",2,2,0)
		  draw_text_transformed(t_x + 325,t_y + 140,key_to_string(global.down),2,2,0)
		  draw_set_color(c_white) 
  
		  if option_selected == 1
		  {
			draw_set_color(selected_color)  
		  }
		  else
		  {
			draw_set_color(c_white)  
		  }
		  draw_text_transformed(t_x + 105,t_y + 168,"RIGHT",2,2,0) 
		  draw_text_transformed(t_x + 325,t_y + 168,key_to_string(global.right),2,2,0)
		  draw_set_color(c_white)
  
		  if option_selected == 2
		  {
			draw_set_color(selected_color)  
		  }
		  else
		  {
			draw_set_color(c_white)  
		  }
		  draw_text_transformed(t_x + 105,t_y + 196,"UP",2,2,0)
		  draw_text_transformed(t_x + 325,t_y + 196,key_to_string(global.up),2,2,0)
		  draw_set_color(c_white) 
  
		  if option_selected == 3
		  {
			draw_set_color(selected_color)  
		  }
		  else
		  {
			draw_set_color(c_white)  
		  }
		  draw_text_transformed(t_x + 105,t_y + 223.8,"LEFT",2,2,0) 
		  draw_text_transformed(t_x + 325,t_y + 223.8,key_to_string(global.left),2,2,0)
		  draw_set_color(c_white)
  
		    if option_selected == 4
		  {
			draw_set_color(selected_color)  
		  }
		  else
		  {
			draw_set_color(c_white)  
		  }
		  draw_text_transformed(t_x + 105,t_y + 252,"CONFIRM",2,2,0)
		  draw_text_transformed(t_x + 325,t_y + 252,key_to_string(global.confirm),2,2,0)
		  draw_set_color(c_white) 
  
		  if option_selected == 5
		  {
			draw_set_color(selected_color)  
		  }
		  else
		  {
			draw_set_color(c_white)  
		  }
		  draw_text_transformed(t_x + 105,t_y + 280,"CANCEL" ,2,2,0) 
		  draw_text_transformed(t_x + 325,t_y + 280,key_to_string(global.cancel),2,2,0)
		  draw_set_color(c_white)
  
		  if option_selected == 6
		  {
			draw_set_color(selected_color)  
		  }
		  else
		  {
			draw_set_color(c_white)  
		  }
		  draw_text_transformed(t_x + 105,t_y + 308,"MENU",2,2,0)
		  draw_text_transformed(t_x + 325,t_y + 308,key_to_string(global.menu),2,2,0)
		  draw_set_color(c_white) 
  
		  if option_selected == 7
		  {
			draw_set_color(selected_color)  
		  }
		  else
		  {
			draw_set_color(c_white)  
		  }
		  draw_text_transformed(t_x + 105,t_y + 336,"Reset to default",2,2,0) 
		  draw_set_color(c_white)
  
		  if option_selected == 8
		  {
			draw_set_color(selected_color)  
		  }
		  else
		  {
			draw_set_color(c_white)  
		  }
		  draw_text_transformed(t_x + 105,t_y + 364,"Finish",2,2,0) 
		  draw_set_color(c_white) 
		  
		  // ==================================================
		  // GAMEPAD BUTTON ICONS
		  // ==================================================

		  if (global.gamepad_active)
		  {
			  
			  var _x_gamepad = 487;
			  
		    // GAMEPAD label
		    draw_text_transformed(
		        t_x + 435,
		        t_y + 100,
		        "Gamepad",
		        2,
		        2,
		        0
		    );
			
			// Down
		    draw_sprite_ext(
		        scr_getbuttonsprite(global.gamepad_down),
		        0,
		        t_x + _x_gamepad,
		        t_y + 158,
		        2, 2, 0,
		        c_white, 1
		    );
			
			// Right
		    draw_sprite_ext(
		        scr_getbuttonsprite(global.gamepad_right),
		        0,
		        t_x + _x_gamepad,
		        t_y + 186,
		        2, 2, 0,
		        c_white, 1
		    );

		    // Up
		    draw_sprite_ext(
		        scr_getbuttonsprite(global.gamepad_up),
		        0,
		        t_x + _x_gamepad,
		        t_y + 214,
		        2, 2, 0,
		        c_white, 1
		    );

		    // Left
		    draw_sprite_ext(
		        scr_getbuttonsprite(global.gamepad_left),
		        0,
		        t_x + _x_gamepad,
		        t_y + 242,
		        2, 2, 0,
		        c_white, 1
		    );
			
			// Confirm
		    draw_sprite_ext(
		        scr_getbuttonsprite(global.gamepad_confirm),
		        0,
		        t_x + _x_gamepad,
		        t_y + 270,
		        2, 2, 0,
		        c_white, 1
		    );

		    // Cancel
		    draw_sprite_ext(
		        scr_getbuttonsprite(global.gamepad_cancel),
		        0,
		        t_x + _x_gamepad,
		        t_y + 298,
		        2, 2, 0,
		        c_white, 1
		    );

		    // Menu
		    draw_sprite_ext(
		        scr_getbuttonsprite(global.gamepad_menu),
		        0,
		        t_x + _x_gamepad,
		        t_y + 326,
		        2, 2, 0,
		        c_white, 1
		    );

		    
		  }
  
	   }
  
  }
	
}





}
