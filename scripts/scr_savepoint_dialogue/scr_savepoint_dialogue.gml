/// scr_savepoint_dialogue()
function scr_savepoint_dialogue()
{
    var _textbox_object = textbox;

    switch (room)
    {
        case rm_kris_room:
            IBox = instance_create_depth(x, y, -200, _textbox_object);

            IBox.text[0] = "* With the corner of your eyes& you see IT.";
            IBox.text[1] = "* HP fully restored.";
			
			play_sound = false;
			
        break;
		
		/*

        case Room_Ruins_1:
            IBox = instance_create_depth(x, y, -200, _textbox_object);

            IBox.text[0] = "* You look at the old ruins.";
            IBox.text[1] = "* The abandoned place fills you with{CR}&DETERMINATION";
            IBox.text[2] = "* HP fully restored.";
        break;

        case Room_Ruins_7:
            IBox = instance_create_depth(x, y, -200, _textbox_object);

            IBox.text[0] = "* You take a moment to relax on the leaves.";
            IBox.text[1] = "* It fills you with{CR} DETERMINATION";
            IBox.text[2] = "* HP fully restored.";
        break;

        case Room_Ruins_Dark_3:
            IBox = instance_create_depth(x, y, -200, _textbox_object);

            IBox.text[0] = "* The thought of your friend&helping you.";
            IBox.text[1] = "* Fills you with {CR}DETERMINATION";
            IBox.text[2] = "* HP fully restored.";

            if (global.flag[6])
            {
                IBox.text[0] = "* The thought of Flowey&helping you.";
            }
        break;

        case Room_Ruins_Dark_6:
            IBox = instance_create_depth(x, y, -200, _textbox_object);

            IBox.text[0] = "* You look at the immense tree.";
            IBox.text[1] = "* The vastness of the plant fills you with    {CR}         DETERMINATION";
            IBox.text[2] = "* HP fully restored.";
        break;
		*/
    }
}