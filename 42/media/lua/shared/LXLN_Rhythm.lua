--[[
    LX_SPLITSCREEN_GAMEPAD_Living_NPC - a que ritmo corre cada cosa.

    El original engancha 140 funciones a OnTick y 44 a OnZombieUpdate. Las primeras hacen su trabajo cada uno o dos segundos,
    pero todas en el mismo cuadro; las segundas corren para cada zombi del mapa, y solo les importan los que son companieros.
    Aca hay un enganche para cada cosa: reparte las primeras y no molesta a los zombis comunes con las segundas.
]]

LXLN = LXLN or {}

-- =====================================================================
-- Cada cuadro
-- =====================================================================

local STEP, CYCLE = 37, 1000 -- ms entre la primera vez de una tarea y la de la siguiente, y en cuanto entra la vuelta
local ticks, files, at, tick = {}, {}, 0, 0
local began, ready = nil, false
local starts = {}

local function walk()
    while at < #ticks do
        at = at + 1
        ticks[at](tick)
    end
end

-- Mientras arranca: cada tarea empieza un poco despues que la anterior, y desde ahi cada una lleva su propio reloj.
local function warm()
    local age = getTimestampMs() - began
    while at < #ticks do
        at = at + 1
        if age >= starts[at] then ticks[at](tick) end
    end
    if age > CYCLE then ready = true end
end

function LXLN.onTick(file, fn)
    local i = #ticks + 1
    ticks[i], files[i], starts[i] = fn, file, (i * STEP) % CYCLE
end

local function beat(n)
    if LXLN.leave then LXLN.leave() end
    at, tick = 0, n
    if not began or getTimestampMs() < began then began = getTimestampMs() end
    repeat
        local ok, err, trace = pcall(ready and walk or warm)
        if not ok then LXLN.once("tarea de " .. tostring(files[at]), tostring(err) .. "\n" .. tostring(trace)) end
    until at >= #ticks
end

-- =====================================================================
-- Cada zombi
-- =====================================================================

-- Estas miran a zombis que no son companieros.
local WILD = { LivingNPCSpecialExperienceServer = true }
local FIRST, AFTER = 5, 90 -- las primeras llamadas pasan todas; un zombi que dejo de ser companiero sigue pasando un rato

local all, allFiles, wild, wildFiles = {}, {}, {}, {}
local known, calls, filter = {}, 0, nil
local list, names, here, zombie = nil, nil, 0, nil

local function visit()
    while here < #list do
        here = here + 1
        list[here](zombie)
    end
end

local function onZombie(z)
    if calls < FIRST then
        calls = calls + 1
        if calls == FIRST then filter = not isClient() and not isServer() end -- en red pasan todos, como en el original
    end
    list, names = all, allFiles
    if filter then
        local md = z:hasModData() and z:getModData() or nil
        if md and (md.brain ~= nil or md.lnpcReloadUID ~= nil) then
            known[z] = AFTER
        else
            local left = known[z]
            if left == nil then
                list, names = wild, wildFiles
            elseif left <= 1 then
                known[z] = nil
            else
                known[z] = left - 1
            end
        end
    end
    here, zombie = 0, z
    while here < #list do
        local ok, err, trace = pcall(visit)
        if not ok then LXLN.once("zombi en " .. tostring(names[here]), tostring(err) .. "\n" .. tostring(trace)) end
    end
end

function LXLN.onZombie(file, fn)
    all[#all + 1], allFiles[#allFiles + 1] = fn, file
    if WILD[file] then wild[#wild + 1], wildFiles[#wildFiles + 1] = fn, file end
end

local function drop(fns, from, fn)
    for i = #fns, 1, -1 do
        if fns[i] == fn then
            table.remove(fns, i)
            table.remove(from, i)
        end
    end
end

function LXLN.offZombie(fn)
    if fn == nil then return end
    drop(all, allFiles, fn)
    drop(wild, wildFiles, fn)
    Events.OnZombieUpdate.Remove(fn)
end

function LXLN.tasks() return ticks, files, all, allFiles end

Events.OnTick.Add(beat)
Events.OnZombieUpdate.Add(onZombie)

-- =====================================================================
-- Menus: el juego dice de quien es, el original no siempre lo mira
-- =====================================================================

-- fn(num, menu, ...) corre en nombre del jugador que abrio el menu.
function LXLN.onMenu(event, fn)
    Events[event].Add(function(num, ...)
        if type(num) ~= "number" then return fn(num, ...) end
        return LXLN.as(num, fn, num, ...)
    end)
end
