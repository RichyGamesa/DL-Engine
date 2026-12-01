
/// SAVE()

function SAVE()
{
    // ==================================================
    // FILE
    // ==================================================

    var _file = "filech" + string(global.chapter) + "_" + string(global.filechoiche) + ".ini";

    ini_open(_file);

    // ==================================================
    // GENERAL
    // ==================================================

    ini_write_real("General", "Chapter", global.chapter);
    ini_write_real("General", "DarkWorld", global.darkworld);
    ini_write_real("General", "FUN", global.FUN);
    ini_write_real("General", "Plot", global.plot);
    ini_write_real("General", "Area", global.area);
    ini_write_real("General", "Level", global.level);
    ini_write_real("General", "Gold", global.gold);
    ini_write_real("General", "TP", global.tp);

    // ==================================================
    // PLAYER STATS - LIGHT WORLD
    // ==================================================

    ini_write_real("LightStats", "HP", global.Light_hp);
    ini_write_real("LightStats", "MaxHP", global.Light_maxhp);
    ini_write_real("LightStats", "AT", global.L_at);
    ini_write_real("LightStats", "DF", global.L_df);

    ini_write_real("LightStats", "WeaponAT", global.L_wp_atk);
    ini_write_real("LightStats", "ArmorDF", global.L_armor_def);

    ini_write_real("LightStats", "Money", global.L_money);
    ini_write_real("LightStats", "XP", global.L_xp);
    ini_write_real("LightStats", "NextLV", global.next_Lv);
    ini_write_real("LightStats", "LV", global.L_lv);

    ini_write_string("LightStats", "Weapon", global.L_weapon);
    ini_write_string("LightStats", "Armor", global.L_armor);

    ini_write_real("LightStats", "Spares", global.PlayerSpares);
    ini_write_real("LightStats", "Kills", global.PlayerKills);

    // ==================================================
    // PLAYER IDENTITY
    // ==================================================

    ini_write_string("Player", "Name", global.PlayerName);
    ini_write_string("Player", "LastName", global.PlayerLastName);
    ini_write_string("Player", "VesselName", global.vesselname);
    ini_write_string("Player", "UserName", global.user_name);
    ini_write_string("Player", "LightVesselName", global.light_vessel_name);

    ini_write_real("Player", "LV", global.PlayerLV);
    ini_write_real("Player", "Time", global.playerTime);

    // ==================================================
    // PLAYER TIME
    // ==================================================

    ini_write_real("Time", "Seconds", global.seconds);
    ini_write_real("Time", "Minutes", global.minutes);
	ini_write_real("Time", "Hours", global.hours);
    ini_write_string("Time", "PlayerTime", global.PlayerTime);

    // ==================================================
    // LAST SAVE DISPLAY
    // ==================================================

    ini_write_string("Display", "LastName", global.PlayerLastName);
    ini_write_real("Display", "LastLV", global.PlayerLastLv);
    ini_write_string("Display", "LastTime", global.PlayerLastTime);
    ini_write_string("Display", "LastZone", global.PlayerLastZone);
    ini_write_string("Display", "LastRoom", global.PlayerLastRoom);

    // ==================================================
    // LOCATION
    // ==================================================

    ini_write_real("Location", "Room", room);

    ini_write_real("Location", "LastX", global.last_x);
    ini_write_real("Location", "LastY", global.last_y);
    ini_write_real("Location", "LastDepth", global.last_depth);
    ini_write_real("Location", "LastRoom", global.last_room);

    if (instance_exists(obj_mainchara))
    {
        ini_write_real("Location", "PlayerX", obj_mainchara.x);
        ini_write_real("Location", "PlayerY", obj_mainchara.y);
        ini_write_real("Location", "PlayerDepth", obj_mainchara.depth);
    }

    // ==================================================
    // PARTY MEMBERS
    // ==================================================

    for (var i = 0; i < 4; i++)
    {
        ini_write_real("Party", "Member_" + string(i), global.member[i]);
        ini_write_real("Party", "MemberLV_" + string(i), global.member_LV[i]);

        ini_write_string("Party", "Title_" + string(i), global.member_title[i]);
        ini_write_string("Party", "Weapon_" + string(i), global.weapon[i]);

        ini_write_string("Party", "Armor1_" + string(i), global.armor_1[i]);
        ini_write_string("Party", "Armor2_" + string(i), global.armor_2[i]);
    }

    // Party order.
    ini_write_real("Party", "OrderLength", array_length(global.party_order));

    for (var i = 0; i < array_length(global.party_order); i++)
    {
        ini_write_string("Party", "Order_" + string(i), global.party_order[i]);
    }

    ini_write_real("Party", "NumActiveMembers", global.num_active_members);
    ini_write_real("Party", "Members", global.members);

    // ==================================================
    // DARK WORLD STATS
    // ==================================================

    var _members = ["K", "S", "R", "T"];

    for (var i = 0; i < 4; i++)
    {
        var _id = _members[i];

        // Current stats.
        ini_write_real("DarkStats", "HP_" + _id, variable_global_get("hp_" + _id));
        ini_write_real("DarkStats", "MaxHP_" + _id, variable_global_get("maxhp_" + _id));

        ini_write_real("DarkStats", "ATK_" + _id, variable_global_get("atk_" + _id));
        ini_write_real("DarkStats", "DEF_" + _id, variable_global_get("df_" + _id));
        ini_write_real("DarkStats", "MAG_" + _id, variable_global_get("mag_" + _id));

        // Real stats.
        ini_write_real("DarkStats", "RealATK_" + _id, variable_global_get("real_atk_" + _id));
        ini_write_real("DarkStats", "RealDEF_" + _id, variable_global_get("real_df_" + _id));
        ini_write_real("DarkStats", "RealMAG_" + _id, variable_global_get("real_mag_" + _id));

        // Equipment bonuses.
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

            ini_write_real("DarkStats", _name + _id,
                variable_global_get(_name + _id));
        }
    }

    // ==================================================
    // INVENTORIES
    // ==================================================

    // Light World inventory.
    ini_write_real("LightInventory", "Length", array_length(global.light_items));

    for (var i = 0; i < array_length(global.light_items); i++)
    {
        ini_write_string("LightInventory", "Item_" + string(i), global.light_items[i]);
    }

    // Dark World inventory.
    ini_write_real("DarkInventory", "Length", array_length(global.items_dark));

    for (var i = 0; i < array_length(global.items_dark); i++)
    {
        ini_write_string("DarkInventory", "Item_" + string(i), global.items_dark[i]);
    }

    // Save-star inventory.
    ini_write_real("SaveInventory", "Length", array_length(global.items_dark_save));

    for (var i = 0; i < array_length(global.items_dark_save); i++)
    {
        ini_write_string("SaveInventory", "Item_" + string(i), global.items_dark_save[i]);
    }

    // Key items.
    ini_write_real("KeyInventory", "Length", array_length(global.items_key));

    for (var i = 0; i < array_length(global.items_key); i++)
    {
        ini_write_string("KeyInventory", "Item_" + string(i), global.items_key[i]);
    }

    // Cell phone numbers.
    ini_write_real("Numbers", "Length", array_length(global.numbers));

    for (var i = 0; i < array_length(global.numbers); i++)
    {
        ini_write_string("Numbers", "Number_" + string(i), global.numbers[i]);
    }

    // ==================================================
    // FLAGS
    // ==================================================

    ini_write_real("Flags", "Length", array_length(global.flag));

    for (var i = 0; i < array_length(global.flag); i++)
    {
        var _flag = global.flag[i];

        if (is_string(_flag))
        {
            ini_write_string("Flags", "Flag_" + string(i), _flag);
        }
        else
        {
            ini_write_real("Flags", "Flag_" + string(i), _flag);
        }
    }

    // ==================================================
    // CLOSE
    // ==================================================

    ini_close();
}
