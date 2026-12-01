if !(global.darkworld)
{
	draw_set_color(border_color);
	draw_rectangle(obj_Overworld_Camera.x + 60, obj_Overworld_Camera.y + 50, obj_Overworld_Camera.x + 260, obj_Overworld_Camera.y + 130, false);
	draw_set_color(c_black);
	draw_rectangle(obj_Overworld_Camera.x + 63, obj_Overworld_Camera.y + 53, obj_Overworld_Camera.x + 257, obj_Overworld_Camera.y + 127, false);
	draw_set_color(c_white);

	if SaveState == 0
	{
	draw_set_color(c_white);
	draw_set_font(fnt_dt_mono);
	draw_text(obj_Overworld_Camera.x + 68, obj_Overworld_Camera.y + 59, global.PlayerLastName);
	draw_text(obj_Overworld_Camera.x + 135, obj_Overworld_Camera.y + 59, "LV " + string(global.PlayerLastLv));
	draw_text(obj_Overworld_Camera.x + 190, obj_Overworld_Camera.y + 59,  string(global.PlayerLastTime));

	draw_text(obj_Overworld_Camera.x + 68, obj_Overworld_Camera.y + 83, string(global.PlayerLastZone) + " - " + string(global.PlayerLastRoom));


	draw_text_color(obj_Overworld_Camera.x + 68, obj_Overworld_Camera.y + 59, global.PlayerLastName,c_red,c_red,c_red,c_red,global.PlayerLastLv/15);
	draw_text_color(obj_Overworld_Camera.x + 135, obj_Overworld_Camera.y + 59, "LV " + string(global.PlayerLastLv),c_red,c_red,c_red,c_red,global.PlayerLastLv/15);
	draw_text_color(obj_Overworld_Camera.x + 190, obj_Overworld_Camera.y + 59,  string(global.PlayerLastTime),c_red,c_red,c_red,c_red,global.PlayerLastLv/15);

	draw_text_color(obj_Overworld_Camera.x + 68, obj_Overworld_Camera.y + 83, string(global.PlayerLastZone) + " - " + string(global.PlayerLastRoom),c_red,c_red,c_red,c_red,global.PlayerLastLv/15);


	}

	if SaveState == 1
	{

	draw_set_color(c_yellow);
	draw_set_font(fnt_dt_mono);
	draw_text(obj_Overworld_Camera.x + 68, obj_Overworld_Camera.y + 59, global.PlayerLastName);
	draw_text(obj_Overworld_Camera.x + 135, obj_Overworld_Camera.y + 59, "LV " + string(global.PlayerLastLv));
	draw_text(obj_Overworld_Camera.x + 190, obj_Overworld_Camera.y + 59,  string(global.PlayerLastTime));

	draw_text(obj_Overworld_Camera.x + 68, obj_Overworld_Camera.y + 83, string(global.PlayerLastZone) + " - " + string(global.PlayerLastRoom));

	} 

	if instance_exists(obj_mainchara)
	obj_mainchara.can_move = false;;

	if SaveState == 0 
	{
		draw_text(obj_Overworld_Camera.x + 90, obj_Overworld_Camera.y + 110, "Save");
		draw_text(obj_Overworld_Camera.x + 180, obj_Overworld_Camera.y + 110, "Return");
	}
	if SaveState == 1
	{
		draw_text(obj_Overworld_Camera.x + 85, obj_Overworld_Camera.y + 110, "File saved");
	}
}