//obj_kris_target draw event
draw_self();

var t_x = camera_get_view_x(view_camera[0]);
var t_y = camera_get_view_y(view_camera[0]);

if (show_bar)
{
  draw_sprite(spr_bar_target,0,t_x,t_y + down_value)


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

		var _face_x = _bar_x + _member.faceX;
		var _face_y = _bar_y + _member.faceY;

		var _face = _member.faceSprite;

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
	
	}
}

draw_set_color(c_white);
