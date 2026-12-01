//oSettings step event

ini_open("configurations.ini")

// Fullscreen toggle

if (keyboard_check_pressed(vk_f4))
{
    global.fullscreen = !global.fullscreen;

    ini_open("configurations.ini");
    ini_write_real("SCREEN", "Fullscreen", global.fullscreen);
    ini_close();

    window_set_fullscreen(global.fullscreen);
}



//Quitting
if keyboard_check_direct(vk_escape)
{
   var  escape_x = camera_get_view_x(view_camera[0]);
   var  escape_y = camera_get_view_y(view_camera[0]);
	if instance_exists(obj_escape) != true 
	{
	instance_create_depth(escape_x,escape_y,-9997,obj_escape);
	}
}

if !object_exists(obj_mainchara) 
{
	instance_create_depth(0, 0, 0, obj_mainchara)
}

if room != rm_naming 
{scr_debug()}

//the weird cursor thing in debug (still working on it)
if global.fake
{
 if keyboard_check(vk_control) and keyboard_check(ord("O"))
 {
	 keyboard_clear(vk_control)
	 keyboard_clear(ord("O"))
	 if instance_exists(obj_debug_cursor)
	{instance_destroy(obj_debug_cursor)}
	else
	{
	  instance_create_depth(mouse_x,mouse_y,-1000000000,obj_debug_cursor)
	  scr_sound_play(snd_select_debug)
	  audio_sound_pitch(snd_select_debug,0.8)
	}
 }
}
if global.fake
{
 if mouse_check_button(mb_middle)
 {
	mouse_clear(mb_middle)
	if instance_exists(obj_debug_cursor)
	{instance_destroy(obj_debug_cursor)}
	else
	{
	  instance_create_depth(mouse_x,mouse_y,-1000000000,obj_debug_cursor)
	  scr_sound_play(snd_select_debug)
	  audio_sound_pitch(snd_select_debug,0.8)
	}
 }	
}

//debug mode activate
if keyboard_check(vk_f1)
{
	keyboard_clear(vk_f1)
if global.fake == true
{global.fake = false}
else
{global.fake = true}
scr_sound_play(snd_select_debug)
 audio_sound_pitch(snd_select_debug,0.8)
}

// Open the menus

if (instance_exists(obj_mainchara))
{
    if (!global.dialogue && !global.cutscene && obj_mainchara.can_move
    && room != rm_shop
    && room != rm_shop_normal)
    {
        if (keyboard_check_pressed(global.menu)
        || keyboard_check_pressed(vk_control))
        {
            if (!global.darkworld)
            {
                if (!instance_exists(obj_Light_menu))
                {
                    instance_create_depth(0, 0, -9995, obj_Light_menu);
                }
            }
            else
            {
                if (!instance_exists(obj_menu_dark) && !global.bulletzone)
                {
                    instance_create_depth(0, 0, -9995, obj_menu_dark);
                }
            }
        }
    }
}

// Initialize member data once.
if (!done)
{
    scr_memb();
    done = true;
}

// Calculate total HP from the active party.
global.total_hp = 0;

for (var i = 0; i < array_length(global.party_order); i++)
{
    var _member_name = global.party_order[i];
    var _member = scr_get_member_data(_member_name);

    if (!is_undefined(_member))
    {
        global.total_hp += variable_global_get(_member.hpVar);
    }
}


// Active party count — party_order is the source of truth.
global.num_active_members = array_length(global.party_order);

if (global.num_active_members > 3)
{
    global.num_active_members = 3;
}


//show_debug_message("Num active member = " + string(global.num_active_members))
var clamped_volume = clamp(global.volume, 0, 60);
audio_group_set_gain(audiogroup_default, clamped_volume / 100.0, 0)


//show_debug_message("Volume = " + string(global.volume))


if room != rm_chapters
{
scr_spell_map()
}

// ==================================================
// PLAY TIME
// ==================================================

if (room != rm_death && room != rm_chapters && room != rm_naming)
{
    seconds++;

    if (seconds >= fps)
    {
        global.seconds++;
        seconds = 0;
    }

    // Minutes.
    if (global.seconds >= 60)
    {
        global.seconds = 0;
        global.minutes++;
    }

    // Hours.
    if (global.minutes >= 60)
    {
        global.minutes = 0;
        global.hours++;
    }
    
	
	var hours = global.hours;
	var minutes = global.minutes
	var sec = global.seconds
	
    // Update displayed play time.
	
	if (global.seconds < 10)
	{
	sec = "0" + string(global.seconds)
	}
	
	if (global.minutes < 10)
	{
	minutes = "0" + string(global.minutes)
	}
	
    if (global.hours < 10)
	{
	hours = "0" + string(global.hours)
	}
	
	
	global.PlayerTime = string(hours) + ":" + string(minutes) + ":" + string(sec);
}

