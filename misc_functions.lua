path = string.gsub(tostring(SMODS.current_mod.path), "\\", "/")
path_from_save_folder = string.gsub(path, love.filesystem.getSaveDirectory(), "")

function register_items(items, path)
  for i = 1, #items do
    if path and love.filesystem.getInfo(path_from_save_folder .. path .. "/" .. items[i] .. ".lua") then 
      -- print("loading: " .. path .. "/" .. items[i] .. ".lua")
      SMODS.load_file(path .. "/" .. items[i] .. ".lua")()
    end
  end
end

function get_mod_count()
  local count = 0
  for _ in pairs(SMODS.Mods) do count = count + 1 end
  return count
end