/// scr_equip_armor(_member_name, _armor_slot)

function scr_equip_armor(_member_name, _armor_slot)
{
    var _equipment_type = "";

    if (_armor_slot == 1)
        _equipment_type = "armor1";
    else if (_armor_slot == 2)
        _equipment_type = "armor2";
    else
        return;

    scr_equip_apply_stats(
        _member_name,
        _equipment_type,
        global.armorattemp,
        global.armordftemp,
        global.armormagtemp
    );
}