
/// scr_shop_main_step()

function scr_shop_main_step()
{
    // ==================================================
    // NAVIGATION
    // ==================================================

    if (scr_input_check_pressed(global.up, global.gamepad_up))
    {
        if (selected_button > 0)
        {
            selected_button--;

            obj_soul.y -= 20;
            scr_sound_play(snd_menumove);
        }
    }

    else if (scr_input_check_pressed(global.down, global.gamepad_down))
    {
        if (selected_button < button_count - 1)
        {
            selected_button++;

            obj_soul.y += 20;
            scr_sound_play(snd_menumove);
        }
    }

    // ==================================================
    // CONFIRM
    // ==================================================

    if (scr_input_check_pressed(global.confirm, global.gamepad_confirm))
    {
        var _option = shop_config.options[selected_button];

        keyboard_clear(vk_enter);
        keyboard_clear(global.confirm);

        scr_sound_play(snd_select);

        switch (_option)
        {
            case "Buy":

                if (shop_config.can_buy)
                {
                    shop_state = "buy";
                    selected_buy = 0;

                    current_text = shop_config.buy_message;
                    displayed_current_index = 0;
                }

                break;

            case "Sell":

                if (shop_config.can_sell)
                {
                    shop_state = "sell_categories";
                    selected_sell_category = 0;

                    current_text = shop_config.sell_message;
                    displayed_current_index = 0;

                    obj_soul.x = t_x + 25;
                    obj_soul.y = t_y + 138;
                }

                break;

            case "Talk":

                if (shop_config.can_talk)
                {
                    shop_state = "talk";

                    shop_talk(shop_config.dialogue);
                }

                break;

            case "Exit":

                current_text = shop_config.leave_message;
                displayed_current_index = 0;

                alarm[1] = 30;

                break;
        }
    }
}
