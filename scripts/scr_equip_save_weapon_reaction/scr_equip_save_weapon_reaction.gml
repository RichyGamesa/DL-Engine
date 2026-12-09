/// scr_equip_save_weapon_reaction(_member_name)

function scr_equip_save_weapon_reaction(_member_name)
{
    var _reaction_text = "";

    switch (_member_name)
    {
        case "Susie":
            _reaction_text = amessage2temp;
        break;

        case "Ralsei":
            _reaction_text = amessage3temp;
        break;

        case "Toriel":
            _reaction_text = amessage5temp;
        break;
    }

    var _member = scr_get_member_data(_member_name);

    _member.reaction = _reaction_text;

    reaction_member_index = selected_member_equip;

    acomment = (_reaction_text != "");
    amessagetemp_alpha = 1;
}