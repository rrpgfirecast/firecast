-- Paleta de cores personalizavel da ficha Herois do Eclipse.
local Util = require("HeroisFichaUtil.lua")
local Cores = {}

local CORES_PADRAO = {
    fundo = "#12060A",
    card = "#3A0F18",
    campo = "#240A10",
    cabecalho = "#4A1220",
    borda = "#8E3A4A",
    acento = "#E05A6A",
    rotulo = "#E8B4BC",
    texto = "#FFF0F2",
}

local CAMPOS_COR = {
    fundo = "paleta_fundo",
    card = "paleta_card",
    campo = "paleta_campo",
    cabecalho = "paleta_cabecalho",
    borda = "paleta_borda",
    acento = "paleta_acento",
    rotulo = "paleta_rotulo",
    texto = "paleta_texto",
}

local SELETORES_COR = {
    fundo = "cmbCor_fundo",
    card = "cmbCor_card",
    campo = "cmbCor_campo",
    cabecalho = "cmbCor_cabecalho",
    borda = "cmbCor_borda",
    acento = "cmbCor_acento",
    rotulo = "cmbCor_rotulo",
    texto = "cmbCor_texto",
}

local PALETAS = {
    vinho = {fundo = "#12060A", card = "#3A0F18", campo = "#240A10", cabecalho = "#4A1220", borda = "#8E3A4A", acento = "#E05A6A", rotulo = "#E8B4BC", texto = "#FFF0F2"},
    royal = {fundo = "#050A20", card = "#142E75", campo = "#0B1B4C", cabecalho = "#19357F", borda = "#4A6AE0", acento = "#82A4FF", rotulo = "#C6D3FF", texto = "#F4F7FF"},
    claro = {fundo = "#EFEAF5", card = "#FFFFFF", campo = "#F1ECF7", cabecalho = "#E3D9F0", borda = "#9F86B8", acento = "#6B3E9E", rotulo = "#5B5068", texto = "#261F2E"},
}

local PAPEIS_COR = {
    bg = {color = "fundo"},
    cd = {color = "card", strokeColor = "borda"},
    fl = {color = "campo", strokeColor = "borda"},
    sc = {color = "cabecalho"},
    ac = {color = "acento"},
    tx = {fontColor = "texto"},
    lb = {fontColor = "acento"},
    tl = {fontColor = "rotulo"},
    ed = {fontColor = "texto"},
    e2 = {fontColor = "acento"},
    cb = {fontColor = "texto"},
}

local CONTROLES_COR = {
    "bg1", "lb1", "ac1", "cd1", "cd2", "lb2", "fl1", "ed1",
    "lb3", "fl2", "ed2", "lb4", "fl3", "ed3", "lb5", "fl4",
    "cb1", "lb6", "fl5", "ed4", "lb7", "fl6", "ed5", "lb8",
    "fl7", "ed6", "lb9", "cd3", "lb10", "cd4", "lb11", "cd5",
    "lb12", "cd6", "lb13", "sc1", "ac2", "tx1", "cd7", "lb14",
    "lb15", "fl8", "ed7", "lb16", "fl9", "ed8", "tl1", "sc2",
    "e21", "tl2", "sc3", "e22", "cd8", "lb17", "lb18", "fl10",
    "ed9", "lb19", "fl11", "ed10", "tl3", "sc4", "e23", "tl4",
    "sc5", "e24", "cd9", "lb20", "lb21", "fl12", "ed11", "lb22",
    "fl13", "ed12", "tl5", "sc6", "e25", "tl6", "sc7", "e26",
    "cd10", "lb23", "lb24", "fl14", "ed13", "lb25", "fl15", "ed14",
    "tl7", "sc8", "e27", "tl8", "sc9", "e28", "cd11", "lb26",
    "lb27", "fl16", "ed15", "lb28", "fl17", "ed16", "tl9", "sc10",
    "e29", "tl10", "sc11", "e210", "cd12", "lb29", "lb30", "fl18",
    "ed17", "lb31", "fl19", "ed18", "tl11", "sc12", "e211", "tl12",
    "sc13", "e212", "cd13", "lb32", "lb33", "fl20", "ed19", "lb34",
    "fl21", "ed20", "tl13", "sc14", "e213", "tl14", "sc15", "e214",
    "cd14", "lb35", "lb36", "fl22", "ed21", "lb37", "fl23", "ed22",
    "tl15", "sc16", "e215", "tl16", "sc17", "e216", "sc18", "ac3",
    "tx2", "cd15", "lbPericia1", "lb38", "fl24", "tl17", "sc19", "cd16",
    "lbPericia2", "lb39", "fl25", "tl18", "sc20", "cd17", "lbPericia3", "lb40",
    "fl26", "tl19", "sc21", "cd18", "lbPericia4", "lb41", "fl27", "tl20",
    "sc22", "cd19", "lbPericia5", "lb42", "fl28", "tl21", "sc23", "cd20",
    "lbPericia6", "lb43", "fl29", "tl22", "sc24", "cd21", "lbPericia7", "lb44",
    "fl30", "tl23", "sc25", "cd22", "lbPericia8", "lb45", "fl31", "tl24",
    "sc26", "cd23", "lbPericia9", "lb46", "fl32", "tl25", "sc27", "cd24",
    "lbPericia10", "lb47", "fl33", "tl26", "sc28", "cd25", "lbPericia11", "lb48",
    "fl34", "tl27", "sc29", "cd26", "lbPericia12", "lb49", "fl35", "tl28",
    "sc30", "cd27", "lbPericia13", "lb50", "fl36", "tl29", "sc31", "cd28",
    "lbPericia14", "lb51", "fl37", "tl30", "sc32", "cd29", "lbPericia15", "lb52",
    "fl38", "tl31", "sc33", "cd30", "lbPericia16", "lb53", "fl39", "tl32",
    "sc34", "cd31", "lbPericia17", "lb54", "fl40", "tl33", "sc35", "cd32",
    "lbPericia18", "lb55", "fl41", "tl34", "sc36", "cdHeroiFoto", "bgStatus", "sc38",
    "ac5", "tx23", "tx21", "cdRepFama", "cdRepFeitos", "lbRepNivel", "lbRepTitulo", "lbRepDesc",
    "lbRepFeitos", "flRepNivel", "flRepTitulo", "flRepDesc", "flRepFeitos", "cbRepNivel", "edRepTitulo", "edRepDesc",
    "edRepFeitos", "lbStatusTitulo", "ac1Status", "lbInvTitulo", "ac1Inv"
}

-- Botoes feitos com retangulo + rotulo: o retangulo recebe a cor de fundo
-- e o rotulo (nome + "Texto") recebe a cor do texto.
local BOTOES_COR = {
    "btnCores", "btnIdentidade", "btnCoresStatus", "btnCoresInv",
    "btnForca", "btnAgilidade", "btnLuta", "btnVigor",
    "btnProntidao", "btnDestreza", "btnIntelecto", "btnPresenca",
    "btnAcrobacia", "btnAtletismo", "btnVeiculos", "btnIntuicao",
    "btnEnganacao", "btnEspecialidade", "btnFurtividade", "btnIntimidacao",
    "btnPerformance", "btnInvestigacao", "btnMagia", "btnPercepcao",
    "btnPersuasao", "btnPrestigitacao", "btnReligiao", "btnTecnologia",
    "btnMedicina", "btnLidarComAnimais", "btnFechar", "btnAbrirPericias",
}

-- Campos de bonus/temp das pericias fixas: branco no tema escuro e preto
-- no tema claro (contraste automatico contra a cor do campo, ver aplicar).
local CAMPOS_BONUS_PERICIA = {
    "e217", "e218", "e219", "e220", "e221", "e222", "e223", "e224",
    "e225", "e226", "e227", "e228", "e229", "e230", "e231", "e232",
    "e233", "e234", "e235", "e236", "e237", "e238", "e239", "e240",
    "e241", "e242", "e243", "e244", "e245", "e246", "e247", "e248",
    "e249", "e250", "e251", "e252",
    "lbStatusTitulo", "lbInvTitulo",
}

local CORES_NOMEADAS = {
    black = "#000000", white = "#FFFFFF", red = "#FF0000", green = "#008000",
    blue = "#0000FF", yellow = "#FFFF00", gray = "#808080", grey = "#808080",
    silver = "#C0C0C0", maroon = "#800000", navy = "#000080", olive = "#808000",
    purple = "#800080", teal = "#008080", lime = "#00FF00", fuchsia = "#FF00FF",
    magenta = "#FF00FF", aqua = "#00FFFF", cyan = "#00FFFF", orange = "#FFA500",
    pink = "#FFC0CB", brown = "#A52A2A", gold = "#FFD700", darkgray = "#A9A9A9",
    lightgray = "#D3D3D3", window = "#FFFFFF", windowtext = "#000000",
    btnface = "#F0F0F0", btntext = "#000000", highlight = "#0078D7",
    highlighttext = "#FFFFFF", graytext = "#6D6D6D", infobk = "#FFFFE1",
    infotext = "#000000",
}

local function corParaRgb(cor)
    cor = Util.corValida(cor)
    if cor == nil then return nil end

    if string.sub(cor, 1, 1) ~= "#" then
        local nome = string.lower(cor)
        if string.sub(nome, 1, 2) == "cl" then nome = string.sub(nome, 3) end
        cor = CORES_NOMEADAS[nome]
    end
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

local function luminanciaRelativa(cor)
    local r, g, b = corParaRgb(cor)
    if r == nil then return 0 end

    local function canal(v)
        v = v / 255
        if v <= 0.03928 then return v / 12.92 end
        return ((v + 0.055) / 1.055) ^ 2.4
    end

    return 0.2126 * canal(r) + 0.7152 * canal(g) + 0.0722 * canal(b)
end

local function contrasteEntre(cor1, cor2)
    local l1 = luminanciaRelativa(cor1)
    local l2 = luminanciaRelativa(cor2)
    if l1 < l2 then l1, l2 = l2, l1 end
    return (l1 + 0.05) / (l2 + 0.05)
end

local function corTextoContrastante(fundo, preferida)
    if corParaRgb(fundo) == nil then
        return Util.corValida(preferida) or "#FFFFFF"
    end

    if Util.corValida(preferida) ~= nil and contrasteEntre(fundo, preferida) >= 4.5 then
        return preferida
    end

    if luminanciaRelativa(fundo) > 0.4 then
        return "#101010"
    end
    return "#FFFFFF"
end

local function misturarCores(cor1, cor2, fator)
    local r1, g1, b1 = corParaRgb(cor1)
    local r2, g2, b2 = corParaRgb(cor2)
    if r1 == nil or r2 == nil then return cor1 end

    fator = math.max(0, math.min(1, tonumber(fator) or 0))
    return rgbParaCor(r1 + (r2 - r1) * fator,
                      g1 + (g2 - g1) * fator,
                      b1 + (b2 - b1) * fator)
end

function Cores.coresAtuais(sheet)
    local cores = {}
    for papel, padrao in pairs(CORES_PADRAO) do
        local valor = nil
        if sheet ~= nil then
            valor = Util.corValida(sheet[CAMPOS_COR[papel]])
        end
        cores[papel] = valor or padrao
    end
    return cores
end

function Cores.temaDaPaleta(sheet)
    local fundo = Cores.coresAtuais(sheet).fundo
    return luminanciaRelativa(fundo) > 0.5 and "light" or "dark"
end

function Cores.textoContrastante(fundo, preferida)
    return corTextoContrastante(fundo, preferida)
end

-- Cria uma instancia com o estado do popup de cores para uma ficha.
function Cores.novo(getSheet)
    local api = {}
    local formDaFicha = nil
    local atualizandoCores = false
    local botoesComHover = {}
    local ultimaAssinatura = nil
    local ultimaFormAssinatura = nil
    local reaplicacaoAgendada = false

    local function coresAtuais()
        return Cores.coresAtuais(getSheet())
    end

    local function hoverBotao(botao, nomeBotao, ativo)
        if botao == nil then return end

        local cores = coresAtuais()
        local cor = cores.cabecalho
        if ativo then
            cor = misturarCores(cores.cabecalho, cores.acento, 0.35)
        end

        pcall(function() botao.color = cor end)
        pcall(function() botao.strokeColor = ativo and cores.acento or cores.borda end)

        local texto = nil
        if formDaFicha ~= nil and nomeBotao ~= nil then
            pcall(function() texto = formDaFicha:findControlByName(nomeBotao .. "Texto") end)
        end
        if texto ~= nil then
            pcall(function() texto.fontColor = corTextoContrastante(cor, cores.texto) end)
        end
    end

    -- Cada aba tem seu popup/botao de cores com nome unico (ex.: popCoresStatus).
    local function controleCores(form, nomes)
        for i = 1, #nomes do
            local controle = Util.controlePorNome(form, nomes[i])
            if controle ~= nil then return controle end
        end
        return nil
    end

    local function atualizarSeletores(form, cores)
        for papel, nome in pairs(SELETORES_COR) do
            local seletor = controleCores(form, {nome, nome .. "Status", nome .. "Inv"})
            if seletor ~= nil then
                pcall(function()
                    if Util.corValida(seletor.color) ~= cores[papel] then
                        seletor.color = cores[papel]
                    end
                end)
            end
        end
    end

    -- Aplica as cores salvas na ficha em todos os controles mapeados.
    function api.aplicar(form)
        if form ~= nil and form.findControlByName ~= nil then
            formDaFicha = form
        end
        form = formDaFicha
        if form == nil then return end

        local cores = coresAtuais()

        -- Pula o ciclo completo quando a paleta e o formulario nao mudaram
        -- (onNodeReady + onShow e os 8 dataLinks disparam varias vezes).
        local assinatura = table.concat({
            cores.fundo, cores.card, cores.campo, cores.cabecalho,
            cores.borda, cores.acento, cores.rotulo, cores.texto,
        }, "|")
        if ultimaAssinatura == assinatura and ultimaFormAssinatura == form then
            return
        end
        ultimaAssinatura = assinatura
        ultimaFormAssinatura = form

        Util.aplicarTemaNaHierarquia(form, Cores.temaDaPaleta(getSheet()))

        pcall(function() form:beginUpdate() end)

        for i = 1, #CONTROLES_COR do
            local nome = CONTROLES_COR[i]
            local regras = PAPEIS_COR[string.sub(nome, 1, 2)]
            if regras ~= nil then
                local controle = Util.controlePorNome(form, nome)
                if controle ~= nil then
                    for prop, papel in pairs(regras) do
                        pcall(function() controle[prop] = cores[papel] end)
                    end
                end
            end
        end

        for i = 1, #BOTOES_COR do
            local nomeBotao = BOTOES_COR[i]
            local botao = Util.controlePorNome(form, nomeBotao)
            if botao ~= nil then
                pcall(function() botao.color = cores.cabecalho end)
                pcall(function() botao.strokeColor = cores.borda end)
                if not botoesComHover[nomeBotao] then
                    botoesComHover[nomeBotao] = true
                    pcall(function()
                        botao:addEventListener("onMouseEnter", function() hoverBotao(botao, nomeBotao, true) end)
                        botao:addEventListener("onMouseLeave", function() hoverBotao(botao, nomeBotao, false) end)
                    end)
                end
            end

            local textoBotao = Util.controlePorNome(form, nomeBotao .. "Texto")
            if textoBotao ~= nil then
                pcall(function() textoBotao.fontColor = corTextoContrastante(cores.cabecalho, cores.texto) end)
            end
        end

        for i = 1, #CAMPOS_BONUS_PERICIA do
            local campoBonus = Util.controlePorNome(form, CAMPOS_BONUS_PERICIA[i])
            if campoBonus ~= nil then
                local corBonus = corTextoContrastante(cores.campo, "#FFFFFF")
                pcall(function() campoBonus.fontColor = corBonus end)
            end
        end

        atualizarSeletores(form, cores)
        pcall(function() form:endUpdate() end)
    end

    function api.aoMudar(form)
        if atualizandoCores then return end
        if reaplicacaoAgendada then return end
        reaplicacaoAgendada = true
        local alvo = form or formDaFicha
        if setTimeout ~= nil then
            setTimeout(function()
                reaplicacaoAgendada = false
                api.aplicar(alvo)
            end, 50)
        else
            reaplicacaoAgendada = false
            api.aplicar(alvo)
        end
    end

    -- Aplica uma das paletas prontas do popup.
    function api.aplicarPaletaPronta(form, chave)
        local paleta = PALETAS[chave]
        local sheet = getSheet()
        if sheet == nil or paleta == nil then return end

        atualizandoCores = true
        for papel, campo in pairs(CAMPOS_COR) do
            local cor = Util.corValida(paleta[papel])
            if cor ~= nil and sheet[campo] ~= cor then
                sheet[campo] = cor
            end
        end
        atualizandoCores = false

        if form == nil then form = formDaFicha end
        api.aplicar(form)
    end

    function api.abrir(form)
        if form == nil or form.findControlByName == nil then form = formDaFicha end
        if form == nil then return end

        local pop = controleCores(form, {"popCores", "popCoresStatus", "popCoresInv"})
        local alvo = controleCores(form, {"btnCores", "btnCoresStatus", "btnCoresInv"})
        if pop ~= nil then
            local sheet = getSheet()
            if sheet ~= nil then pcall(function() pop:setNodeObject(sheet) end) end
            Util.tamanhoPopup(form, pop, 430, 640, 280, 320)
            if Util.ehMobile() then
                pcall(function() pop:show("center") end)
            else
                pcall(function() pop:show("bottom", alvo) end)
            end
        end
    end

    function api.fechar(form)
        if form == nil or form.findControlByName == nil then form = formDaFicha end
        if form == nil then return end

        local pop = controleCores(form, {"popCores", "popCoresStatus", "popCoresInv"})
        if pop ~= nil then
            pcall(function() pop:close() end)
        end
    end

    return api
end

return Cores






