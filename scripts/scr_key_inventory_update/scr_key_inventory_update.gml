/// scr_key_inventory_update()
/// Updates behaviours associated with all owned key items.
function scr_key_inventory_update(){
for (var _i = 0; _i < array_length(global.items_key); _i++)
{
    var _item = global.items_key[_i];

    switch (_item)
    {
        case "Lancer":
            if (!instance_exists(obj_pocket_lancer))
            {
                instance_create_depth(
                    obj_menu_dark.x + 126,
                    obj_menu_dark.y + 272,
                    -10000,
                    obj_pocket_lancer
                );
            }
			
			//obj_pocket_lancer.image_alpha = 1;
        break;
    }
}
}