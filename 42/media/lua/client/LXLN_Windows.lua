--[[
    LX_SPLITSCREEN_GAMEPAD_Living_NPC - las ventanas de Living NPC, en la mitad de quien las abre.

    El original agrega sus ventanas con addToUIManager; los parches lo cambian por lxlnShow. Desde ahi la ventana sabe de quien
    es: se dibuja y se actualiza en su nombre (LXLN.P es ese jugador), queda en su mitad, y si es de alguien que juega con
    mando se maneja con LXLN_Pad. El mouse es del jugador 1: las ventanas de los demas no lo ven.
]]

require "LXLN_Core"
require "ISUI/ISUIElement"
require "ISUI/ISTextEntryBox"
require "ISUI/ISToolTip"
require "ISUI/ISToolTipInv"

-- =====================================================================
-- "El mouse" mientras corre algo de alguien con mando es su puntero
-- =====================================================================

local mouseX, mouseY, mouseDown = getMouseX, getMouseY, isMouseButtonDown
function getMouseX()
    local q = LXLN.pointer
    if q then return q.x end
    return mouseX()
end
function getMouseY()
    local q = LXLN.pointer
    if q then return q.y end
    return mouseY()
end
function isMouseButtonDown(button)
    local q = LXLN.pointer
    if q then return button == 0 and q.down == true end
    return mouseDown(button)
end

local over = ISUIElement.isMouseOver
function ISUIElement:isMouseOver()
    local q = LXLN.pointer
    if q then return q.path[self] == true end
    return over(self)
end

-- =====================================================================
-- El inventario de un companiero, en una ventana angosta
-- =====================================================================

-- En media pantalla no entran el retrato, el equipo y las dos listas uno al lado del otro: va sin el retrato.
function LXLN.slim(win)
    return win.section == "gear" and win.width < 760
end
function LXLN.tight(win) return win.width < 760 end

-- Las dos listas, una debajo de la otra, cada una con sus botones. Devuelve la altura del titulo de la segunda.
function LXLN.stack(a, x, w, top, bottom, fh)
    local function put(b, bx, by, bw, bh)
        b:setX(bx); b:setY(by); b:setWidth(bw); b:setHeight(bh)
    end
    local half = math.floor((w - 8) / 2)
    local first = top + 2 * fh + 20
    local list = first + fh + 18
    local each = math.max(60, math.floor((bottom - list - 2 * 44 - fh - 14) / 2))
    put(a.bags, x, first, w, fh + 10)
    put(a.npc, x, list, w, each)
    put(a.take, x, list + each + 6, half, 32)
    put(a.equip, x + half + 8, list + each + 6, w - half - 8, 32)
    local title = list + each + 46
    put(a.player, x, title + fh + 6, w, each)
    put(a.give, x, title + fh + each + 12, half, 32)
    put(a.carry, x + half + 8, title + fh + each + 12, w - half - 8, 32)
    return title
end

-- =====================================================================
-- Abrir
-- =====================================================================

local function limit(at, from, size, mine)
    if mine > size then return math.max(from + size - mine, math.min(at, from)) end
    return math.max(from, math.min(at, from + size - mine))
end

local function place(win, num)
    local left, top, w, h = LXLN.box(num)
    local x, y = win:getX(), win:getY()
    if left > 0 and x + win:getWidth() / 2 < left then x = x + left end
    if top > 0 and y + win:getHeight() / 2 < top then y = y + top end
    -- El juego no deja que una ventana salga de la pantalla: una mas grande que la mitad tiene que poder, y arranca por arriba.
    if win:getWidth() > w or win:getHeight() > h then
        if win.keepOnScreen ~= false then
            win.keepOnScreen = false
            if win:getWidth() > w then x = left end
            if win:getHeight() > h then y = top end
        end
    end
    x, y = limit(x, left, w, win:getWidth()), limit(y, top, h, win:getHeight())
    if x ~= win:getX() then win:setX(x) end
    if y ~= win:getY() then win:setY(y) end
end

-- Las que se acomodan solas dentro de la pantalla usan esto para quedar en su mitad.
function LXLN.keep(win) place(win, win.lxNum or LXLN.num()) end

-- Un aviso, centrado arriba en la mitad de quien lo recibe.
function LXLN.center(panel, num)
    local left, top, w = LXLN.box(num)
    panel:setX(left + (w - panel:getWidth()) / 2)
    panel:setY(top + 70)
end

-- Unas pocas tienen ancho fijo: sus botones se angostan en la misma proporcion.
local function narrow(win, num)
    local _, _, w = LXLN.box(num)
    local k = (w - 8) / win:getWidth()
    if k >= 1 or w < LXLN.LEAST_W then return end
    for _, child in pairs(win:getChildren()) do
        if child ~= win.closeButton and child ~= win.infoButton and child ~= win.pinButton and child ~= win.collapseButton
            and child ~= win.resizeWidget and child ~= win.resizeWidget2 then
            child:setX(math.floor(child:getX() * k))
            child:setWidth(math.floor(child:getWidth() * k))
        end
    end
    win:setWidth(w - 8)
    place(win, num)
end

local EDGE = 30

-- Una ventana mas grande que la mitad se corre para mostrar lo que esta en x, y. Devuelve cuanto se corrio.
function LXLN.reveal(win, num, x, y)
    local left, top, w, h = LXLN.box(num)
    local dx, dy = 0, 0
    if win:getWidth() > w then
        local to = math.max(left + EDGE, math.min(x, left + w - EDGE))
        dx = limit(win:getX() + to - x, left, w, win:getWidth()) - win:getX()
    end
    if win:getHeight() > h then
        local to = math.max(top + EDGE, math.min(y, top + h - EDGE))
        dy = limit(win:getY() + to - y, top, h, win:getHeight()) - win:getY()
    end
    if dx ~= 0 then win:setX(win:getX() + dx) end
    if dy ~= 0 then win:setY(win:getY() + dy) end
    return dx, dy
end

local function tooBig(win, num)
    local _, _, w, h = LXLN.box(num)
    return LXLN.split() and (win:getWidth() > w or win:getHeight() > h)
end

-- Mientras se dibuja una ventana recortada, nada vuelve a abrir el recorte de la mitad de otro.
local cut, depth = nil, 0
local stencil, clear, repaint = ISUIElement.setStencilRect, ISUIElement.clearStencilRect, ISUIElement.repaintStencilRect
function ISUIElement:setStencilRect(...)
    if cut then depth = depth + 1 end
    return stencil(self, ...)
end
-- Algunas ventanas del original cierran un recorte que no abrieron: ahi se perderia el de la mitad.
function ISUIElement:clearStencilRect()
    if cut then
        if depth == 0 then return end
        depth = depth - 1
    end
    return clear(self)
end
function ISUIElement:repaintStencilRect(x, y, w, h)
    if cut then
        local ax, ay = self:getAbsoluteX(), self:getAbsoluteY()
        local r, b = math.min(ax + x + w, cut[1] + cut[3]), math.min(ay + y + h, cut[2] + cut[4])
        x, y = math.max(ax + x, cut[1]) - ax, math.max(ay + y, cut[2]) - ay
        w, h = r - ax - x, b - ay - y
        if w <= 0 or h <= 0 then return end
    end
    return repaint(self, x, y, w, h)
end

-- Los retratos en 3D no respetan el recorte: el que no entra entero no se dibuja.
local function models(el, left, top, right, bottom)
    for _, child in pairs(el:getChildren()) do
        if child.Type == "ISUI3DModel" then
            local x, y = child:getAbsoluteX(), child:getAbsoluteY()
            local fits = x >= left and y >= top and x + child:getWidth() <= right and y + child:getHeight() <= bottom
            if not fits and child:isVisible() then
                child.lxHidden = true
                child:setVisible(false)
            elseif fits and child.lxHidden then
                child.lxHidden = nil
                child:setVisible(true)
            end
        elseif child.children then
            models(child, left, top, right, bottom)
        end
    end
end

local OUTSIDE = { "onMouseDownOutside", "onMouseUpOutside", "onRightMouseDownOutside", "onRightMouseUpOutside", "onMouseMoveOutside" }

-- Con alto de dibujo 0 el mouse la atraviesa; solo mientras se dibuja tiene el suyo.
local function unseen(win) win.javaObject:setMaxDrawHeight(0) end
local function seen(win)
    if win.isCollapsed and win.titleBarHeight then
        win.javaObject:setMaxDrawHeight(win:titleBarHeight())
    else
        win.javaObject:clearMaxDrawHeight()
    end
end

-- El mouse y el teclado del jugador 1 no la tocan.
local function detach(win)
    for _, name in ipairs(OUTSIDE) do
        local react = win[name]
        if react then
            win[name] = function(self, ...)
                if LXLN.pointer and LXLN.pointer.acting then return react(self, ...) end
            end
        end
    end
    win.javaObject:setCapture(false)
    win.javaObject:setWantKeyEvents(false)
    win.javaObject:setForceCursorVisible(false)
    win.setCapture = function(self, on) self.lxCapture = on end
    win.setWantKeyEvents = function() end
    win.setForceCursorVisible = function() end
    unseen(win)
end

-- Java dibuja prerender, los hijos y render, en ese orden: lo del medio tambien corre en nombre del duenio. Si prerender falla,
-- render corre igual; si algo quedara a medias, LXLN_Pad lo limpia en cada cuadro. Una ventana que despues se mete dentro de
-- otra (las paginas de "Base Life") vuelve a ser como la hizo el original.
local function own(win)
    if win.lxOwned then return end
    win.lxOwned = true
    local prerender, render, update, remove = win.prerender, win.render, win.update, win.removeFromUIManager
    win.prerender = function(self)
        if not self.lxShown then return prerender(self) end
        local num = self.lxNum
        self.lxDrawing = true
        LXLN.enter(num)
        if num > 0 then seen(self) end
        self.lxCut = false
        if tooBig(self, num) then
            if not self.lxNarrow then
                self.lxNarrow = true
                narrow(self, num)
            end
            if tooBig(self, num) then
                if not LXLN.pointer and over(self) then LXLN.reveal(self, num, mouseX(), mouseY()) end
                local left, top, w, h = LXLN.box(num)
                models(self, left, top, left + w, top + h)
                self:setStencilRect(left - self:getX(), top - self:getY(), w, h)
                self.lxCut, cut, depth = true, { left, top, w, h }, 0
            end
        end
        return prerender(self)
    end
    win.render = function(self)
        if not self.lxDrawing then return render(self) end
        self.lxDrawing = false
        local ok, err, trace = pcall(render, self)
        if self.lxCut then self:repaintStencilRect(0, 0, self:getWidth(), self:getHeight()) end
        LXLN.Pad.draw(self, self.lxNum)
        if self.lxCut then
            cut = nil
            self:clearStencilRect()
        end
        if self.lxNum > 0 then unseen(self) end
        LXLN.leave()
        if not ok then error(tostring(err) .. "\n" .. tostring(trace), 0) end
    end
    if update then win.update = function(self, ...) return LXLN.as(self.lxNum, update, self, ...) end end
    win.removeFromUIManager = function(self)
        self.lxShown = false
        self.javaObject:clearMaxDrawHeight()
        return remove(self)
    end
    if win.lxNum > 0 then detach(win) end
end

local function show(win, control)
    local num = LXLN.num()
    local pad = LXLN.hasPad(num)
    win.lxNum = num
    if LXLN.split() then place(win, num) end
    ISUIElement.addToUIManager(win)
    if num == 0 and not pad and not tooBig(win, num) then return end
    win.lxShown = true
    own(win)
    if pad and control then LXLN.Pad.take(win, num) end
end

function ISUIElement:lxlnShow() show(self, true) end
-- Una marca sobre el mundo: es de ese jugador, pero no se maneja.
function ISUIElement:lxlnFloat() show(self, false) end

-- El teclado es del jugador 1: un campo de texto de otro no se lo saca.
function ISTextEntryBox:lxlnFocus()
    if LXLN.num() > 0 or LXLN.hasPad() then return end
    self:focus()
end
function ISUIElement:lxlnFocus() if self.focus then self:focus() end end

-- =====================================================================
-- Ayudas que siguen al mouse
-- =====================================================================

local function follow(class)
    local add, prerender, render = class.addToUIManager, class.prerender, class.render
    class.addToUIManager = function(self)
        self.lxPointer = LXLN.pointer
        return add(self)
    end
    local function at(draw)
        return function(self)
            local q = self.lxPointer
            if not q then return draw(self) end
            local before = LXLN.pointer
            LXLN.pointer = q
            local ok, err = pcall(draw, self)
            LXLN.pointer = before
            if not ok then return LXLN.once("ayuda", err) end
            if LXLN.split() then
                local left, top, w, h = LXLN.box(q.num)
                self:setX(math.max(left, math.min(self:getX(), left + w - self:getWidth())))
                self:setY(math.max(top, math.min(self:getY(), top + h - self:getHeight())))
            end
        end
    end
    if prerender then class.prerender = at(prerender) end
    if render then class.render = at(render) end
end
follow(ISToolTip)
follow(ISToolTipInv)

-- =====================================================================
-- Menus que abre una ventana
-- =====================================================================

-- El menu de quien lo pide, donde esta su cursor; con mando queda listo para elegir, y al cerrarse vuelve a la ventana.
function LXLN.menu(x, y)
    local num = LXLN.num()
    local left, top, w, h = LXLN.box(num)
    x, y = x or getMouseX(), y or getMouseY()
    if x < left or x >= left + w or y < top or y >= top + h then x, y = left + w * 0.3, top + h * 0.25 end
    local menu = ISContextMenu.get(num, x, y)
    if LXLN.hasPad(num) then
        menu.origin = LXLN.Pad.top(num)
        menu.mouseOver = 1
        setJoypadFocus(num, menu)
    end
    return menu
end

-- Hablar con alguien para el juego, como en el original, pero solo si hay un solo jugador (o si la opcion lo pide).
function LXLN.mayPause() return not LXLN.split() or LXLN.options ~= nil and LXLN.options.pause == true end
