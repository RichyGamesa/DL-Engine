/// scr_shop_get_item_space()

function scr_shop_get_item_space()
{
    var _inventory_space =
        12 - count_non_empty_elements(global.items_dark);

    var _storage_space = 0;

    if (variable_global_exists(global.has_item_storage))
    if (global.has_item_storage)
    {
        _storage_space =
            45 - count_non_empty_elements(global.items_dark_save);
    }

    return {
        inventory: max(0, _inventory_space),
        storage: max(0, _storage_space),
        total: max(0, _inventory_space) + max(0, _storage_space)
    };
}