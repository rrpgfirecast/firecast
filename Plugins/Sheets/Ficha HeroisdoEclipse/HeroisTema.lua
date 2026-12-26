-- Aplica a paleta de cores da ficha a qualquer formulario/controle.
-- A cor original de cada controle e traduzida uma unica vez para um papel
-- da paleta e guardada no proprio objeto, para que a reaplicacao funcione
-- mesmo depois que a cor ja foi trocada.
local Util = require("HeroisFichaUtil.lua")
local Cores = require("HeroisFichaCores.lua")

local Tema = {}

local MAPA_CORES = {
    ["#090C24"] = "fundo",
    ["#1B1B50"] = "cabecalho",
    ["#2A2566"] = "card",
    ["#0B1230"] = "campo",
    ["#151B3D"] = "campo",
    ["#101A45"] = "campo",
    ["#5750B8"] = "borda",
    ["#8A7DE0"] = "borda",
    ["#A78BFA"] = "acento",
    ["#C9B8FF"] = "rotulo",
    ["#D8CDFF"] = "rotulo",
    ["#F4F2FF"] = "texto",
    ["#FFFFFF"] = "texto",
}

local PROPRIEDADES = {"color", "strokeColor", "fontColor"}

local function normalizar(cor)
    cor = Util.corValida(cor)
    if cor == nil or string.sub(cor, 1, 1) ~= "#" then return nil end
    return cor
end

local function corParaRgb(cor)
    cor = normalizar(cor)
    if cor == nil then return nil end

    local hex = string.sub(cor, 2)
    local r = tonumber(string.sub(hex, 1, 2), 16)
    local g = tonumber(string.sub(hex, 3, 2), 16)
    local b = tonumber(string.sub(hex, 5, 2), 16)
    if r == nil or g == nil or b == nil then return nil end
    return r, g, b
end

local function rgbParaCor(r, g, b)
    local function limite(v)
        return math.max(0, math.min(255, math.floor((tonumber(v) or 0) + 0.5)))
    end
    return string.format("#%02X%02X%02X", limite(r), limite(g), limite(b))
end

local function luminancia(cor)
    local r, g, b = corParaRgb(cor)
    if r == nil then return 0.5 end

    local function canal(v)
        v = v / 255
        if v <= 0.03928 then return v / 12.92 end
        return ((v + 0.055) / 1.055) ^ 2.4
    end

    return 0.2126 * canal(r) + 0.7152 * canal(g) + 0.0722 * canal(b)
end

-- Clareia cores escuras e escurece cores claras, mantendo o contraste.
local function corHover(cor)
    local r, g, b = corParaRgb(cor)
    if r == nil then return cor end

    local alvo = 255
    local fator = 0.18
    if luminancia(cor) >= 0.45 then
        alvo = 0
        fator = 0.12
    end

    return rgbParaCor(r + (alvo - r) * fator,
                      g + (alvo - g) * fator,
                      b + (alvo - b) * fator)
end

local function papeisDoControle(ctrl)
    local papeis = rawget(ctrl, "__heroisTemaPapeis")
    if papeis ~= nil then return papeis end

    papeis = {}
    for i = 1, #PROPRIEDADES do
        local prop = PROPRIEDADES[i]
        local atual = nil
        pcall(function() atual = ctrl[prop] end)
        local papel = MAPA_CORES[normalizar(atual)]
        if papel ~= nil then
            papeis[prop] = papel
        end
    end

    rawset(ctrl, "__heroisTemaPapeis", papeis)
    return papeis
end

local function configurarHover(ctrl, nodePaleta)
    if rawget(ctrl, "__heroisTemaHover") then return end

    local clicavel = false
    pcall(function() clicavel = ctrl.cursor == "handPoint" end)
    if not clicavel then return end

    rawset(ctrl, "__heroisTemaHover", true)
    local papeis = papeisDoControle(ctrl)

    local function entrar()
        local cores = Cores.coresAtuais(nodePaleta)
        if papeis.color ~= nil then
            pcall(function() ctrl.color = corHover(cores[papeis.color]) end)
        end
        if papeis.strokeColor ~= nil then
            pcall(function() ctrl.strokeColor = cores.acento end)
        end
    end

    local function sair()
        local cores = Cores.coresAtuais(nodePaleta)
        for prop, papel in pairs(papeis) do
            pcall(function() ctrl[prop] = cores[papel] end)
        end
    end

    pcall(function()
        ctrl:addEventListener("onMouseEnter", entrar)
        ctrl:addEventListener("onMouseLeave", sair)
    end)
end

local function aplicarNoControle(ctrl, cores, nodePaleta, tema)
    if ctrl == nil then return end

    pcall(function() ctrl.theme = tema end)

    local papeis = papeisDoControle(ctrl)
    for prop, papel in pairs(papeis) do
        local cor = cores[papel]
        if prop == "fontColor" then
            cor = Cores.textoContrastante(cores.campo, cor)
        end
        pcall(function() ctrl[prop] = cor end)
    end

    configurarHover(ctrl, nodePaleta)
end

function Tema.aplicar(root, sheet)
    if root == nil then return end

    -- A paleta fica sempre na raiz da ficha, mesmo quando o controle
    -- pertence a um item de inventario ou a uma linha personalizada.
    local nodePaleta = sheet
    if nodePaleta ~= nil then
        pcall(function()
            local raiz = NDB.getRoot(nodePaleta)
            if raiz ~= nil then nodePaleta = raiz end
        end)
    end

    local cores = Cores.coresAtuais(nodePaleta)
    local tema = luminancia(cores.fundo) > 0.5 and "light" or "dark"
    Util.aplicarTemaNaHierarquia(root, tema)

    local function visitar(ctrl)
        aplicarNoControle(ctrl, cores, nodePaleta, tema)

        local filhos = nil
        pcall(function() filhos = ctrl:getChildren() end)
        if filhos == nil then return end

        for i = 1, #filhos do
            visitar(filhos[i])
        end
    end

    visitar(root)
end

return Tema
