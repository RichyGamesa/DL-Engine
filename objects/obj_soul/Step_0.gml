// Step Event of obj_soul

/// Follow the target outside of bullet-zone movement.
if (global.bulletzone)
{
    if (instance_exists(obj_kris_target))
    {
		
		x = obj_kris_target.x;
        y = obj_kris_target.y;
		
		if obj_kris_target.sprite_index == obj_kris_target.sprite_down_target
		{
        x = obj_kris_target.x+3;
        y = obj_kris_target.y+5;
		}
		
		if obj_kris_target.sprite_index == obj_kris_target.sprite_left_target
		{
        x = obj_kris_target.x+5;
        y = obj_kris_target.y+7;
		}
		
		if obj_kris_target.sprite_index == obj_kris_target.sprite_up_target
		{
        x = obj_kris_target.x+3;
        y = obj_kris_target.y+6;
		}
		
		if obj_kris_target.sprite_index == obj_kris_target.sprite_right_target
		{
        x = obj_kris_target.x+1;
        y = obj_kris_target.y+7;
		}
		
		
        depth = obj_kris_target.depth - 1;
    }
}

// Handle SOUL animation.
if (menu_animation)
{
    image_speed = 1;
}


// Handle invincibility frames.
if (global.InvFrames > 0)
{
    global.InvFrames--;

    // Play the SOUL's flashing animation.
    image_speed = 1;
}
else if (!menu_animation)  //if you are not animating the soul
{
    // Return to the normal SOUL sprite.
    image_speed = 0;
    image_index = 0;
}

/// SOUL movement during battle.
if (global.battle && !global.bulletzone)
{
    if (instance_exists(obj_battle_box))
    {
        var _left  = scr_input_check(global.left, global.gamepad_left);
		var _right = scr_input_check(global.right, global.gamepad_right);
		var _up    = scr_input_check(global.up, global.gamepad_up);
		var _down  = scr_input_check(global.down, global.gamepad_down);

        xspd = (_right - _left) * move_spd;
        yspd = (_down - _up) * move_spd;

        // Normalize diagonal movement.
        if (xspd != 0 && yspd != 0)
        {
            xspd *= 0.70710678;
            yspd *= 0.70710678;
        }

        // Move horizontally and vertically separately.
        // Stop if the next position leaves the battle box.
        if (place_meeting(x + xspd, y, obj_battle_box))
            x += xspd;

        if (place_meeting(x, y + yspd, obj_battle_box))
            y += yspd;
    }
}
