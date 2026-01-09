SMODS.Joker {
    key = "hannah_montana",
    config = {
        extra = {xmult = 1.5}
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
	    return {vars = {card.ability.extra.xmult}}
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            if context.full_hand and #context.full_hand > 0 then
                -- only works if running natively
                -- e.g. running the windows version on linux through steam will not work
                if love.system.getOS() == "Linux" then
                    return {
                        xmult = card.ability.extra.xmult
                    }
                end
            end
        end
    end
}