--[[
    LX_SPLITSCREEN_GAMEPAD_Living_NPC - manejar las ventanas con el mando.

    Las ventanas del original se hicieron para el mouse: botones, listas, listas desplegables, figuras para tocar, cosas para
    arrastrar. Aca cada jugador con mando tiene un puntero que salta de una cosa a la otra con la cruceta, o va a cualquier lado
    con el stick derecho, y hace clic de verdad. Asi anda todo lo del original sin rehacer ninguna ventana.

      cruceta        ir a lo que sigue            A   clic (apretado, arrastrar)
      stick derecho  puntero libre                B   volver o cerrar
      gatillos       subir y bajar la lista       X   clic derecho
      LB y RB        solapa anterior y siguiente  Y   clic con Ctrl (elegir varios)
]]

require "LXLN_Core"
require "LXLN_Windows"
require "ISUI/Gamepad/JoyPadSetup"
require "ISUI/ISOnScreenKeyboard"
require "ISUI/ISComboBox"

local Pad = {}
LXLN.Pad = Pad

local DEAD, FAST, WHEEL = 0.25, 1150, 90 -- zona muerta del stick, pixeles por segundo, ms entre pasos del gatillo

-- Las ventanas abiertas de cada uno, de la primera a la ultima.
local stacks = { [0] = {}, {}, {}, {} }

-- setJoypadFocus escribe el nombre de la ventana, y algunas del original guardan en "name" un campo de texto: sin esto el juego
-- da vueltas entre la ventana y su campo hasta reventar.
local function plainName(self) return tostring(self.Type) end

local function data(num) return JoypadState.players[num + 1] end

local function call(what, fn, ...)
    local ok, err, trace = pcall(fn, ...)
    if not ok then LXLN.once("mando, " .. what, tostring(err) .. "\n" .. tostring(trace)) end
    return ok and err or nil
end

-- =====================================================================
-- Que hay en una ventana
-- =====================================================================

-- De que clase del juego es.
local function isa(el, class)
    local m = getmetatable(el)
    while m do
        if m == class then return true end
        m = getmetatable(m)
    end
    return false
end

-- Lo que tiene adentro, de lo de arriba a lo de abajo.
local function inside(el)
    local list, controls = {}, el.javaObject:getControls()
    for i = controls:size() - 1, 0, -1 do
        local child = controls:get(i):getTable()
        if child and child.javaObject and child:isVisible() then list[#list + 1] = child end
    end
    return list
end

local function covers(el, x, y)
    local ax, ay = el:getAbsoluteX(), el:getAbsoluteY()
    return x >= ax and y >= ay and x < ax + el:getWidth() and y < ay + el:getHeight()
end

-- La ventana, lo que tiene bajo el puntero, lo que eso tiene bajo el puntero...
local function trace(win, x, y)
    local list, path, el = {}, {}, win
    while el do
        list[#list + 1] = el
        path[el] = true
        local below = nil
        for _, child in ipairs(inside(el)) do
            if covers(child, x, y) then
                below = child
                break
            end
        end
        el = below
    end
    return list, path
end

local function find(list, class)
    for i = #list, 1, -1 do if isa(list[i], class) then return list[i] end end
    return nil
end

-- Zonas que el original dibuja y toca a mano: en que campo las guarda y cuando valen.
local function medical(el) return el.section == "lnpcmedical" or el.tab == "health" or el.medQuick ~= nil end
local function gear(el) return el.section == "gear" end
local ZONES = {
    { "_hits" }, { "hits" }, { "careHits" }, { "medHits", medical }, { "medBodyHits", medical },
    { "lnpcEquipmentHits", gear }, { "lnpcWeaponHits", gear },
}

-- Los lugares a los que puede saltar la cruceta: { x, y (centro), l, t, r, b, el, row }.
function Pad.targets(win)
    local out = {}

    local function add(el, clip, x, y, w, h, row)
        local l, t, r, b = math.max(x, clip[1]), math.max(y, clip[2]), math.min(x + w, clip[3]), math.min(y + h, clip[4])
        if r - l < math.min(6, w) or b - t < math.min(h, 24) * 0.5 then return end
        out[#out + 1] = { x = (l + r) / 2, y = (t + b) / 2, l = l, t = t, r = r, b = b, el = el, row = row }
    end

    local function rows(el, clip, ax, ay)
        local wide = el.width - (el.vscroll and el.vscroll:isVisible() and el:getScrollHeight() > el.height and el.vscroll.width or 0)
        local cell = type(el.cell) == "number" and el.cell or el.lnpcCell
        local y = ay + el:getYScroll()
        for i, item in ipairs(el.items) do
            local h = item.height or el.itemheight
            if y + h > clip[2] and y < clip[4] then
                if cell then
                    for c = 0, math.max(0, math.floor(wide / cell) - 1) do add(el, clip, ax + 4 + c * cell, y, cell, h, i) end
                else
                    add(el, clip, ax, y, wide, h, i)
                end
            end
            y = y + h
        end
    end

    local function visit(el, clip)
        local ax, ay = el:getAbsoluteX(), el:getAbsoluteY()
        local own = { math.max(clip[1], ax), math.max(clip[2], ay), math.min(clip[3], ax + el:getWidth()), math.min(clip[4], ay + el:getHeight()) }
        if own[3] <= own[1] or own[4] <= own[2] then return end
        if el.lxnTargets then
            el:lxnTargets(function(x, y, w, h) add(el, own, ax + x, ay + y, w, h) end)
        end
        for _, zone in ipairs(ZONES) do
            local list = el[zone[1]]
            if type(list) == "table" and (not zone[2] or zone[2](el)) then
                for _, h in ipairs(list) do
                    if type(h) == "table" and h.x and h.w and h.h then add(el, own, ax + h.x, ay + h.y, h.w, h.h) end
                end
            end
        end
        if isa(el, ISButton) or isa(el, ISTextEntryBox) or isa(el, ISComboBox) or isa(el, ISSliderPanel) then
            return add(el, own, ax, ay, el:getWidth(), el:getHeight())
        end
        if isa(el, ISTickBox) then
            local step = el.itemHgt + 10
            for i = 1, #el.options do add(el, own, ax, ay + (i - 1) * step, math.min(el:getWidth(), 220), el.itemHgt, i) end
            return
        end
        if isa(el, ISScrollingListBox) then return rows(el, own, ax, ay) end
        for _, child in ipairs(inside(el)) do visit(child, own) end
    end

    local x, y = win:getAbsoluteX(), win:getAbsoluteY()
    visit(win, { x, y, x + win:getWidth(), y + win:getHeight() })
    return out
end

-- =====================================================================
-- El puntero
-- =====================================================================

-- Lo que el mouse haria al moverse: avisar a lo que queda debajo y a lo que deja de estarlo.
local function touch(q, dx, dy)
    local list, path = trace(q.win, q.x, q.y)
    local before = q.list
    q.list, q.path = list, path
    q.acting = true
    for _, el in ipairs(list) do
        if el.onMouseMove then call("mover", el.onMouseMove, el, dx, dy) end
    end
    for _, el in ipairs(before) do
        if not path[el] and el.onMouseMoveOutside then call("salir", el.onMouseMoveOutside, el, dx, dy) end
    end
    if q.down then
        for _, el in ipairs(q.held) do
            if not path[el] and not (before[1] and q.was and q.was[el]) and el.onMouseMoveOutside then
                call("arrastrar", el.onMouseMoveOutside, el, dx, dy)
            end
        end
    end
    q.acting = nil
end

local function move(q, x, y)
    local ox, oy, win = q.x, q.y, q.win
    local dx, dy = LXLN.reveal(win, q.num, x, y)
    x, y = x + dx, y + dy
    local left, top, w, h = LXLN.box(q.num)
    local wx, wy = win:getAbsoluteX(), win:getAbsoluteY()
    q.x = math.max(math.max(left, wx) + 1, math.min(x, math.min(left + w, wx + win:getWidth()) - 2))
    q.y = math.max(math.max(top, wy) + 1, math.min(y, math.min(top + h, wy + win:getHeight()) - 2))
    touch(q, q.x - ox, q.y - oy)
end

local function wheel(q, by)
    q.acting = true
    for i = #q.list, 1, -1 do
        local el = q.list[i]
        if el.onMouseWheel and call("rueda", el.onMouseWheel, el, by) then break end
    end
    q.acting = nil
end

local STEPS = { up = { 0, -1 }, down = { 0, 1 }, left = { -1, 0 }, right = { 1, 0 } }

-- Dentro de una lista la cruceta va renglon por renglon, y la lista se corre sola.
local function stepInList(q, by)
    local list = find(q.list, ISScrollingListBox)
    if not list or #list.items == 0 then return false end
    local row = list:rowAt(list:getWidth() / 2, q.y - list:getAbsoluteY() - list:getYScroll())
    local goal = row + by
    if row < 1 or goal < 1 or goal > #list.items then return false end
    list:ensureVisible(goal)
    local y = list:topOfItem(goal)
    move(q, q.x, list:getAbsoluteY() + list:getYScroll() + y + (list.items[goal].height or list.itemheight) / 2)
    return true
end

local function go(q, way)
    local combo = q.combo
    if combo then
        if way == "up" then combo.popup:onJoypadDirUp(data(q.num)) elseif way == "down" then combo.popup:onJoypadDirDown(data(q.num)) end
        return
    end
    local dx, dy = STEPS[way][1], STEPS[way][2]
    if dx ~= 0 then
        local slider = find(q.list, ISSliderPanel)
        if slider then return slider[dx > 0 and "onJoypadDirRight" or "onJoypadDirLeft"](slider, data(q.num)) end
    elseif stepInList(q, dy) then
        return
    end
    local best, cost = nil, math.huge
    for _, t in ipairs(Pad.targets(q.win)) do
        local here = q.x >= t.l and q.x <= t.r and q.y >= t.t and q.y <= t.b
        local ahead = dx ~= 0 and (t.x - q.x) * dx or (t.y - q.y) * dy
        if not here and ahead > 3 then
            local aside
            if dx ~= 0 then
                aside = math.max(0, t.t - q.y, q.y - t.b)
            else
                aside = math.max(0, t.l - q.x, q.x - t.r)
            end
            local c = ahead + aside * 2.5
            if c < cost then best, cost = t, c end
        end
    end
    if best then
        local x = dx == 0 and best.r - best.l > 260 and math.max(best.l + 20, math.min(q.x, best.r - 20)) or best.x
        return move(q, x, best.y)
    end
    if dy ~= 0 then wheel(q, dy) end
end

-- Lo primero que conviene tener a mano: lo que esta mas cerca del centro arriba, sin contar los botones de la barra de titulo.
local function first(q)
    local win, best, cost = q.win, nil, math.huge
    local bar = win.titleBarHeight and win:getAbsoluteY() + win:titleBarHeight() or win:getAbsoluteY()
    for _, t in ipairs(Pad.targets(win)) do
        local c = (t.y - win:getAbsoluteY()) * 2 + math.abs(t.x - win:getAbsoluteX() - win:getWidth() / 2) + (t.y < bar and 5000 or 0)
        if c < cost then best, cost = t, c end
    end
    if best then return move(q, best.x, best.y) end
    move(q, win:getAbsoluteX() + win:getWidth() / 2, win:getAbsoluteY() + win:getHeight() / 2)
end

-- =====================================================================
-- Listas desplegables
-- =====================================================================

-- El juego tiene una sola lista para todos, que se queda con el mouse: cada uno con mando usa la suya.
local popups = {}
local function popup(num, combo)
    local p = popups[num]
    if not p then
        p = ISComboBoxPopup:new(0, 0, 100, 50)
        p:initialise()
        p:instantiate()
        p:setAlwaysOnTop(true)
        p.drawBorder = true
        if num > 0 then p.javaObject:setMaxDrawHeight(0) end
        popups[num] = p
    end
    p:setFont(combo.font, 4)
    return p
end

local function unroll(q, combo)
    if combo.disabled or #combo.options == 0 then return end
    combo.popup = popup(q.num, combo)
    combo.joypadFocused = true
    local outside = combo.onMouseDownOutside
    combo.onMouseDownOutside = function(self, ...) if not q.combo then return outside(self, ...) end end
    combo:forceClick()
    if not combo.expanded then return end
    q.combo = combo
    local _, top, _, h = LXLN.box(q.num)
    local p = combo.popup
    if p:getY() + p:getHeight() > top + h then p:setY(math.max(top, combo:getAbsoluteY() - p:getHeight())) end
end

local function roll(q, accept)
    local combo = q.combo
    q.combo = nil
    combo.onMouseDownOutside = nil
    if accept then
        combo:forceClick()
    else
        combo.expanded = false
        combo:hidePopup()
    end
    combo.joypadFocused = false
end

-- =====================================================================
-- Escribir: el teclado en pantalla del juego, en la mitad de quien escribe
-- =====================================================================

-- Es mas ancho que media pantalla de 1280: se le angostan las teclas mientras se usa.
local function squeeze(osk, width)
    local k, was = width / osk.width, {}
    if k >= 1 then return was end
    local function narrow(element)
        local x, w = element:getX(), element:getWidth()
        was[#was + 1] = { element, x, w }
        element:setX(math.floor(x * k))
        element:setWidth(math.floor(w * k))
    end
    for _, key in pairs(osk.keyPanel:getChildren()) do narrow(key) end
    narrow(osk.keyPanel)
    narrow(osk.entry)
    narrow(osk)
    return was
end

local OWN = { "accept", "hide", "setX", "setY" }

local function write(q, entry)
    local joypad = data(q.num)
    if not entry:isEditable() or OnScreenKeyboard.IsVisible() then return end
    local osk = OnScreenKeyboard.Show(q.num, entry, joypad)
    local left, top, w, h = LXLN.box(q.num)
    local keys = squeeze(osk, w - 8)
    local sent = false
    osk.accept = function(o)
        sent = true
        LXLN.as(q.num, ISOnScreenKeyboard.accept, o)
    end
    osk.hide = function(o)
        ISOnScreenKeyboard.hide(o)
        for _, name in ipairs(OWN) do osk[name] = nil end
        for _, k in ipairs(keys) do
            k[1]:setX(k[2])
            k[1]:setWidth(k[3])
        end
        entry:unfocus()
        if q.win then joypad.focus = q.win end
        if sent and entry.onCommandEntered and entry.onCommandEntered ~= ISTextEntryBox.onCommandEntered then
            LXLN.as(q.num, entry.onCommandEntered, entry)
        end
    end
    local full = getCore():getScreenHeight()
    osk.setX = function(o) ISUIElement.setX(o, left + math.max(0, (w - o.width) / 2)) end
    osk.setY = function(o, y) ISUIElement.setY(o, y - full + top + h) end
    osk:setX(0)
    osk.prevFocus = q.win
    joypad.focus = osk
end

-- =====================================================================
-- Solapas
-- =====================================================================

local TABS = { "tabButtons", "childTabs", "babyTabs", "tabs", "nav" }

local function tabs(win)
    local function look(el, deep)
        for _, field in ipairs(TABS) do
            local map, list = el[field], {}
            if type(map) == "table" then
                for id, b in pairs(map) do
                    if type(b) == "table" and b.javaObject and isa(b, ISButton) and b:isReallyVisible() then list[#list + 1] = { id = id, b = b } end
                end
            end
            if #list > 1 then
                table.sort(list, function(a, c)
                    local ay, cy = a.b:getAbsoluteY(), c.b:getAbsoluteY()
                    if math.abs(ay - cy) > 6 then return ay < cy end
                    return a.b:getAbsoluteX() < c.b:getAbsoluteX()
                end)
                return list, el
            end
        end
        if deep > 0 then
            for _, child in ipairs(inside(el)) do
                local list, who = look(child, deep - 1)
                if list then return list, who end
            end
        end
        return nil
    end
    return look(win, 2)
end

local function turn(q, by)
    local list, who = tabs(q.win)
    if not list then return wheel(q, by * 4) end
    local now = who.section or who.tab or who.page or who.mode
    local at = nil
    for i, t in ipairs(list) do if t.id == now then at = i end end
    if not at then
        for i, t in ipairs(list) do if t.b == who.lxTab then at = i end end
    end
    local goal = list[((at or (by > 0 and 0 or 1)) - 1 + by) % #list + 1]
    who.lxTab = goal.b
    if goal.b.enable == false or not goal.b.onclick then return end
    goal.b:forceClick()
    if q.win and goal.b:isReallyVisible() then
        move(q, goal.b:getAbsoluteX() + goal.b:getWidth() / 2, goal.b:getAbsoluteY() + goal.b:getHeight() / 2)
    end
end

-- =====================================================================
-- Botones
-- =====================================================================

local function at(q) return q.x - q.win:getAbsoluteX(), q.y - q.win:getAbsoluteY() end

-- Mientras es "de la otra mitad" la ventana no ve el mouse, pero a este puntero si.
local function acting(q, fn)
    local win = q.win
    q.acting = true
    win.javaObject:clearMaxDrawHeight()
    call("clic", fn, win)
    if q.num > 0 and win.javaObject then win.javaObject:setMaxDrawHeight(0) end
    q.acting = nil
end

local function press(q, ctrl)
    touch(q, 0, 0)
    local entry = find(q.list, ISTextEntryBox)
    if entry then return write(q, entry) end
    local combo = find(q.list, ISComboBox)
    if combo then return unroll(q, combo) end
    q.down, q.ctrl, q.held = true, ctrl, q.list
    acting(q, function(win) win.javaObject:onMouseDown(at(q)) end)
end

local function release(q)
    if not q.down then return end
    if q.win then acting(q, function(win) win.javaObject:onMouseUp(at(q)) end) end
    q.down, q.ctrl, q.held = false, nil, nil
end

local function rightClick(q)
    touch(q, 0, 0)
    acting(q, function(win) win.javaObject:onRightMouseDown(at(q)) end)
    if q.win then acting(q, function(win) win.javaObject:onRightMouseUp(at(q)) end) end
end

-- Cerrar, como lo haria Escape o la X de la ventana.
local function dismiss(win)
    if win.lxnBack then return win:lxnBack() end
    if win.isKeyConsumed and win.onKeyRelease and win:isKeyConsumed(Keyboard.KEY_ESCAPE) then return win:onKeyRelease(Keyboard.KEY_ESCAPE) end
    if win.no then return win.no:forceClick() end
    if win.ok and not win.yes and win.destroy then return win.ok:forceClick() end
    if win.close then return win:close() end
    win:setVisible(false)
    win:removeFromUIManager()
end

local function button(q, b)
    if q.combo then
        if b == Joypad.AButton then roll(q, true) elseif b == Joypad.BButton then roll(q, false) end
        return
    end
    if b == Joypad.AButton then
        press(q)
    elseif b == Joypad.YButton then
        press(q, true)
        release(q)
    elseif b == Joypad.XButton then
        rightClick(q)
    elseif b == Joypad.BButton then
        dismiss(q.win)
    elseif b == Joypad.LBumper then
        turn(q, -1)
    elseif b == Joypad.RBumper then
        turn(q, 1)
    end
end

-- =====================================================================
-- Tomar y devolver el mando
-- =====================================================================

local function alive(win) return win.lxShown and win:isReallyVisible() end

-- Una ventana escondida un rato (mientras se cura a alguien) sigue siendo suya; una que se cerro, no.
local function clean(stack)
    for i = #stack, 1, -1 do if not stack[i].lxShown then table.remove(stack, i) end end
end

-- La ventana del original que ese jugador tiene adelante.
function Pad.top(num)
    local stack = stacks[num]
    for i = #stack, 1, -1 do if alive(stack[i]) then return stack[i] end end
    return nil
end

local function point(q, win)
    if q.win == win then return end
    if q.combo then roll(q, false) end
    q.win, q.down, q.ctrl, q.held = win, false, nil, nil
    q.fresh = win and 3 or nil -- varias acomodan sus botones recien al dibujarse
    q.list, q.path = {}, {}
end

local BUTTONS = {
    onJoypadDown = function(q, b) button(q, b) end,
    onJoypadButtonReleased = function(q, b) if b == Joypad.AButton then release(q) end end,
    onJoypadDirUp = function(q) go(q, "up") end,
    onJoypadDirDown = function(q) go(q, "down") end,
    onJoypadDirLeft = function(q) go(q, "left") end,
    onJoypadDirRight = function(q) go(q, "right") end,
}

function Pad.take(win, num)
    local stack = stacks[num]
    for i = #stack, 1, -1 do if stack[i] == win then table.remove(stack, i) end end
    stack[#stack + 1] = win
    win.toTypeNameString, win.toPathString = plainName, plainName
    win.ignoreAim, win.activeWhilePaused, win.disableJoypadNavigation = true, true, true
    for name, react in pairs(BUTTONS) do
        win[name] = function(self, b)
            local q = LXLN.cursor(num)
            if q.win ~= self then point(q, self) end
            if q.fresh then
                q.fresh = nil
                LXLN.as(num, first, q)
                if name ~= "onJoypadDown" then return end
            end
            LXLN.as(num, react, q, b)
        end
    end
    local joypad = data(num)
    if joypad.focus and joypad.focus.lxNum == nil and not isa(joypad.focus, ISContextMenu) then win.lxBefore = joypad.focus end
    point(LXLN.cursor(num), win)
    setJoypadFocus(num, win)
end

-- =====================================================================
-- Cada cuadro
-- =====================================================================

local function sticks(q, joypad, dt)
    local x, y = getJoypadAimingAxisX(joypad.id), getJoypadAimingAxisY(joypad.id)
    local far = math.sqrt(x * x + y * y)
    if far > DEAD then
        local k = ((math.min(1, far) - DEAD) / (1 - DEAD)) ^ 1.6 * FAST * dt / 1000 / far
        q.free = true
        move(q, q.x + x * k, q.y + y * k)
    else
        touch(q, 0, 0)
    end
    local now = getTimestampMs()
    if now < (q.wheelAt or 0) then return end
    local by = (isJoypadRTPressed(joypad.id) and 1 or 0) - (isJoypadLTPressed(joypad.id) and 1 or 0)
    if by ~= 0 then
        q.wheelAt = now + WHEEL
        wheel(q, by)
    end
end

local last = 0
function Pad.beat()
    LXLN.leave()
    local now = getTimestampMs()
    local dt = math.min(100, math.max(0, now - last))
    last = now
    for num = 0, 3 do
        local stack, joypad = stacks[num], JoypadState.players[num + 1]
        if #stack > 0 then
            clean(stack)
            local q, win = LXLN.cursor(num), Pad.top(num)
            if not joypad then
                point(q, nil)
            elseif joypad.focus == nil or joypad.focus.lxNum ~= nil and not alive(joypad.focus)
                or isa(joypad.focus, ISContextMenu) and not joypad.focus:isVisible() then
                -- se cerro lo que tenia el mando: vuelve a la ventana de abajo, o a lo que habia antes de abrirlas
                local back = win
                if not back and #stack == 0 and q.win and q.win.lxBefore and q.win.lxBefore:isReallyVisible() then back = q.win.lxBefore end
                if joypad.focus ~= back then setJoypadFocus(num, back) end
            end
            if joypad and win and joypad.focus == win then
                point(q, win)
                if q.fresh then
                    q.fresh = q.fresh - 1
                    if q.fresh == 0 then
                        q.fresh = nil
                        LXLN.as(num, first, q)
                    end
                else
                    LXLN.as(num, sticks, q, joypad, dt)
                end
            elseif q.win and not win then
                point(q, nil)
            else
                q.path, q.list = {}, {}
            end
        end
    end
end
Events.OnPreUIDraw.Add(Pad.beat)
Events.OnMainMenuEnter.Add(function() stacks = { [0] = {}, {}, {}, {} } end)

-- =====================================================================
-- Que se vea donde esta
-- =====================================================================

local HINT = 6000
local shown = {}

local function hint(win, num, q)
    shown[num] = shown[num] or { times = 0 }
    local s = shown[num]
    if s.win ~= win then s.win, s.times, s.at = win, s.times + 1, getTimestampMs() end
    if s.times > 3 or getTimestampMs() - s.at > HINT or LXLN.options and not LXLN.options.hints then return end
    local parts = { { Joypad.Texture.AButton, "UI_LXLN_hint_a" }, { Joypad.Texture.XButton, "UI_LXLN_hint_x" }, { Joypad.Texture.BButton, "UI_LXLN_hint_b" } }
    if tabs(win) then parts[#parts + 1] = { Joypad.Texture.RBumper, "UI_LXLN_hint_tabs" } end
    local font, tm = UIFont.Small, getTextManager()
    local high, wide = tm:getFontHeight(font) + 10, 12
    for _, p in ipairs(parts) do
        p[3] = getText(p[2])
        wide = wide + high - 6 + 4 + tm:MeasureStringX(font, p[3]) + 14
    end
    local left, top, w, h = LXLN.box(num)
    local x = left + math.max(0, (w - wide) / 2) - win:getAbsoluteX()
    local y = math.min(win:getHeight() + 4, top + h - high - 2 - win:getAbsoluteY())
    win:drawRect(x, y, wide, high, 0.85, 0.05, 0.08, 0.09)
    win:drawRectBorder(x, y, wide, high, 0.9, 0.31, 0.74, 0.7)
    x = x + 12
    for _, p in ipairs(parts) do
        win:drawTextureScaled(p[1], x, y + 3, high - 6, high - 6, 1, 1, 1, 1)
        x = x + high - 6 + 4
        win:drawText(p[3], x, y + 5, 1, 1, 1, 1, font)
        x = x + tm:MeasureStringX(font, p[3]) + 14
    end
end

function Pad.draw(win, num)
    local q = LXLN.cursors[num]
    if not q or q.win ~= win or not data(num) or data(num).focus ~= win then return end
    local sx, sy = win:getXScroll(), win:getYScroll()
    local ox, oy = win:getAbsoluteX(), win:getAbsoluteY()
    local el = q.list[#q.list]
    if el and el ~= win and (isa(el, ISButton) or isa(el, ISTextEntryBox) or isa(el, ISComboBox) or isa(el, ISSliderPanel)) then
        win:drawRectBorder(el:getAbsoluteX() - ox - 2, el:getAbsoluteY() - oy - 2, el:getWidth() + 4, el:getHeight() + 4, 1, 0.45, 0.95, 0.88)
        win:drawRectBorder(el:getAbsoluteX() - ox - 1, el:getAbsoluteY() - oy - 1, el:getWidth() + 2, el:getHeight() + 2, 0.6, 0.45, 0.95, 0.88)
    end
    local x, y, s = q.x - ox - sx, q.y - oy - sy, q.down and 5 or 7
    win:drawRect(x - s - 1, y - 2, s * 2 + 3, 5, 0.75, 0, 0, 0)
    win:drawRect(x - 2, y - s - 1, 5, s * 2 + 3, 0.75, 0, 0, 0)
    win:drawRect(x - s, y - 1, s * 2 + 1, 3, 1, 0.45, 0.95, 0.88)
    win:drawRect(x - 1, y - s, 3, s * 2 + 1, 1, 0.45, 0.95, 0.88)
    hint(win, num, q)
end

-- =====================================================================
-- Todo lo que sale de un boton del mando corre en nombre de quien lo apreto
-- =====================================================================

local PRESSES = { "onPressButton", "onReleaseButton", "onHoldButton", "onPressUp", "onPressDown", "onPressLeft", "onPressRight",
    "onReleaseUp", "onReleaseDown", "onReleaseLeft", "onReleaseRight" }
for _, name in ipairs(PRESSES) do
    local react = JoypadControllerData[name]
    JoypadControllerData[name] = function(self, ...)
        local num = self.joypad and self.joypad.player
        if not num then return react(self, ...) end
        return LXLN.as(num, react, self, ...)
    end
end
