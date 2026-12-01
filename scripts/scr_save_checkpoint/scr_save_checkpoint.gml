
/// scr_save_checkpoint()

function scr_save_checkpoint()
{
    // ==================================================
    // FILE
    // ==================================================

    var _file = "checkpoint";

    if (file_exists(_file))
    {
        file_delete(_file);
    }

    ini_open(_file);

    // ==================================================
    // PLAYER POSITION
    // ==================================================

    ini_write_real("Checkpoint", "X", obj_mainchara.x);
    ini_write_real("Checkpoint", "Y", obj_mainchara.y);
    ini_write_real("Checkpoint", "Room", room);
    ini_write_real("Checkpoint", "Move", obj_mainchara.can_move);

    // ==================================================
    // PARTY MEMBERS
    // ==================================================

    var _party_count = array_length(global.party_order);

    ini_write_real("Party", "Count", _party_count);

    for (var i = 0; i < _party_count; i++)
    {
        var _character = global.party_order[i];

        ini_write_string("Party", "Member_" + string(i), _character);

        // Kris.
        if (_character == "Kris")
        {
            ini_write_real("Party", "HP_K", global.hp_K);
            ini_write_real("Party", "MaxHP_K", global.maxhp_K);
        }

        // Susie.
        else if (_character == "Susie")
        {
            ini_write_real("Party", "HP_S", global.hp_S);
            ini_write_real("Party", "MaxHP_S", global.maxhp_S);
        }

        // Ralsei.
        else if (_character == "Ralsei")
        {
            ini_write_real("Party", "HP_R", global.hp_R);
            ini_write_real("Party", "MaxHP_R", global.maxhp_R);
        }

        // Toriel.
        else if (_character == "Toriel")
        {
            ini_write_real("Party", "HP_T", global.hp_T);
            ini_write_real("Party", "MaxHP_T", global.maxhp_T);
        }
    }

    ini_close();
}
