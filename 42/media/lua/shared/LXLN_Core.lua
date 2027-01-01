--[[
    LX_SPLITSCREEN_GAMEPAD_Living_NPC - nucleo (global LXLN)

    Los archivos con nombre de Living NPC que trae este mod leen el ORIGINAL instalado, le aplican reemplazos literales
    verificados y lo ejecutan en memoria (LXLN_Patch). Nada del autor se redistribuye ni se pisa en disco.

    El original pregunta "quien juega" con getSpecificPlayer(0). Aca esa pregunta es LXLN.P():
      - el jugador 1, como siempre;
      - salvo dentro de LXLN.as(num, ...), donde es ese jugador: su ventana, su menu, sus carteles, su mando.
]]

LXLN = LXLN or {}

require("LXLN_Patch").install(LXLN, require("LXLN_Target"), "LoadPatched")

local MOST = 3 -- numeros de jugador: 0 a 3

-- =====================================================================
-- Quien es quien
-- =====================================================================

local actor = nil -- numero del jugador en cuyo nombre corre algo ahora; nil es "nadie en especial", o sea el jugador 1

-- El puntero que mueve el mando de cada uno: { x, y, down, ctrl, path }. LXLN.pointer es el de quien corre ahora, o nil si usa
-- el mouse: mientras esta puesto, para las ventanas "el mouse" es ese puntero (LXLN_Windows).
LXLN.cursors = {}
LXLN.pointer = nil

function LXLN.hasPad(num)
    num = num or actor or 0
    return JoypadState ~= nil and JoypadState.players ~= nil and JoypadState.players[num + 1] ~= nil
end

function LXLN.cursor(num)
    local c = LXLN.cursors[num]
    if not c then
        local l, t, w, h = LXLN.box(num)
        c = { num = num, x = l + w / 2, y = t + h / 2, path = {}, list = {} }
        LXLN.cursors[num] = c
    end
    return c
end

local function pointing(num)
    if num == nil or num == 0 and not LXLN.hasPad(0) then return nil end
    return LXLN.cursor(num)
end

function LXLN.num() return actor or 0 end
function LXLN.P() return getSpecificPlayer and getSpecificPlayer(actor or 0) or nil end

-- Para lo que empieza y termina en llamadas distintas (dibujar una ventana). Lo demas va con LXLN.as.
function LXLN.enter(num) actor, LXLN.pointer = num, pointing(num) end
function LXLN.leave() actor, LXLN.pointer = nil, nil end

local function back(before, pointer, ok, ...)
    actor, LXLN.pointer = before, pointer
    if not ok then
        local message, trace = ...
        error(tostring(message) .. (trace and "\n" .. tostring(trace) or ""), 0)
    end
    return ...
end

-- Corre fn(...) como si jugara ese jugador.
function LXLN.as(num, fn, ...)
    local before, pointer = actor, LXLN.pointer
    actor, LXLN.pointer = num, pointing(num)
    return back(before, pointer, pcall(fn, ...))
end

-- fn recordara quien la pidio aunque la llamen mucho despues.
function LXLN.bind(fn)
    local num = actor
    if fn == nil or num == nil then return fn end
    return function(...) return LXLN.as(num, fn, ...) end
end

function LXLN.people()
    local list = {}
    if not getSpecificPlayer then return list end
    for num = 0, MOST do
        local p = getSpecificPlayer(num)
        if p then list[#list + 1] = p end
    end
    return list
end

-- fn(p, num) una vez por jugador de esta maquina, cada vez en su nombre.
function LXLN.everyone(fn)
    for _, p in ipairs(LXLN.people()) do
        local num = p:getPlayerNum()
        LXLN.as(num, fn, p, num)
    end
end

function LXLN.split() return getNumActivePlayers ~= nil and getNumActivePlayers() > 1 end

-- El jugador de esta maquina que se llama asi, o nil.
function LXLN.Owner(name)
    if name == nil or not getSpecificPlayer then return nil end
    for num = 0, MOST do
        local p = getSpecificPlayer(num)
        if p and p:getUsername() == name then return p end
    end
    return nil
end

-- El companiero (su cerebro) es de alguien de esta maquina.
function LXLN.OwnedByUs(brain) return brain ~= nil and LXLN.Owner(brain.masterName) ~= nil end

-- En nombre del duenio, si es de aca; si no, como estaba.
function LXLN.asOwner(name, fn, ...)
    local p = LXLN.Owner(name)
    if not p then return fn(...) end
    return LXLN.as(p:getPlayerNum(), fn, ...)
end

-- Una persona de esta maquina (no un NPC ni alguien conectado por red).
function LXLN.isLocal(z)
    if z == nil or not instanceof(z, "IsoPlayer") then return false end
    return getSpecificPlayer(z:getPlayerNum()) == z
end

function LXLN.nearest(x, y, z)
    local best, near = nil, math.huge
    for _, p in ipairs(LXLN.people()) do
        local d = (p:getX() - x) ^ 2 + (p:getY() - y) ^ 2 + (z and math.floor(p:getZ()) ~= math.floor(z) and 400 or 0)
        if d < near then best, near = p, d end
    end
    return best
end

-- El original llama "player:0" al jugador en las cuentas de medicina.
local IDS = { [0] = "player:0", "player:1", "player:2", "player:3" }
function LXLN.PA(z)
    if z ~= nil and LXLN.isLocal(z) then return IDS[z:getPlayerNum()] end
    return IDS[actor or 0]
end
function LXLN.isPA(id) return id ~= nil and (id == IDS[0] or id == IDS[1] or id == IDS[2] or id == IDS[3]) end
function LXLN.ofPA(id) -- el jugador de ese nombre
    for num = 0, MOST do if IDS[num] == id then return getSpecificPlayer(num) end end
    return nil
end

-- Un jugador distinto cada vez que se pregunta por eso.
local turns = {}
function LXLN.turn(name)
    local list = LXLN.people()
    if #list == 0 then return nil end
    turns[name] = (turns[name] or 0) % #list + 1
    return list[turns[name]]
end

-- Lo que un sistema del original guarda en una sola variable, aca es una por jugador.
local memories = {}
function LXLN.memory(name)
    local key = name .. (actor or 0)
    local m = memories[key]
    if not m then
        m = {}
        memories[key] = m
    end
    return m
end

-- tbl[key] pasa a ser uno por jugador: la ventana abierta de cada uno. Todo lo demas de tbl sigue igual.
function LXLN.PerPlayer(tbl, key)
    local mine, parent = {}, getmetatable(tbl)
    local up = parent and parent.__index or nil
    if tbl.lxPerPlayer then
        tbl.lxPerPlayer[key] = mine
        mine[0] = rawget(tbl, key)
        tbl[key] = nil
        return tbl
    end
    mine[0] = rawget(tbl, key)
    rawset(tbl, key, nil)
    local keys = { [key] = mine }
    rawset(tbl, "lxPerPlayer", keys)
    setmetatable(tbl, {
        __index = function(t, k)
            local own = keys[k]
            if own then return own[actor or 0] end
            if up == nil then return nil end
            local v
            if type(up) == "function" then v = up(t, k) else v = up[k] end
            if type(v) == "function" then rawset(t, k, v) end -- lo heredado se busca una sola vez
            return v
        end,
        __newindex = function(t, k, v)
            local own = keys[k]
            if own then own[actor or 0] = v else rawset(t, k, v) end
        end,
    })
    return tbl
end

-- =====================================================================
-- Que pantalla tiene cada uno
-- =====================================================================

local left, top, drawing = 0, 0, false -- borde de la mitad en la que se dibujan carteles ahora

-- left, top, ancho, alto. Con un solo jugador, la pantalla entera: las mismas cuentas del original.
function LXLN.box(num)
    num = num or actor or 0
    if not LXLN.split() then return 0, 0, getCore():getScreenWidth(), getCore():getScreenHeight() end
    return getPlayerScreenLeft(num), getPlayerScreenTop(num), getPlayerScreenWidth(num), getPlayerScreenHeight(num)
end

function LXLN.SW()
    if not LXLN.split() then return getCore():getScreenWidth() end
    return getPlayerScreenWidth(actor or 0)
end
function LXLN.SH()
    if not LXLN.split() then return getCore():getScreenHeight() end
    return getPlayerScreenHeight(actor or 0)
end

-- Para las medidas de una ventana: por debajo de esto las del original se desarman. Si no entra en la mitad, se recorta y se
-- corre siguiendo al puntero (LXLN_Windows).
LXLN.LEAST_W, LXLN.LEAST_H = 640, 720
function LXLN.WW() return LXLN.split() and math.max(LXLN.LEAST_W, LXLN.SW()) or LXLN.SW() end
function LXLN.WH() return LXLN.split() and math.max(LXLN.LEAST_H, LXLN.SH()) or LXLN.SH() end

-- Un lugar del mundo en la pantalla de quien mira, contado desde el borde de lo que se esta dibujando.
function LXLN.sx(x, y, z) return isoToScreenX(actor or 0, x, y, z) - left end
function LXLN.sy(x, y, z) return isoToScreenY(actor or 0, x, y, z) - top end
function LXLN.zoom() return getCore():getZoom(actor or 0) end
function LXLN.seen(square) return square:isCanSee(actor or 0) end

function LXLN.MX() return LXLN.pointer and LXLN.pointer.x or getMouseX() end
function LXLN.MY() return LXLN.pointer and LXLN.pointer.y or getMouseY() end
-- Con el mando, Y es "clic con Ctrl": suma o saca de lo elegido.
function LXLN.ctrl()
    if LXLN.pointer then return LXLN.pointer.ctrl == true end
    return isCtrlKeyDown()
end

-- =====================================================================
-- Carteles sobre el mundo: una vez por jugador, en su mitad
-- =====================================================================

-- El recorte corta el dibujo en pedazos para la placa, y casi siempre no hay nada que mostrar: se pone con el primer trazo.
local waiting = nil
local STROKES = { "drawRect", "drawRectBorder", "drawTextureScaled", "drawText", "drawTextCentre", "drawTextRight", "drawTextZoomed",
    "drawLine2", "drawTextureAllPoint", "drawTexture", "drawRectStatic", "drawTextureScaledAspect", "drawTextureScaledUniform", "drawRectBorderStatic" }

local function clip(ui)
    if not ui.lxStrokes then
        ui.lxStrokes = true
        for _, name in ipairs(STROKES) do
            local stroke = ui[name]
            if stroke then
                ui[name] = function(self, ...)
                    if waiting == self then
                        waiting = nil
                        self:setStencilRect(0, 0, self.width, self.height)
                    end
                    return stroke(self, ...)
                end
            end
        end
    end
    waiting = ui
end

local told = {}
function LXLN.once(key, text)
    if told[key] then return end
    told[key] = true
    LXLN.log(key .. ": " .. tostring(text))
end

function LXLN.each(ui, draw)
    if not LXLN.split() then return draw(ui) end
    local x, y, width, height = ui.x, ui.y, ui.width, ui.height
    for num = 0, MOST do
        local p = getSpecificPlayer(num)
        if p and not p:isDead() then
            local w, h
            left, top, w, h = LXLN.box(num)
            drawing = true
            ui:setX(left)
            ui:setY(top)
            ui.width, ui.height = w, h
            clip(ui)
            local ok, err = pcall(LXLN.as, num, draw, ui)
            if waiting == ui then waiting = nil else ui:clearStencilRect() end
            if not ok then LXLN.once("cartel del jugador " .. (num + 1), err) end
        end
    end
    left, top, drawing = 0, 0, false
    ui:setX(x)
    ui:setY(y)
    ui.width, ui.height = width, height
end

function LXLN.drawingHalf() return drawing end

-- =====================================================================
-- Acciones con tiempo: el juego las corre sin decir de quien son
-- =====================================================================

local STEPS = { "isValid", "isValidStart", "waitToStart", "start", "update", "stop", "perform", "complete", "forceStop", "forceComplete",
    "animEvent", "create", "serverStart", "serverStop" }

function LXLN.action(o)
    local who = o.character or o.player
    local num = who and LXLN.isLocal(who) and who:getPlayerNum() or 0
    if num == 0 then return o end
    for _, name in ipairs(STEPS) do
        local step = o[name]
        if type(step) == "function" then
            o[name] = function(self, ...) return LXLN.as(num, step, self, ...) end
        end
    end
    return o
end

require "LXLN_Rhythm"
