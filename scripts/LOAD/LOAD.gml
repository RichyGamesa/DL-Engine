
/// LOAD()

function LOAD()
{
    // ==================================================
    // FILE
    // ==================================================

    var _file = "filech" + string(global.chapter) + "_" + string(global.filechoiche) + ".ini";

    if (!file_exists(_file))
    {
        return false;
    }

    ini_open(_file);

    // ==================================================
    // GENERAL
    // ==================================================

    global.chapter = ini_read_real("General", "Chapter", global.chapter);
    global.darkworld = ini_read_real("General", "DarkWorld", global.darkworld);
    global.FUN = ini_read_real("General", "FUN", global.FUN);
    global.plot = ini_read_real("General", "Plot", global.plot);
    global.area = ini_read_real("General", "Area", global.area);
    global.level = ini_read_real("General", "Level", global.level);
    global.gold = ini_read_real("General", "Gold", global.gold);
    global.tp = ini_read_real("General", "TP", global.tp);

    // ==================================================
    // LIGHT WORLD STATS
    // ==================================================

    global.Light_hp = ini_read_real("LightStats", "HP", global.Light_hp);
    global.Light_maxhp = ini_read_real("LightStats", "MaxHP", global.Light_maxhp);

    global.L_at = ini_read_real("LightStats", "AT", global.L_at);
    global.L_df = ini_read_real("LightStats", "DF", global.L_df);

    global.L_wp_atk = ini_read_real("LightStats", "WeaponAT", global.L_wp_atk);
    global.L_armor_def = ini_read_real("LightStats", "ArmorDF", global.L_armor_def);

    global.L_money = ini_read_real("LightStats", "Money", global.L_money);
    global.L_xp = ini_read_real("LightStats", "XP", global.L_xp);
    global.next_Lv = ini_read_real("LightStats", "NextLV", global.next_Lv);
    global.L_lv = ini_read_real("LightStats", "LV", global.L_lv);

    global.L_weapon = ini_read_string("LightStats", "Weapon", global.L_weapon);
    global.L_armor = ini_read_string("LightStats", "Armor", global.L_armor);

    global.PlayerSpares = ini_read_real("LightStats", "Spares", global.PlayerSpares);
    global.PlayerKills = ini_read_real("LightStats", "Kills", global.PlayerKills);

    // ==================================================
    // PLAYER IDENTITY
    // ==================================================

    global.PlayerName = ini_read_string("Player", "Name", global.PlayerName);
    global.PlayerLastName = ini_read_string("Player", "LastName", global.PlayerLastName);

    global.vesselname = ini_read_string("Player", "VesselName", global.vesselname);
    global.user_name = ini_read_string("Player", "UserName", global.user_name);
    global.light_vessel_name = ini_read_string("Player", "LightVesselName", global.light_vessel_name);

    global.PlayerLV = ini_read_real("Player", "LV", global.PlayerLV);
    global.playerTime = ini_read_real("Player", "Time", "00:00:00");

    // ==================================================
    // TIME
    // ==================================================

    global.seconds = ini_read_real("Time", "Seconds", 00);
    global.minutes = ini_read_real("Time", "Minutes", 00);
	global.hours = ini_read_real("Time", "Hours", 00);
    global.PlayerTime = ini_read_string("Time", "PlayerTime", global.PlayerTime);

    // ==================================================
    // SAVE DISPLAY
    // ==================================================

    global.PlayerLastName = ini_read_string("Display", "LastName", global.PlayerLastName);
    global.PlayerLastLv = ini_read_real("Display", "LastLV", global.PlayerLastLv);
    global.PlayerLastTime = ini_read_string("Display", "LastTime", global.PlayerLastTime);
    global.PlayerLastZone = ini_read_string("Display", "LastZone", global.PlayerLastZone);
    global.PlayerLastRoom = ini_read_string("Display", "LastRoom", global.PlayerLastRoom);

    // ==================================================
    // LOCATION
    // ==================================================

    var _saved_room = ini_read_real("Location", "Room", room);

    global.last_x = ini_read_real("Location", "LastX", global.last_x);
    global.last_y = ini_read_real("Location", "LastY", global.last_y);
    global.last_depth = ini_read_real("Location", "LastDepth", global.last_depth);
    global.last_room = ini_read_real("Location", "LastRoom", global.last_room);

    global.last_x = ini_read_real("Location", "PlayerX", global.last_x);
    global.last_y = ini_read_real("Location", "PlayerY", global.last_y);
    global.last_depth = ini_read_real("Location", "PlayerDepth", global.last_depth);
    global.last_room = _saved_room;

    // ==================================================
    // PARTY MEMBERS
    // ==================================================

    for (var i = 0; i < 4; i++)
    {
        global.member[i] = ini_read_real("Party", "Member_" + string(i), global.member[i]);
        global.member_LV[i] = ini_read_real("Party", "MemberLV_" + string(i), global.member_LV[i]);

        global.member_title[i] = ini_read_string("Party", "Title_" + string(i), global.member_title[i]);
        global.weapon[i] = ini_read_string("Party", "Weapon_" + string(i), global.weapon[i]);

        global.armor_1[i] = ini_read_string("Party", "Armor1_" + string(i), global.armor_1[i]);
        global.armor_2[i] = ini_read_string("Party", "Armor2_" + string(i), global.armor_2[i]);
    }

    global.num_active_members = ini_read_real("Party", "NumActiveMembers", global.num_active_members);
    global.members = ini_read_real("Party", "Members", global.members);

    // Restore party order.
    var _party_length = ini_read_real("Party", "OrderLength", array_length(global.party_order));

    global.party_order = array_create(_party_length);

    for (var i = 0; i < _party_length; i++)
    {
        global.party_order[i] = ini_read_string("Party", "Order_" + string(i), "");
    }

    // ==================================================
    // DARK WORLD STATS
    // ==================================================

    var _members = ["K", "S", "R", "T"];

    for (var i = 0; i < 4; i++)
    {
        var _id = _members[i];

        variable_global_set("hp_" + _id,
            ini_read_real("DarkStats", "HP_" + _id, variable_global_get("hp_" + _id)));

        variable_global_set("maxhp_" + _id,
            ini_read_real("DarkStats", "MaxHP_" + _id, variable_global_get("maxhp_" + _id)));

        variable_global_set("atk_" + _id,
            ini_read_real("DarkStats", "ATK_" + _id, variable_global_get("atk_" + _id)));

        variable_global_set("df_" + _id,
            ini_read_real("DarkStats", "DEF_" + _id, variable_global_get("df_" + _id)));

        variable_global_set("mag_" + _id,
            ini_read_real("DarkStats", "MAG_" + _id, variable_global_get("mag_" + _id)));

        variable_global_set("real_atk_" + _id,
            ini_read_real("DarkStats", "RealATK_" + _id, variable_global_get("real_atk_" + _id)));

        variable_global_set("real_df_" + _id,
            ini_read_real("DarkStats", "RealDEF_" + _id, variable_global_get("real_df_" + _id)));

        variable_global_set("real_mag_" + _id,
            ini_read_real("DarkStats", "RealMAG_" + _id, variable_global_get("real_mag_" + _id)));

        var _equipment = [
            "current_weapon_atk_",
            "current_weapon_df_",
            "current_weapon_mag_",
            "current_armor1_atk_",
            "current_armor1_df_",
            "current_armor1_mag_",
            "current_armor2_atk_",
            "current_armor2_df_",
            "current_armor2_mag_"
        ];

        for (var j = 0; j < array_length(_equipment); j++)
        {
            var _name = _equipment[j];

            variable_global_set(_name + _id,
                ini_read_real("DarkStats", _name + _id, variable_global_get(_name + _id)));
        }
    }

    // ==================================================
    // INVENTORIES
    // ==================================================

    // Light World.
    var _length = ini_read_real("LightInventory", "Length", array_length(global.light_items));
    global.light_items = array_create(_length);

    for (var i = 0; i < _length; i++)
    {
        global.light_items[i] = ini_read_string("LightInventory", "Item_" + string(i), "");
    }

    // Dark World.
    var _length = ini_read_real("DarkInventory", "Length", array_length(global.items_dark));
    global.items_dark = array_create(_length);

    for (var i = 0; i < _length; i++)
    {
        global.items_dark[i] = ini_read_string("DarkInventory", "Item_" + string(i), "");
    }

    // Save-star inventory.
    var _length = ini_read_real("SaveInventory", "Length", array_length(global.items_dark_save));
    global.items_dark_save = array_create(_length);

    for (var i = 0; i < _length; i++)
    {
        global.items_dark_save[i] = ini_read_string("SaveInventory", "Item_" + string(i), "");
    }

    // Key items.
    var _length = ini_read_real("KeyInventory", "Length", array_length(global.items_key));
    global.items_key = array_create(_length);

    for (var i = 0; i < _length; i++)
    {
        global.items_key[i] = ini_read_string("KeyInventory", "Item_" + string(i), "");
    }

    // Cell phone numbers.
    var _length = ini_read_real("Numbers", "Length", array_length(global.numbers));
    global.numbers = array_create(_length);

    for (var i = 0; i < _length; i++)
    {
        global.numbers[i] = ini_read_string("Numbers", "Number_" + string(i), "");
    }

    // ==================================================
    // FLAGS
    // ==================================================

    var _flag_length = ini_read_real("Flags", "Length", array_length(global.flag));

    global.flag = array_create(_flag_length);

    for (var i = 0; i < _flag_length; i++)
    {
        if (is_string(global.flag[i]))
        {
            global.flag[i] = ini_read_string("Flags", "Flag_" + string(i), "");
        }
        else
        {
            global.flag[i] = ini_read_real("Flags", "Flag_" + string(i), 0);
        }
    }

    // ==================================================
    // CLOSE
    // ==================================================

    ini_close();

    // ==================================================
    // RESTORE ROOM
    // ==================================================

    if (room != _saved_room)
    {
        room_goto(_saved_room);
    }
    else if (instance_exists(obj_mainchara))
    {
        obj_mainchara.x = global.last_x;
        obj_mainchara.y = global.last_y;
        obj_mainchara.depth = global.last_depth;
    }

    return true;
}
