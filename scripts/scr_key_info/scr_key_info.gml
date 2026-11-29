/// @param _item  The item to check
/// @description Get the information for the key item


function scr_key_info(_item){
// Debug message to check if the function is executed
    show_debug_message("scr_key_info function called with argument: " + string(_item));


//this are the various descriptions of the key items

if _item == "Cell Phone"
{
  global.key_description = "* It can be used to make calls.";
}
if _item == "Starwalker"
{
   global.key_description = "I'm the ORIGINAL&        (starwalker)";
}
if _item == "Lancer"
{
   global.key_description = "Hoho!What a terrific boy's adventure.&Time to kick off my feet and relax..."
}
if _item == "Rouxls Kaard"
{
   global.key_description = "WE ARE BACKETH AT OUR OWN CASTLE TOWNETH ONCE MORE."
}
if _item == "object"
{
global.key_description = "A random object."	
}
//we will use this as an example

}