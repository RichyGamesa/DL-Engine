
/// obj_kris_target - Step Event

// Check if Kris exists.
if (!instance_exists(mainchara))
{
    exit;
}

// Follow Kris.
x = mainchara.x - 1.2;
y = mainchara.y - 0.5;


// --------------------------------------------------
// BULLET ZONE
// --------------------------------------------------

if (global.bulletzone == true)
{
    // Transition for the health bar coming up.
    if (down_value > 0)
    {
        down_value -= down_speed;
        down_value = max(0, down_value);
    }

    // Fade to 65% opacity without going below it.
    if (image_alpha > 0.65)
    {
        image_alpha = max(0.65, image_alpha - 0.05);
    }

    visible = true;

    image_xscale = 2;
    image_yscale = 2;


    // --------------------------------------------------
    // MATCH KRIS'S SPRITE
    // --------------------------------------------------

    if (mainchara.sprite_index == sprite_down_main)
        sprite_index = sprite_down_target;

    else if (mainchara.sprite_index == sprite_right_main)
        sprite_index = sprite_right_target;

    else if (mainchara.sprite_index == sprite_up_main)
        sprite_index = sprite_up_target;

    else if (mainchara.sprite_index == sprite_left_main)
        sprite_index = sprite_left_target;

    else if (mainchara.sprite_index == sprite_slide_main)
        sprite_index = sprite_slide_target;

    image_index = mainchara.image_index;


    // --------------------------------------------------
    // CREATE SOUL
    // --------------------------------------------------

    if (!instance_exists(obj_soul))
    {
        instance_create_depth(
            x,
            y,
            depth - 1,
            obj_soul
        );
    }
}
else
{
    // Transition for the health bar going down.
    if (down_value < 80)
    {
        down_value += down_speed;
    }
    else
    {
        instance_destroy();
        exit;
    }
}


// --------------------------------------------------
// DEATH
// --------------------------------------------------

if (global.total_hp <= 0)
{
    room_goto(rm_death);
    instance_destroy();
    exit;
}

if (hp_start > global.total_hp)
{
    show_bar = true;
}
