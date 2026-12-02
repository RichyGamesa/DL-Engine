
// ==================================================
// obj_savepointmenu - DRAW EVENT
// ==================================================

if !(global.darkworld)
{

	// ==================================================
	// 1. POSITION SETTINGS
	// ==================================================

	var _camera_x = obj_Overworld_Camera.x;
	var _camera_y = obj_Overworld_Camera.y;

	// Menu position.
	var _menu_x = _camera_x + 60;
	var _menu_y = _camera_y + 50;

	// Menu dimensions.
	var _menu_width = 200;
	var _menu_height = 80;

	// Inner border.
	var _border_padding = 3;

	// Text positions.
	var _name_x = _camera_x + 70;
	var _level_x = _camera_x + 165;
	var _time_x = _camera_x + 200;

	var _info_y = _camera_y + 59;
	var _location_y = _camera_y + 83;

	// Bottom menu options.
	var _save_x = _camera_x + 90;
	var _return_x = _camera_x + 180;
	var _options_y = _camera_y + 110;


	// ==================================================
	// 2. LIGHTWORLD SAVE MENU
	// ==================================================

	if (!global.darkworld)
	{
	    // --------------------------------------------------
	    // Menu background.
	    // --------------------------------------------------

	    draw_set_color(border_color);
	    draw_rectangle(
	        _menu_x,
	        _menu_y,
	        _menu_x + _menu_width,
	        _menu_y + _menu_height,
	        false
	    );

	    draw_set_color(c_black);
	    draw_rectangle(
	        _menu_x + _border_padding,
	        _menu_y + _border_padding,
	        _menu_x + _menu_width - _border_padding,
	        _menu_y + _menu_height - _border_padding,
	        false
	    );


	    // --------------------------------------------------
	    // Save file information.
	    // --------------------------------------------------

	    draw_set_font(fnt_dt_mono);

	    var _player_name = global.PlayerLastName;
	    var _player_level = "LV " + string(global.PlayerLastLv);
	    var _player_time = string(global.PlayerTime);
	    var _player_location = string(global.PlayerLastZone)
	        + string(global.PlayerLastRoom);


	    // --------------------------------------------------
	    // File information colors.
	    // --------------------------------------------------

	    if (SaveState == 0)
	    {
	        draw_set_color(c_white);

	        draw_text(_name_x, _info_y, _player_name);
	        draw_text(_level_x, _info_y, _player_level);
	        draw_text(_time_x, _info_y, _player_time);
	        draw_text(_name_x, _location_y, _player_location);

	    }
	    else if (SaveState == 1)
	    {
	        draw_set_color(c_yellow);

	        draw_text(_name_x, _info_y, _player_name);
	        draw_text(_level_x, _info_y, _player_level);
	        draw_text(_time_x, _info_y, _player_time);
	        draw_text(_name_x, _location_y, _player_location);
	    }


	    // --------------------------------------------------
	    // Menu options.
	    // --------------------------------------------------

	    draw_set_color(c_white);

	    if (SaveState == 0)
	    {
	        draw_text(_save_x, _options_y, "Save");
	        draw_text(_return_x, _options_y, "Return");
	    }
	    else if (SaveState == 1)
	    {
			draw_set_color(c_yellow);
	        draw_text(_save_x - 5, _options_y, "File saved");
			draw_set_color(c_white);
	    }


	    // --------------------------------------------------
	    // Disable player movement.
	    // --------------------------------------------------

	    if (instance_exists(obj_mainchara))
	    {
	        obj_mainchara.can_move = false;
	    }
	}
}