--[[
    LX_SPLITSCREEN_GAMEPAD_Living_NPC - la entrada con mando.

    El original se abre con los iconos de la izquierda (del mouse) y con clic derecho sobre alguien. Con mando, todo eso esta en
    la rueda de gestos del juego (cruceta abajo), en "Living NPC": con quien hablar, y las mismas ventanas de los iconos.
    Ademas el menu del juego (X o A frente a algo) tambien ofrece a quien el jugador tiene enfrente.
]]

require "LXLN_Core"
require "LXLN_Windows"
require "LXLN_Pad"
require "ISUI/ISEmoteRadialMenu"

LXLN.Wheel = {}
local Wheel = LXLN.Wheel

local REACH = 16 -- hasta cuatro pasos, al cuadrado: lo mismo que pide el original

-- =====================================================================
-- A quien tiene enfrente
-- =====================================================================

local AHEAD = { N = { 0, -1 }, NE = { 0.7, -0.7 }, E = { 1, 0 }, SE = { 0.7, 0.7 }, S = { 0, 1 }, SW = { -0.7, 0.7 }, W = { -1, 0 }, NW = { -0.7, -0.7 } }

-- Los que puede tratar, primero el que mira.
function LXLN.near(player)
    local out, C, px, py = {}, IndependentCrew, player:getX(), player:getY()
    local dir = AHEAD[tostring(player:getDir())] or { 0, 0 }
    for id, light in pairs(BanditZombie and BanditZombie.CacheLightB or {}) do
        local z, brain = BanditZombie.Cache[id], light.brain
        if z and brain and z:isAlive() and z:getZ() == player:getZ() and not brain.hostile and not brain.hostileP
            and (C.IsOwnedBy(brain, player) or C.CanRecruitUnowned(brain)) then
            local dx, dy = z:getX() - px, z:getY() - py
            local d = dx * dx + dy * dy
            if d <= REACH and brain.npcUid then out[#out + 1] = { z = z, brain = brain, d = math.sqrt(d) - (dx * dir[1] + dy * dir[2]) * 0.8 } end
        end
    end
    table.sort(out, function(a, b) return a.d < b.d end)
    return out
end

local chosen = {} -- a quien pidio en la rueda, mientras se arma su menu

-- Con mando no hay "donde se hizo clic": es a quien pidio, o al que mira.
function LXLN.facing(player)
    local z = chosen[player:getPlayerNum()]
    if z then return z end
    local first = LXLN.near(player)[1]
    return first and first.z or nil
end

-- Donde esta en la pantalla: ahi se abre su menu.
function LXLN.spot(num, z)
    return isoToScreenX(num, z:getX(), z:getY(), z:getZ()), isoToScreenY(num, z:getX(), z:getY(), z:getZ()) - 60 / getCore():getZoom(num)
end

local function display(num, menu)
    if not menu then return end
    menu.origin = nil
    if menu.numOptions <= 1 then return menu:hideAndChildren() end
    menu:setVisible(true)
    if LXLN.hasPad(num) then
        menu.mouseOver = 1
        setJoypadFocus(num, menu)
    end
end

-- Su menu, como con clic derecho sobre esa persona.
function Wheel.meet(num, z)
    local x, y = LXLN.spot(num, z)
    chosen[num] = z
    local ok, menu = pcall(ISContextManager.getInstance().createWorldMenu, num, z, { z }, x, y, false)
    chosen[num] = nil
    if not ok then return LXLN.once("menu de un companiero", menu) end
    if menu and menu.lnpcRadial and LivingNPC.RadialMenu.Open(menu.lnpcRadial) then return end
    display(num, menu)
end

-- El menu de lo que tiene delante: cofres, camas, mesas de trabajo, la campana... lo que con mouse es clic derecho en el piso.
function Wheel.place(num)
    local player, list = getSpecificPlayer(num), {}
    local here = player:getCurrentSquare()
    if not here then return end
    local ahead = here:getAdjacentSquare(player:getDir())
    for _, square in ipairs({ ahead or here, here }) do
        local objects = square:getObjects()
        for i = 0, objects:size() - 1 do list[#list + 1] = objects:get(i) end
    end
    if #list == 0 then return end
    local s = ahead or here
    display(num, ISContextManager.getInstance().createWorldMenu(num, list[1], list, isoToScreenX(num, s:getX(), s:getY(), s:getZ()),
        isoToScreenY(num, s:getX(), s:getY(), s:getZ()), false))
end

-- =====================================================================
-- Paginas: cada renglon es { texto, textura, funcion, argumento }
-- =====================================================================

local FACE = "media/ui/LivingNPC/hud/profile-v1.png"
local function name(brain) return tostring(IndependentCrew.DisplayName(brain) or brain.name or "Living NPC") end

-- Los iconos del original abren sus menus al lado: aca, en el medio de la mitad de quien los pide.
local function beside(num)
    local left, top, w, h = LXLN.box(num)
    return setmetatable({ getX = function() return left + w * 0.3 + 240 end, getY = function() return top + h * 0.25 - 48 end }, { __index = LivingNPC.hud })
end

local function more(num)
    local C, player = IndependentCrew, getSpecificPlayer(num)
    local left, top, w, h = LXLN.box(num)
    local menu = LXLN.menu(left + w * 0.3, top + h * 0.25)
    if C.Interact then menu:addOption(C.T("UI_IC_Roster", "Crew roster"), player, C.Interact.Roster) end
    if C.NameTags then menu:addOption(C.T("UI_IC_ToggleTags", "Toggle crew name tags"), nil, C.NameTags.Toggle) end
    if LivingNPC.PlayerFamilyClient then LivingNPC.PlayerFamilyClient.AddManagementOptions(menu, player) end
    if C.DebugAmmo and C.DebugAmmo.AddMenu then C.DebugAmmo.AddMenu(menu) end
end

local pages = {}

local function picture(b) return b.lnpcTexture end
local function label(tip) return string.match(tip, "^(.-) / ") or tip end -- "Familia / Clic derecho: ...": solo el nombre

-- Lo mismo que los iconos de la izquierda, en su orden: lo que otro mod agregue ahi aparece solo.
local function icons(num, out)
    local root = LivingNPC.hud
    for i = 1, 3 do
        local row = i == 1 and root or i == 2 and root.productionRow or root.familyRow
        if row then
            out[#out + 1] = { string.gsub(label(row.lnpcBaseTooltip), "^LNPC: ", ""), picture(row), function() row.onclick(beside(num), row) end }
            for _, b in ipairs(row.flyout) do
                if not b.lnpcUnavailable then out[#out + 1] = { label(b.tooltip), picture(b), function() b.onclick(beside(num), b) end } end
            end
        end
    end
end

function pages.root(num)
    local out, near = {}, LXLN.near(getSpecificPlayer(num))
    if near[1] then out[1] = { name(near[1].brain), getTexture(FACE), Wheel.meet, near[1].z } end
    if near[2] then out[2] = { getText("UI_LXLN_others"), getTexture(FACE), Wheel.open, "near" } end
    icons(num, out)
    out[#out + 1] = { getText("UI_LXLN_place"), nil, Wheel.place }
    out[#out + 1] = { getText("UI_LXLN_more"), nil, more }
    return out
end

function pages.near(num)
    local out = {}
    for i, who in ipairs(LXLN.near(getSpecificPlayer(num))) do
        if i > 8 then break end
        out[i] = { name(who.brain), getTexture(FACE), Wheel.meet, who.z }
    end
    return out
end

local function pick(slice, num)
    local ok, err, trace = pcall(LXLN.as, num, slice[3], num, slice[4])
    if not ok then LXLN.once("la rueda, " .. slice[1], tostring(err) .. "\n" .. tostring(trace)) end
end

function Wheel.open(num, page)
    local player, menu = getSpecificPlayer(num), getPlayerRadialMenu(num)
    if not player or player:isDead() or not menu or not LivingNPC.hud then return end
    menu:clear()
    for _, slice in ipairs(LXLN.as(num, pages[page or "root"], num)) do
        menu:addSlice(slice[1], slice[2], pick, slice, num)
    end
    if page and page ~= "root" then
        menu:addSlice(getText("IGUI_Emote_Back"), ISEmoteRadialMenu.icons and ISEmoteRadialMenu.icons["back"], Wheel.open, num, "root")
    end
    menu:center()
    menu:addToUIManager()
    if LXLN.hasPad(num) then
        menu:setHideWhenButtonReleased(Joypad.DPadDown)
        setJoypadFocus(num, menu)
        player:setJoypadIgnoreAimUntilCentered(true)
    end
end

-- Su lugar en la rueda de gestos del juego.
local fillMenu = ISEmoteRadialMenu.fillMenu
function ISEmoteRadialMenu:fillMenu(submenu)
    fillMenu(self, submenu)
    if submenu or not LivingNPC or not LivingNPC.hud then return end
    getPlayerRadialMenu(self.playerNum):addSlice("Living NPC", getTexture(FACE), Wheel.open, self.playerNum)
end
