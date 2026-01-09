SMODS.load_file("misc_functions.lua")()

SMODS.Atlas {
    key = "salmod_modicon",
    path = "salmod_icon.png",
    px = 34,
    py = 34,
}

SMODS.Atlas {
    key = "hm",
    px = 71,
    py = 95,
    path = "hm.png"

}

JOKERS = {
    "hannah_montana",
    "polyamodry"
}

register_items(JOKERS, "Jokers")