
/// scr_equip_ability_color(_current_ability, _new_ability, _is_selected, _can_equip)

function scr_equip_ability_color(_current_ability, _new_ability, _is_selected, _can_equip)
{
    if (!_can_equip)
        return c_gray;

    var _current_has_ability =
        _current_ability != " " && _current_ability != "";

    var _new_has_ability =
        _new_ability != " " && _new_ability != "";

    // Normal menu: existing abilities are white, missing abilities grey.
    if (!_is_selected)
        return _current_has_ability ? c_white : #404040;

    // Selected equipment: compare the old and new abilities.
    if (!_current_has_ability && !_new_has_ability)
        return c_white;

    if (!_current_has_ability && _new_has_ability)
        return c_yellow;

    if (_current_has_ability && !_new_has_ability)
        return c_red;

    return c_white;
}
