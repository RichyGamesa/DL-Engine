// obj_menu_wave Draw Event

if (BGMADE == 1 && SUBTYPE == 1)
{
	
    // WAVY BACKGROUND
    for (var i = 0; i < __WAVEHEIGHT; i += 1)
    {
        var wave_minus = BGMAGNITUDE * (i / __WAVEHEIGHT) * 1.3;

        var wave_mag = 0;
		
		var _wave_speed = 110;

        if (wave_minus <= BGMAGNITUDE)
            wave_mag = BGMAGNITUDE - wave_minus;

        draw_sprite_part_ext(
            BGSPRITE,
            0,
            0, i,
            __WAVEWIDTH, 1,
            sin((i / 8) + (BG_SINER / _wave_speed)) * wave_mag,
            (10 + i) - (BG_ALPHA * 20),
            1, 1,
            image_blend,
            BG_ALPHA * 0.8
        );

        draw_sprite_part_ext(
            BGSPRITE,
            0,
            0, i,
            __WAVEWIDTH, 1,
            -sin((i / 8) + (BG_SINER / _wave_speed/3)) * wave_mag,
            (10 + i) - (BG_ALPHA * 20),
            1, 1,
            image_blend,
            BG_ALPHA * 0.8
        );
    }

    // ANIMATED OVERLAY

        draw_sprite_ext(
            BGHEROES,
            ANIM_SINER / 12,
            0,
            ((10 + (BG_ALPHA * 20)) + __WAVEHEIGHT) - 70,
            1, 1, 0,
            image_blend,
            BG_ALPHA * 0.46
        );
       
        draw_sprite_ext(
            BGHEROES,
            (ANIM_SINER / 12) + 0.4,
            0,
            ((10 + (BG_ALPHA * 20)) + __WAVEHEIGHT) - 70,
            1, 1, 0,
            image_blend,
            BG_ALPHA * 0.56
        );

        draw_sprite_ext(
            BGHEROES,
            (ANIM_SINER / 12) + 0.8,
            0,
            ((10 + (BG_ALPHA * 20)) + __WAVEHEIGHT) - 70,
            1, 1, 0,
            image_blend,
            BG_ALPHA * 0.7
        );

}
           /*
		    draw_set_alpha(0.7);
		    draw_set_color(c_black);

		    draw_rectangle(
		        0,
		        0,
		        room_width,
		        room_height,
		        false
		    );

		    draw_set_alpha(1);
		    draw_set_color(c_white);
    */

draw_set_colour(c_black)
draw_text_transformed(8.5,6,"CHAPTER " + string(global.chapter),1,1,0);
draw_set_colour(c_white)
draw_text_transformed(7.5,5,"CHAPTER " + string(global.chapter),1,1,0);
