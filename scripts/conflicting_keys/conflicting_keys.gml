/// conflicting_keys(_control, _new_key)

function conflicting_keys(_control, _new_key)
{
    var _current_key = 0;
    var _conflicting_control = "";

    // Get the old key assigned to the selected control.
    switch (_control)
    {
        case "down":    _current_key = global.down;    break;
        case "right":   _current_key = global.right;   break;
        case "up":      _current_key = global.up;      break;
        case "left":    _current_key = global.left;    break;
        case "confirm": _current_key = global.confirm; break;
        case "cancel":  _current_key = global.cancel;  break;
        case "menu":    _current_key = global.menu;    break;
    }

    // Find another control already using the new key.
    if (_control != "down" && _new_key == global.down)
        _conflicting_control = "down";

    else if (_control != "right" && _new_key == global.right)
        _conflicting_control = "right";

    else if (_control != "up" && _new_key == global.up)
        _conflicting_control = "up";

    else if (_control != "left" && _new_key == global.left)
        _conflicting_control = "left";

    else if (_control != "confirm" && _new_key == global.confirm)
        _conflicting_control = "confirm";

    else if (_control != "cancel" && _new_key == global.cancel)
        _conflicting_control = "cancel";

    else if (_control != "menu" && _new_key == global.menu)
        _conflicting_control = "menu";


    // Give the conflicting control the selected control's old key.
    switch (_conflicting_control)
    {
        case "down":    global.down = _current_key;    break;
        case "right":   global.right = _current_key;   break;
        case "up":      global.up = _current_key;      break;
        case "left":    global.left = _current_key;    break;
        case "confirm": global.confirm = _current_key; break;
        case "cancel":  global.cancel = _current_key;  break;
        case "menu":    global.menu = _current_key;    break;
    }

    // Assign the new key to the selected control.
    switch (_control)
    {
        case "down":    global.down = _new_key;    break;
        case "right":   global.right = _new_key;   break;
        case "up":      global.up = _new_key;      break;
        case "left":    global.left = _new_key;    break;
        case "confirm": global.confirm = _new_key; break;
        case "cancel":  global.cancel = _new_key;  break;
        case "menu":    global.menu = _new_key;    break;
    }
}