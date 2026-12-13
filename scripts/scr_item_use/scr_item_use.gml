
/// scr_item_use(_member_name)
///
/// Executes the effects defined by scr_iteminfo().

function scr_item_use(_member_name)
{
    var _used = false;


    // --------------------------------------------------
    // CHECK IF ITEM CAN BE USED
    // --------------------------------------------------

    if (!global.usable || global.itemtarget == 0)
    {
        return false;
    }


    // --------------------------------------------------
    // SINGLE-TARGET REVIVAL
    // --------------------------------------------------

    if (item_effect == "revive_single")
    {
        var _member_data = scr_get_member_data(_member_name);

        if (!is_undefined(_member_data))
        {
            var _current_hp = variable_global_get(_member_data.hpVar);
            var _max_hp = variable_global_get(_member_data.maxHpVar);

            if (_current_hp <= 0)
            {
                Scr_healtarget(_member_name, ceil(_max_hp * item_effect_value), true);
                _used = true;
            }
        }
    }


    // --------------------------------------------------
    // TEAM REVIVAL
    // --------------------------------------------------

    else if (item_effect == "revive_team")
    {
        for (var _i = 0; _i < array_length(global.party_order); _i++)
        {
            var _party_member = global.party_order[_i];
            var _member_data = scr_get_member_data(_party_member);

            if (is_undefined(_member_data))
                continue;

            var _current_hp = variable_global_get(_member_data.hpVar);
            var _max_hp = variable_global_get(_member_data.maxHpVar);

            if (_current_hp <= 0)
            {
                var _revive_hp = ceil(_max_hp * item_effect_value);

                Scr_healtarget(_party_member, _revive_hp, true);

                _used = true;
            }
        }
    }


    // --------------------------------------------------
    // NORMAL SINGLE-TARGET HEALING
    // --------------------------------------------------

    else if (global.itemtarget == 1)
    {
        Scr_healtarget(_member_name, hp, false);
        _used = true;
    }


    // --------------------------------------------------
    // NORMAL TEAM HEALING
    // --------------------------------------------------

    else if (global.itemtarget == 2)
    {
        for (var _i = 0; _i < array_length(global.party_order); _i++)
        {
            Scr_healtarget(global.party_order[_i], hp, false);
        }

        _used = true;
    }


    // --------------------------------------------------
    // ADDITIONAL HEALING
    // --------------------------------------------------

    if (_used && bonus_member != "" && bonus_hp > 0)
    {
        Scr_healtarget(bonus_member, bonus_hp, false);
    }


    return _used;
}
