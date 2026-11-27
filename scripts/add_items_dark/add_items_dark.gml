/// @param _item  The item to put in the inventory

/// @description Add an item to the dark menu, either in the menu storage,or if it's full to the save storage

function add_items_dark(_item)
{

var length = array_length(global.items_dark)
show_debug_message("length before = " + string(length))

if length < 12
{
	array_insert(global.items_dark,length,_item)
	show_debug_message("length AFTER = " + string(length))
	return
}
else
{
length = array_length(global.items_dark_save)
show_debug_message("SAVE = " + string(length))
if length < 48
array_insert(global.items_dark_save,length,_item)	
return
}
	


}