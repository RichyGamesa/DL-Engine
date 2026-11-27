switch (event)
{
    case 0:
        layer_set_visible("asset_cutscene", true);
        event = 1;
    break;

    case 1:
        var _textbox = instance_create_depth(0, 70, -999, oTextbox_light);
        _textbox.txtb_sounds = snd_txtsus;
        _textbox.text[0] = "* KRIS!";
        _textbox.text[1] = "* Finally!&* Geez you sleep like a rock.";
        _textbox.speaker_sprite[0] = spr_face_s_what;
        _textbox.speaker_sprite[1] = spr_face_s_angy;
		
		if (instance_exists(obj_mainchara))
			{
                obj_mainchara.visible = false;
				obj_mainchara.can_move = false;
			}

        event = 2;
    break;

    case 2:
        if (!instance_exists(oTextbox_light))
        {
            

            event = 3;
        }
    break;

    case 3:
        if (instance_exists(obj_mainchara))
        {
            
            obj_mainchara.can_move = true;
			obj_mainchara.visible = true;
			

        }

        event = 4;
    break;

    case 4:
        global.cutscene = false;
        global.dialogue = false;
        global.flag[0] = true;

        layer_set_visible("asset_cutscene", false);
        instance_destroy();
    break;
}