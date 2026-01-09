SMODS.load_file("misc_functions.lua")()

SMODS.Joker {
    key = "polyamodry",
    config = {
        extra = {mult = 1}
    },
    rarity = 1,
    pos = {x = 0, y = 0},
    atlas = "hm",
    cost = 5,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = false,

    loc_vars = function(self, info_queue, card)
	    return {vars = {card.ability.extra.mult, get_mod_count()}}
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            if context.full_hand and #context.full_hand > 0 then
                local count = get_mod_count()
                return {
                    mult = card.ability.extra.mult * count
                }
            end
        end
    end
}