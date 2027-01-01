--[[
    LX_SPLITSCREEN_GAMEPAD_Living_NPC - al morir, "seguir como tu hijo" tambien con mando: Y.
    El original agrega ese boton al panel de la muerte, pero solo se podia apretar con el mouse.
]]

require "LXLN_Core"
require "ISUI/ISPostDeathUI"

for _, name in ipairs({ "onGainJoypadFocus", "onJoypadReactivate" }) do
    local react = ISPostDeathUI[name]
    ISPostDeathUI[name] = function(self, joypadData)
        react(self, joypadData)
        if self.lnpcHeirButton then self:setISButtonForY(self.lnpcHeirButton) end
    end
end

local deactivate = ISPostDeathUI.onJoypadBeforeDeactivate
function ISPostDeathUI:onJoypadBeforeDeactivate(joypadData)
    deactivate(self, joypadData)
    if self.lnpcHeirButton then self.lnpcHeirButton:clearJoypadButton() end
end
