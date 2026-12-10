
/// scr_power_get_member_stats(_member_name)

function scr_power_get_member_stats(_member_name)
{
    var _member_data = scr_get_member_data(_member_name);

    if (is_undefined(_member_data))
        return undefined;

    var _suffix = _member_data.suffix;

    return {
        name: _member_data.name,
        suffix: _suffix,
        attackIcon: _member_data.attackIcon,

        atk: variable_global_get("real_atk_" + _suffix),
        df: variable_global_get("real_df_" + _suffix),
        mag: variable_global_get("real_mag_" + _suffix)
    };
}
