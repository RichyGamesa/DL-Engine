// ==================================================
// obj_pocket_lancer - CREATE EVENT
// ==================================================

// Sprite settings.
image_xscale = 2;
image_yscale = 2;
image_speed = 0;

// Directional sprites.
dsprite = spr_lancer_dt;
lsprite = spr_lancer_lt;
rsprite = spr_lancer_rt;
usprite = spr_lancer_ut;

// Movement boundaries.
// Keep the position assigned when the instance is created.
minx = x - 30;
maxx = x + 240;
maxy = y;

// Built-in GameMaker movement.
speed = 0;
hspeed = 0;
vspeed = 0;
gravity = 0;

// Behaviour control.
alarm[0] = 60;
movecon = 4;
con = 0;
remmovecon = 0;

// Walking.
contimer = 0;
contimermax = 30;
flipchance = 0;
stop = 0;

// Spinning.
spincount = 0;
spintimer = 0;
spinmax = 8;

// Waving.
wavetimer = 0;

// Sleeping.
sleeptimer = 0;

// Start above the menu.
depth = -10000;

// Initial animation.
sprite_index = spr_lancer_wave;
image_index = 0;
image_speed = 0.5;