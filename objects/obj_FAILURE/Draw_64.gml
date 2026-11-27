// Draw GUI Event

var line1 = displayed_lines[0];
var line_1_y = 138;

var line2 = displayed_lines[1];
var line_2_y = 168;

var line3 = displayed_lines[2];
var line_3_y = 198;

var line_x = 200;

// ==================================================
// GLOW ANIMATION
// ==================================================

var glow_pulse = 0.5 + (sin(current_time / 600) * 0.5);
var glow_flicker = 0.85 + (sin(current_time / 250) * 0.15);

var glow_alpha = (0.12 + glow_pulse * 0.16) * glow_flicker;

var return_alpha = 1;

// ==================================================
// DRAW SETTINGS
// ==================================================

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_font(fnt_dt_mono_BIG);
draw_set_halign(fa_left);
draw_set_valign(fa_top);


// ==================================================
// LINE 1
// ==================================================

for (var i = 1; i <= 3; i++)
{
    draw_set_alpha((glow_alpha / i) * return_alpha);

    // Horizontal and vertical glow
    draw_text_transformed(line_x - i, line_1_y, line1, 1.5, 1.5, 0);
    draw_text_transformed(line_x + i, line_1_y, line1, 1.5, 1.5, 0);
    draw_text_transformed(line_x, line_1_y - i, line1, 1.5, 1.5, 0);
    draw_text_transformed(line_x, line_1_y + i, line1, 1.5, 1.5, 0);

    // Diagonal glow
    draw_set_alpha((glow_alpha / (i * 2)) * return_alpha);

    draw_text_transformed(line_x - i, line_1_y - i, line1, 1.5, 1.5, 0);
    draw_text_transformed(line_x + i, line_1_y - i, line1, 1.5, 1.5, 0);
    draw_text_transformed(line_x - i, line_1_y + i, line1, 1.5, 1.5, 0);
    draw_text_transformed(line_x + i, line_1_y + i, line1, 1.5, 1.5, 0);
}

draw_set_alpha(return_alpha);
draw_text_transformed(line_x, line_1_y, line1, 1.5, 1.5, 0);


// ==================================================
// LINE 2
// ==================================================

for (var i = 1; i <= 3; i++)
{
    draw_set_alpha((glow_alpha / i) * return_alpha);

    draw_text_transformed(line_x - i, line_2_y, line2, 1.5, 1.5, 0);
    draw_text_transformed(line_x + i, line_2_y, line2, 1.5, 1.5, 0);
    draw_text_transformed(line_x, line_2_y - i, line2, 1.5, 1.5, 0);
    draw_text_transformed(line_x, line_2_y + i, line2, 1.5, 1.5, 0);

    draw_set_alpha((glow_alpha / (i * 2)) * return_alpha);

    draw_text_transformed(line_x - i, line_2_y - i, line2, 1.5, 1.5, 0);
    draw_text_transformed(line_x + i, line_2_y - i, line2, 1.5, 1.5, 0);
    draw_text_transformed(line_x - i, line_2_y + i, line2, 1.5, 1.5, 0);
    draw_text_transformed(line_x + i, line_2_y + i, line2, 1.5, 1.5, 0);
}

draw_set_alpha(return_alpha);
draw_text_transformed(line_x, line_2_y, line2, 1.5, 1.5, 0);


// ==================================================
// LINE 3
// ==================================================

for (var i = 1; i <= 3; i++)
{
    draw_set_alpha((glow_alpha / i) * return_alpha);

    draw_text_transformed(line_x - i, line_3_y, line3, 1.5, 1.5, 0);
    draw_text_transformed(line_x + i, line_3_y, line3, 1.5, 1.5, 0);
    draw_text_transformed(line_x, line_3_y - i, line3, 1.5, 1.5, 0);
    draw_text_transformed(line_x, line_3_y + i, line3, 1.5, 1.5, 0);

    draw_set_alpha((glow_alpha / (i * 2)) * return_alpha);

    draw_text_transformed(line_x - i, line_3_y - i, line3, 1.5, 1.5, 0);
    draw_text_transformed(line_x + i, line_3_y - i, line3, 1.5, 1.5, 0);
    draw_text_transformed(line_x - i, line_3_y + i, line3, 1.5, 1.5, 0);
    draw_text_transformed(line_x + i, line_3_y + i, line3, 1.5, 1.5, 0);
}

draw_set_alpha(return_alpha);
draw_text_transformed(line_x, line_3_y, line3, 1.5, 1.5, 0);


// ==================================================
// RESTORE DRAW SETTINGS
// ==================================================

draw_set_alpha(1);
draw_set_color(c_white);