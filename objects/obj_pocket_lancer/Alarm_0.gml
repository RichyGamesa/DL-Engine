// ==================================================
// obj_pocket_lancer - ALARM 0 EVENT
// ==================================================

// Don't select another behaviour while sleeping.
if (movecon == 10)
    exit;

// Remember the previous behaviour.
remmovecon = movecon;

// Pick a random behaviour from 0 to 4.
movecon = floor(random(5));

// Avoid repeating the previous behaviour.
if (movecon == remmovecon)
{
    movecon = floor(random(5));

    if (movecon == remmovecon)
        movecon = (movecon + 1) mod 5;
}

// Eventually fall asleep.
if (sleeptimer >= 900)
{
    movecon = 10;

    hspeed = 0;
    vspeed = 0;
    gravity = 0;
}

// Reset behaviour control.
con = 0;