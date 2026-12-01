// ==================================================
// CHECKPOINT POSITION
// ==================================================

if variable_global_exists("checkpoint_pending")
if (global.checkpoint_pending)
{
    x = global.checkpoint_x;
    y = global.checkpoint_y;

    can_move = global.checkpoint_move;

    global.checkpoint_pending = false;
}

