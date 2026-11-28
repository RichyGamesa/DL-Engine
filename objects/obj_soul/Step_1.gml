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