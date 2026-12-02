/// scr_equip_update_scroll(_selected_index, _item_count)

function scr_equip_update_scroll(_selected_index, _item_count)
{
    var _max_scroll_y = max(
        0,
        (_item_count * item_height) - view_height
    );

    var _selected_top = _selected_index * item_height;
    var _selected_bottom = _selected_top + item_height;

    // Scroll up only if the selected item is above the viewport.
    if (_selected_top < scroll_y)
    {
        scroll_y = _selected_top;
    }
    // Scroll down only if the selected item is below the viewport.
    else if (_selected_bottom > scroll_y + view_height)
    {
        scroll_y = _selected_bottom - view_height;
    }

    // Keep the viewport within the list boundaries.
    scroll_y = clamp(scroll_y, 0, _max_scroll_y);
}