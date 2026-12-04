//oSettings create event
done = false;
last_volume = global.volume

window_set_fullscreen(false);
window_set_size(1280, 960);

// CENTER WINDOW
var _window_x = (display_get_width() - window_get_width()) / 2;
var _window_y = (display_get_height() - window_get_height()) / 2;

window_set_position(_window_x, _window_y-10);


seconds = 0