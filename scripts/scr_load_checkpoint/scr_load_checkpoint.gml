
/// scr_load_checkpoint()

function scr_load_checkpoint()
{
    // ==================================================
    // FILE
    // ==================================================

    if (!file_exists("checkpoint"))
    {
        return -1;
    }

    ini_open("checkpoint");

    // ==================================================
    // PLAYER POSITION
    // ==================================================

    global.checkpoint_x = ini_read_real("Checkpoint", "X", 0);
    global.checkpoint_y = ini_read_real("Checkpoint", "Y", 0);

    var _room = ini_read_real("Checkpoint", "Room", room);

    global.checkpoint_move = ini_read_real("Checkpoint", "Move", true);

    // Position must be applied after room transition.
    global.checkpoint_pending = true;

    // ==================================================
    // PARTY MEMBERS
    // ==================================================

    var _party_count = ini_read_real("Party", "Count", 1);

    global.party_order = array_create(_party_count);

    for (var i = 0; i < _party_count; i++)
    {
        global.party_order[i] = ini_read_string(
            "Party",
            "Member_" + string(i),
            ""
        );
    }

    global.num_active_members = array_length(global.party_order);

    // ==================================================
    // RESTORE HP
    // ==================================================

    global.hp_K = ini_read_real("Party", "HP_K", global.hp_K);
    global.maxhp_K = ini_read_real("Party", "MaxHP_K", global.maxhp_K);

    global.hp_S = ini_read_real("Party", "HP_S", global.hp_S);
    global.maxhp_S = ini_read_real("Party", "MaxHP_S", global.maxhp_S);

    global.hp_R = ini_read_real("Party", "HP_R", global.hp_R);
    global.maxhp_R = ini_read_real("Party", "MaxHP_R", global.maxhp_R);

    global.hp_T = ini_read_real("Party", "HP_T", global.hp_T);
    global.maxhp_T = ini_read_real("Party", "MaxHP_T", global.maxhp_T);

    ini_close();

    // ==================================================
    // TOTAL HP
    // ==================================================

    global.total_hp = 0;

    for (var i = 0; i < array_length(global.party_order); i++)
    {
        switch (global.party_order[i])
        {
            case "Kris":
                global.total_hp += global.hp_K;
            break;

            case "Susie":
                global.total_hp += global.hp_S;
            break;

            case "Ralsei":
                global.total_hp += global.hp_R;
            break;

            case "Toriel":
                global.total_hp += global.hp_T;
            break;
        }
    }

    // ==================================================
    // RETURN ROOM
    // ==================================================

    return _room;
}
