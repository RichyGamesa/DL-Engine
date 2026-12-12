/// scr_equip_ability_color(_current_ability, _new_ability, _is_selected, _can_equip)

function scr_equip_ability_color(_current_ability, _new_ability, _is_selected, _can_equip)
{
    var _current_has_ability =
        _current_ability != " " && _current_ability != "";

    var _new_has_ability =
        _new_ability != " " && _new_ability != "";

    // Inactive or incompatible equipment.
    if (!_can_equip)
        return c_orange;

    // Normal equipment display.
    if (!_is_selected)
        return _current_has_ability ? c_orange : #404040;

    // Selected equipment: compare abilities.
    if (!_current_has_ability && _new_has_ability)
        return c_yellow;

    if (_current_has_ability && !_new_has_ability)
        return c_red;

    // No change.
    return c_orange;
}