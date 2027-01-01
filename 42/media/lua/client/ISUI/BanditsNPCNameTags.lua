-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/ISUI/BanditsNPCNameTags.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/ISUI/BanditsNPCNameTags.lua", {
    {
        id = "en_cada_mitad",
        count = 1,
        find = [=[
function W:render()
]=],
        repl = [=[
function W:render() return LXLN.each(self,self.lxDraw) end
function W:lxDraw()
]=],
    },
    {
        id = "lista_de_cada_uno",
        count = 1,
        find = [=[
    if current>=due then
        due=current+500;tags={}
]=],
        repl = [=[
    local mine=LXLN.memory('nombres');tags=mine.tags or {}
    if current>=(mine.due or 0) then
        mine.due=current+500;tags={};mine.tags=tags
]=],
    },
    {
        id = "x_ancho_2",
        count = "*",
        find = [=[
getCore():getScreenWidth()]=],
        repl = [=[
LXLN.SW()]=],
    },
    {
        id = "x_alto_2",
        count = "*",
        find = [=[
getCore():getScreenHeight()]=],
        repl = [=[
LXLN.SH()]=],
    },
    {
        id = "x_quien",
        count = "*",
        find = [=[
getSpecificPlayer(0)]=],
        repl = [=[
LXLN.P()]=],
    },
    {
        id = "x_lo_que_ve",
        count = "*",
        find = [=[
isCanSee(0)]=],
        repl = [=[
isCanSee(LXLN.num())]=],
    },
})
