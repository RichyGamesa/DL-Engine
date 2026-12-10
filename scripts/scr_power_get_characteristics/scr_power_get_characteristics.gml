/// scr_power_get_characteristics(_member_name)

function scr_power_get_characteristics(_member_name)
{
    var _variable_name = "characteristics_" + _member_name;

    if (!variable_global_exists(_variable_name))
        return [];

    return variable_global_get(_variable_name);
}