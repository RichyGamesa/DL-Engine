/// scr_find_equipment(_member_name)

function scr_find_equipment(_member_name)
{
    var _member_data = scr_get_member_data(_member_name);

    if (is_undefined(_member_data))
        return;

    var _index = _member_data.equipIndex;

    weapon = global.weapon[_index];
    armor_I = global.armor_1[_index];
    armor_II = global.armor_2[_index];
}