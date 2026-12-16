
/// scr_shop_step()

function scr_shop_step()
{
    // ==================================================
    // SOUL INITIALIZATION
    // ==================================================

    if (!instance_exists(obj_soul))
    {
        if (shop_state == "main")
        {
            var _soul = instance_create_depth(
                t_x + 233,
                t_y + 133,
                -2,
                obj_soul
            );

            _soul.image_xscale = 0.5;
            _soul.image_yscale = 0.5;
        }
    }

    // ==================================================
    // SHOP STATES
    // ==================================================

    switch (shop_state)
    {
        case "main":
            scr_shop_main_step();
            break;

        case "buy":
            scr_shop_buy_step();
            break;

        case "buy_confirm":
            scr_shop_buy_step();
            break;

        case "sell_categories":
            scr_shop_sell_step();
            break;

        case "sell_items":
            scr_shop_sell_step();
            break;

        case "sell_confirm":
            scr_shop_sell_step();
            break;

        case "talk":
            scr_shop_dialogue_step();
            break;
    }

    // ==================================================
    // TEXT ANIMATION
    // ==================================================

    if (displayed_current_index < string_length(current_text))
    {
        displayed_current_index += display_speed;

        displayed_current = string_copy(
            current_text,
            1,
            displayed_current_index
        );
    }
    else
    {
        displayed_current = current_text;
    }
}
