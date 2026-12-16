
/// scr_shop_config_empty()

function scr_shop_config_empty()
{
    return {
        // General appearance
        background: noone,
        keeper_sprite: noone,

        // Music
        music: Seams_Shop_Theme___Delta_Rune_OST,
        music_pitch: 0.45,

        // Main menu
        options: ["Buy", "Sell", "Talk", "Exit"],

        // Available stock
        items: [
            {
                name: "Water",
                price: 0,
                type: "Item",
                description: "A cup of water",
                sold_out: false
            },
            {
                name: "Glass",
                price: 0,
                type: "Item",
                description: "A cup of glass",
                sold_out: false
            },
            {
                name: "Little sword",
                price: 0,
                type: "Weapon",
                description: "An old sword",
                sold_out: false
            },
            {
                name: "Glowshard",
                price: 0,
                type: "Item",
                description: "A glowing shard",
                sold_out: false
            }
        ],

        // Dialogue
        dialogue: "Inspection",

        welcome_message: "There is no one here",
        leave_message: "....",

        buy_message: "What can you take?",
        buy_refuse: "You felt too bad",
        buy_confirm: "You took it",
        buy_insufficient: "You don't have enough...",
        buy_empty: "It isn't available",

        sell_message: "What can you leave?",
        sell_empty: "You don't have anything there",
        sell_item: "What ITEMs do you have?",
        sell_weapon: "What WEAPONs do you have?",
        sell_armor: "What ARMORs do you have?",
        sell_no: "You kept it",
        sell_yes: "You left it",

        // Behaviour
        can_buy: true,
        can_sell: true,
        can_talk: true,
	    
		


        // Text appearance
        text: {
            foreground_top: c_white,
            foreground_bottom: c_white,
            background_top: #21215F,
            background_bottom: #03037D
        }
		
		
		
			
    };
}
