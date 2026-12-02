/// scr_equip_apply_stats(_member_name, _equipment_type, _atk, _df, _mag)

function scr_equip_apply_stats(_member_name, _equipment_type, _atk, _df, _mag)
{
    var _member_data = scr_get_member_data(_member_name);

    if (is_undefined(_member_data))
        return;

    var _suffix = _member_data.suffix;

    var _current_prefix = "";

    switch (_equipment_type)
    {
        case "weapon":
            _current_prefix = "current_weapon_";
        break;

        case "armor1":
            _current_prefix = "current_armor1_";
        break;

        case "armor2":
            _current_prefix = "current_armor2_";
        break;

        default:
            return;
    }

    var _current_atk_name = _current_prefix + "atk_" + _suffix;
    var _current_df_name = _current_prefix + "df_" + _suffix;
    var _current_mag_name = _current_prefix + "mag_" + _suffix;

    var _real_atk_name = "real_atk_" + _suffix;
    var _real_df_name = "real_df_" + _suffix;
    var _real_mag_name = "real_mag_" + _suffix;

    // Get currently equipped stats.
    var _old_atk = variable_global_get(_current_atk_name);
    var _old_df = variable_global_get(_current_df_name);
    var _old_mag = variable_global_get(_current_mag_name);

    // Remove old equipment stats and apply new ones.
    variable_global_set(_real_atk_name,
        variable_global_get(_real_atk_name) - _old_atk + _atk);

    variable_global_set(_real_df_name,
        variable_global_get(_real_df_name) - _old_df + _df);

    variable_global_set(_real_mag_name,
        variable_global_get(_real_mag_name) - _old_mag + _mag);

    // Store the new equipment stats.
    variable_global_set(_current_atk_name, _atk);
    variable_global_set(_current_df_name, _df);
    variable_global_set(_current_mag_name, _mag);
}