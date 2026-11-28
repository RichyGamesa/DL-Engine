/// @function damage_bullet(_damage, [_death_room])
/// @param {Real} _damage Damage dealt by the bullet.
/// @param {Id.Room} [_death_room=rm_death]

function damage_bullet(_damage)
{
    var _death_room = (argument_count > 1)
        ? argument[1]
        : rm_death;

    // Ignore damage during invincibility frames.
    if (global.InvFrames > 0)
        return undefined;

    var _eligible = [];
    var _active_count = 0;

    // Check only active party members.
    for (var i = 0; i < array_length(global.party_order); i++)
    {
        var _member_name = global.party_order[i];
        var _member = scr_get_member_data(_member_name);

        if (is_undefined(_member))
            continue;

        _active_count++;

        var _hp = variable_global_get(_member.hpVar);

        if (_hp > 1)
        {
            array_push(_eligible, _member_name);
        }
    }

    // Game over if nobody can receive damage.
    if (_active_count == 0 || array_length(_eligible) == 0)
    {
        global.screenshot = scr_take_screenshot();
        room_goto(_death_room);
        return undefined;
    }

    // Randomly select an eligible party member.
    var _chosen_index = irandom(array_length(_eligible) - 1);
    var _chosen_name = _eligible[_chosen_index];
    var _chosen_member = scr_get_member_data(_chosen_name);

    var _hp_var = _chosen_member.hpVar;
    var _hp = variable_global_get(_hp_var);

    // Calculate and apply damage.
    var _new_hp = max(1, _hp - _damage);

    variable_global_set(_hp_var, _new_hp);

    // Start invincibility frames AFTER taking damage.
    global.InvFrames = 30;

    // Return information about the successful hit.
    return {
        member: _chosen_name,
        amount: _hp - _new_hp
    };
}