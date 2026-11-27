if (instance_exists(mainchara))
{
    x = mainchara.x;

    // Mirror the player's vertical position.
    y = _y - (mainchara.y - _y);

    if (mainchara.sprite_index != mainchara.sprite_down
    && mainchara.sprite_index != mainchara.sprite_up)
    {
        sprite_index = mainchara.sprite_index;
    }
    else
    {
        if (mainchara.sprite_index == mainchara.sprite_down)
            sprite_index = mainchara.sprite_up;

        if (mainchara.sprite_index == mainchara.sprite_up)
            sprite_index = mainchara.sprite_down;
    }

    image_index = mainchara.image_index;
}