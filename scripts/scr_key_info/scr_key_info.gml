
/// @param _item
/// @description Returns information about a key item.

function scr_key_info(_item)
{
    var _info =
    {
        description: "",
        usable: false,

        // Drawing
        character_sprite: noone,
        character_x: 0,
        character_y: 0,
		character_scale: 2,
		character_rotation: 0,
		character_alpha: 1,
		character_color: c_white,

        // Appearance
        foreground: c_white,
        background: #332033
		
    };

    switch (_item)
    {
        case "Cell Phone":
            _info.description = "* It can be used to make calls.";
            _info.usable = true;
        break;

        case "Starwalker":
            _info.description = "I'm the ORIGINAL&        (starwalker)";
            _info.character_sprite = spr_npc_originalstarwalker;
            _info.character_x = 0;
            _info.character_y = 0;
			_info.character_scale = 1;
        break;

        case "Lancer":
            _info.description =
                "Hoho!What a terrific boy's adventure.&Time to kick off my feet and relax...";
            _info.usable = true;
        break;

        case "Rouxls Kaard":
            _info.description =
                "WE ARE BACKETH AT OUR OWN CASTLE TOWNETH ONCE MORE.";

            _info.character_sprite = spr_Roulxs;
            _info.character_x = 470;
            _info.character_y = 230;
        break;

        case "object":
            _info.description = "A random object.";

            _info.character_sprite = spr_WHO;
            _info.character_x = 425;
            _info.character_y = 249;
        break;
    }

    return _info;
}
