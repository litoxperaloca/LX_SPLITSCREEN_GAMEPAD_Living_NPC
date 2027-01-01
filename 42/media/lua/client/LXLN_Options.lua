--[[
    LX_SPLITSCREEN_GAMEPAD_Living_NPC - opciones (Menu principal -> Opciones -> MODS).
]]

require "LXLN_Core"

LXLN.options = { pause = false, hints = true }

if not PZAPI or not PZAPI.ModOptions then return end

local opts = PZAPI.ModOptions:create("LXLivingNPC", getText("UI_LXLN_name"))
local pause = opts:addTickBox("pause", getText("UI_LXLN_pause"), false, getText("UI_LXLN_pause_tip"))
local hints = opts:addTickBox("hints", getText("UI_LXLN_hints"), true, getText("UI_LXLN_hints_tip"))

opts.apply = function()
    LXLN.options.pause = pause:getValue() == true
    LXLN.options.hints = hints:getValue() == true
end

-- PZAPI no llama apply() al cargar.
Events.OnMainMenuEnter.Add(function() opts:apply() end)
Events.OnGameStart.Add(function() opts:apply() end)
