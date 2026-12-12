/// obj_input_manager - Create Event

// Previous input states.
confirm_was_held = false;
cancel_was_held = false;
menu_was_held = false;

// Inputs available to be consumed.
global.input_confirm_available = false;
global.input_cancel_available = false;
global.input_menu_available = false;

if instance_number(self) > 1
instance_destroy()