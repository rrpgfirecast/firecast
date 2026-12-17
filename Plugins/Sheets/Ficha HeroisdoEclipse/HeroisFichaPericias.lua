-- Popup de pericias personalizadas da ficha Herois do Eclipse.
local Util = require("HeroisFichaUtil.lua")
local Pericias = {}

function Pericias.abrir(form, sheet)
    if form == nil then return end

    local pop = form:findControlByName("popPericias")
    if pop ~= nil then
        if sheet ~= nil then
            pcall(function() pop:setNodeObject(sheet) end)
        end
        Util.tamanhoPopup(form, pop, 620, 640, 280, 320)
        pcall(function() pop:show("center") end)
    end
end

function Pericias.fechar(form)
    if form == nil then return end

    local pop = form:findControlByName("popPericias")
    if pop ~= nil then
        pcall(function() pop:close() end)
    end
end

return Pericias
