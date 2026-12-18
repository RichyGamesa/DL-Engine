// obj_damage_popup Step Event

// ----------------------------------------
// DELAY
// ----------------------------------------

if (popup_timer < popup_delay)
{
    popup_timer++;
    exit;
}

popup_timer++;

// ----------------------------------------
// HORIZONTAL MOVEMENT
// ----------------------------------------

x += popup_hspeed;

if (popup_hspeed > 0)
    popup_hspeed = max(0, popup_hspeed - 1);

if (popup_hspeed < 0)
    popup_hspeed = min(0, popup_hspeed + 1);

// ----------------------------------------
// VERTICAL MOVEMENT
// ----------------------------------------

y += popup_vspeed;

if (popup_bounces < 2)
    popup_vspeed += popup_gravity;

// First two bounces.
if (y > popup_start_y && popup_bounces < 2 && !popup_kill_active)
{
    y = popup_start_y;
    popup_vspeed *= -0.5;
    popup_bounces++;
}

if (popup_bounces >= 2 && !popup_kill_active)
{
    popup_vspeed = 0;
    y = popup_start_y;
}

// ----------------------------------------
// SQUASH AND STRETCH
// ----------------------------------------

if (popup_stretching)
{
    popup_stretch += 0.4;

    if (popup_stretch >= 1)
    {
        popup_stretch = 1;
        popup_stretching = false;
    }
}

// ----------------------------------------
// DISAPPEARANCE
// ----------------------------------------

popup_kill_timer++;

if (popup_kill_timer > popup_lifetime)
    popup_kill_active = true;

if (popup_kill_active)
{
    popup_kill += 0.08;
    y -= 4;
}

popup_alpha = 1 - popup_kill;

if (popup_kill >= 1)
    instance_destroy();