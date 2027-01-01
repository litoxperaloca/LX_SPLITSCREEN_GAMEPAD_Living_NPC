-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LNPCBaseStorageUI.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LNPCBaseStorageUI.lua", {
    {
        id = "marca_en_su_mitad",
        count = 1,
        find = [=[
xy[#xy+1]={isoToScreenX(n,x,y,point.z),isoToScreenY(n,x,y,point.z)-offset}]=],
        repl = [=[
xy[#xy+1]={isoToScreenX(n,x,y,point.z)-panel:getAbsoluteX(),isoToScreenY(n,x,y,point.z)-offset-panel:getAbsoluteY()}]=],
    },
    {
        id = "texto_en_su_mitad",
        count = 1,
        find = [=[
tile.x+1,tile.y+1,tile.z)
  local ty=]=],
        repl = [=[
tile.x+1,tile.y+1,tile.z)-self:getAbsoluteX()
  local ty=]=],
    },
    {
        id = "texto_en_su_mitad_2",
        count = 1,
        find = [=[
tile.x+1,tile.y+1,tile.z)+4
]=],
        repl = [=[
tile.x+1,tile.y+1,tile.z)+4-self:getAbsoluteY()
]=],
    },
    {
        id = "marca_que_no_se_maneja",
        count = 1,
        find = [=[
 panel:addToUIManager();U.marker=panel]=],
        repl = [=[
 panel:lxlnFloat();U.marker=panel]=],
    },
    {
        id = "x_uno_por_jugador",
        count = 1,
        find = [=[
local U={};A.StorageUI=U
]=],
        repl = [=[
local U={};A.StorageUI=U
LXLN.PerPlayer(U,'selector')
LXLN.PerPlayer(U,'marker')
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
        id = "x_abrir",
        count = "*",
        find = [=[
:addToUIManager()]=],
        repl = [=[
:lxlnShow()]=],
    },
})
