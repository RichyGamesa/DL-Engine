//obj_kris_target step event
if (!instance_exists(mainchara))
{
    exit;
}

// Follow Kris.
x = mainchara.x - 1.2;
y = mainchara.y - 0.5;

if (global.bulletzone == true)
{
    // Fade to 65% opacity without going below it.
    if (image_alpha > 0.65)
    {
        image_alpha = max(0.65, image_alpha - 0.05);
    }

    visible = true;

    image_xscale = 2;
    image_yscale = 2;

// Match the target sprite to the main character's current sprite.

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

    // Create the soul if it doesn't already exist.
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
else //if you aren't in a bullet zone
{
    instance_destroy();
    exit;
}

// Handle death.
if (global.total_hp <= 0)
{
    room_goto(rm_death);
    instance_destroy();
    exit;
}

if hp_start > global.total_hp
show_bar = true;