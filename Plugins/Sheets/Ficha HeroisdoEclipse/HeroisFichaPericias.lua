-- Popup de pericias personalizadas da ficha Herois do Eclipse.
local Pericias = {}

function Pericias.abrir(form, sheet)
    if form == nil then return end

    local pop = form:findControlByName("popPericias")
    if pop ~= nil then
        if sheet ~= nil then
            pcall(function() pop:setNodeObject(sheet) end)
        end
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
