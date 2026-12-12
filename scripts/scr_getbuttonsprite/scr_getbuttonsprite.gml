/// scr_getbuttonsprite(_button)

function scr_getbuttonsprite(_button)
{
    var _is_playstation =
        global.gamepad_type == "Sony DualShock 4"
        || global.gamepad_type == "DualSense Wireless Controller";

    var _is_dualsense =
        global.gamepad_type == "DualSense Wireless Controller";

    var _is_switch =
        os_type == os_switch
        || os_type == os_switch2;

    switch (_button)
    {
        case gp_face1:
            if (_is_switch) return button_switch_b_0;
            if (_is_playstation) return _is_dualsense ? button_ps5_cross_0 : button_ps4_cross_0;
            return button_xbox_a;

        case gp_face2:
            if (_is_switch) return button_switch_a_0;
            if (_is_playstation) return _is_dualsense ? button_ps5_circle_0 : button_ps4_circle_0;
            return button_xbox_b;

        case gp_face3:
            if (_is_switch) return button_switch_y_0;
            if (_is_playstation) return _is_dualsense ? button_ps5_square_0 : button_ps4_square_0;
            return button_xbox_x;

        case gp_face4:
            if (_is_switch) return button_switch_x_0;
            if (_is_playstation) return _is_dualsense ? button_ps5_triangle_0 : button_ps4_triangle_0;
            return button_xbox_y;

        case gp_padd:
            if (_is_switch) return button_switch_down_0;
            if (_is_playstation) return button_ps4_dpad_down;
            return button_xbox_down;

        case gp_padu:
            if (_is_switch) return button_switch_up_0;
            if (_is_playstation) return button_ps4_dpad_up;
            return button_xbox_up;

        case gp_padl:
            if (_is_switch) return button_switch_left_0;
            if (_is_playstation) return button_ps4_dpad_left;
            return button_xbox_left;

        case gp_padr:
            if (_is_switch) return button_switch_right_0;
            if (_is_playstation) return button_ps4_dpad_right;
            return button_xbox_right;

        case gp_shoulderl:
            if (_is_switch) return button_switch_l_0;
            if (_is_playstation) return _is_dualsense ? button_ps5_l1 : button_ps4_l1;
            return button_xbox_left_bumper;

        case gp_shoulderr:
            if (_is_switch) return button_switch_r_0;
            if (_is_playstation) return _is_dualsense ? button_ps5_r1 : button_ps4_r1;
            return button_xbox_right_bumper;

        case gp_shoulderlb:
            if (_is_switch) return button_switch_zl_0;
            if (_is_playstation) return _is_dualsense ? button_ps5_l2 : button_ps4_l2;
            return button_xbox_left_trigger;

        case gp_shoulderrb:
            if (_is_switch) return button_switch_zr_0;
            if (_is_playstation) return _is_dualsense ? button_ps5_r2 : button_ps4_r2;
            return button_xbox_right_trigger;

        case gp_start:
            if (_is_switch) return button_switch_plus_0;
            if (_is_playstation) return _is_dualsense ? button_ps5_start : button_ps4_options;
            return button_xbox_menu;

        case gp_select:
            if (_is_switch) return button_switch_minus_0;
            if (_is_playstation) return _is_dualsense ? button_ps5_touchpad : button_ps4_touchpad;
            return button_xbox_share;
    }

    return button_questionmark;
}