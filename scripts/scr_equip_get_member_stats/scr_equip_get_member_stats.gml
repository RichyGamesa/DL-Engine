/// scr_equip_get_member_stats(_member_name)

function scr_equip_get_member_stats(_member_name)
{
    var _member_data = scr_get_member_data(_member_name);

    if (is_undefined(_member_data))
        return undefined;

    var _suffix = _member_data.suffix;
	
	/*
	show_debug_message(
    "STATS MEMBER: " + string(_member_name)
    + " | SUFFIX: " + string(_suffix)
    + " | ATK: " + string(variable_global_get("real_atk_" + _suffix))
    + " | DF: " + string(variable_global_get("real_df_" + _suffix))
    + " | MAG: " + string(variable_global_get("real_mag_" + _suffix))
);*/

    return {
        name: _member_data.name,
        suffix: _suffix,
        attackIcon: _member_data.attackIcon,

        atk: variable_global_get("real_atk_" + _suffix),
        df: variable_global_get("real_df_" + _suffix),
        mag: variable_global_get("real_mag_" + _suffix),

        weaponAtk: variable_global_get("current_weapon_atk_" + _suffix),
        weaponDf: variable_global_get("current_weapon_df_" + _suffix),
        weaponMag: variable_global_get("current_weapon_mag_" + _suffix),

        armor1Atk: variable_global_get("current_armor1_atk_" + _suffix),
        armor1Df: variable_global_get("current_armor1_df_" + _suffix),
        armor1Mag: variable_global_get("current_armor1_mag_" + _suffix),

        armor2Atk: variable_global_get("current_armor2_atk_" + _suffix),
        armor2Df: variable_global_get("current_armor2_df_" + _suffix),
        armor2Mag: variable_global_get("current_armor2_mag_" + _suffix)
    };
}