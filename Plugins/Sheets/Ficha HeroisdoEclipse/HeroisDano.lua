-- Resolve e rola expressoes de dano do inventario.
-- Por enquanto aceita apenas soma e subtracao (+ e -).
local Util = require("HeroisFichaUtil.lua")
local Dano = {}

local ALIASES = {
    -- Atributos
    FOR = "forca", FORCA = "forca",
    AGI = "agilidade", AGILIDADE = "agilidade",
    LUT = "luta", LUTA = "luta",
    VIG = "vigor", VIGOR = "vigor",
    PRO = "prontidao", PRONTIDAO = "prontidao",
    DES = "destreza", DESTREZA = "destreza",
    INT = "intelecto", INTELECTO = "intelecto",
    PRE = "presenca", PRESENCA = "presenca",

    -- Pericias
    ACR = "acrobacia", ACROBACIA = "acrobacia",
    ATL = "atletismo", ATLETISMO = "atletismo",
    VEI = "veiculos", VEICULOS = "veiculos",
    INTU = "intuicao", INTUICAO = "intuicao",
    ENG = "enganacao", ENGANACAO = "enganacao",
    ESP = "especialidade", ESPECIALIDADE = "especialidade",
    FUR = "furtividade", FURTIVIDADE = "furtividade",
    INTI = "intimidacao", INTIMIDACAO = "intimidacao",
    PER = "performance", PERFORMANCE = "performance",
    INV = "investigacao", INVESTIGACAO = "investigacao",
    MAG = "magia", MAGIA = "magia",
    PERC = "percepcao", PERCEPCAO = "percepcao",
    PERS = "persuasao", PERSUASAO = "persuasao",
    PREST = "prestigitacao", PRESTIDIGITACAO = "prestigitacao",
    REL = "religiao", RELIGIAO = "religiao",
    TEC = "tecnologia", TECNOLOGIA = "tecnologia",
    MED = "medicina", MEDICINA = "medicina",
    ANI = "animais", ANIMAIS = "animais", LIDAR = "animais",
}

local CAMPOS = {
    forca = {"status_forca", "status_temp_forca"},
    agilidade = {"status_agilidade", "status_temp_agilidade"},
    luta = {"status_luta", "status_temp_luta"},
    vigor = {"status_vigor", "status_temp_vigor"},
    prontidao = {"status_prontidao", "status_temp_prontidao"},
    destreza = {"status_destreza", "status_temp_destreza"},
    intelecto = {"status_intelecto", "status_temp_intelecto"},
    presenca = {"status_presenca", "status_temp_presenca"},

    acrobacia = {"pericia_acrobacia", "pericia_temp_acrobacia"},
    atletismo = {"pericia_atletismo", "pericia_temp_atletismo"},
    veiculos = {"pericia_veiculos", "pericia_temp_veiculos"},
    intuicao = {"pericia_intuicao", "pericia_temp_intuicao"},
    enganacao = {"pericia_enganacao", "pericia_temp_enganacao"},
    especialidade = {"pericia_especialidade", "pericia_temp_especialidade"},
    furtividade = {"pericia_furtividade", "pericia_temp_furtividade"},
    intimidacao = {"pericia_intimidacao", "pericia_temp_intimidacao"},
    performance = {"pericia_performance", "pericia_temp_performance"},
    investigacao = {"pericia_investigacao", "pericia_temp_investigacao"},
    magia = {"pericia_magia", "pericia_temp_magia"},
    percepcao = {"pericia_percepcao", "pericia_temp_percepcao"},
    persuasao = {"pericia_persuasao", "pericia_temp_persuasao"},
    prestigitacao = {"pericia_prestigitacao", "pericia_temp_prestigitacao"},
    religiao = {"pericia_religiao", "pericia_temp_religiao"},
    tecnologia = {"pericia_tecnologia", "pericia_temp_tecnologia"},
    medicina = {"pericia_medicina", "pericia_temp_medicina"},
    animais = {"pericia_animais", "pericia_temp_animais"},
}

local ACENTOS = {
    ["Á"] = "A", ["À"] = "A", ["Â"] = "A", ["Ã"] = "A", ["Ä"] = "A",
    ["É"] = "E", ["È"] = "E", ["Ê"] = "E", ["Ë"] = "E",
    ["Í"] = "I", ["Ì"] = "I", ["Î"] = "I", ["Ï"] = "I",
    ["Ó"] = "O", ["Ò"] = "O", ["Ô"] = "O", ["Õ"] = "O", ["Ö"] = "O",
    ["Ú"] = "U", ["Ù"] = "U", ["Û"] = "U", ["Ü"] = "U",
    ["Ç"] = "C",
    ["á"] = "a", ["à"] = "a", ["â"] = "a", ["ã"] = "a", ["ä"] = "a",
    ["é"] = "e", ["è"] = "e", ["ê"] = "e", ["ë"] = "e",
    ["í"] = "i", ["ì"] = "i", ["î"] = "i", ["ï"] = "i",
    ["ó"] = "o", ["ò"] = "o", ["ô"] = "o", ["õ"] = "o", ["ö"] = "o",
    ["ú"] = "u", ["ù"] = "u", ["û"] = "u", ["ü"] = "u",
    ["ç"] = "c",
}

local function normalizar(texto)
    texto = string.upper(tostring(texto or ""))
    for de, para in pairs(ACENTOS) do
        texto = string.gsub(texto, de, para)
    end
    return texto
end

local function valorDoAlias(sheet, chave)
    local campos = CAMPOS[chave]
    if campos == nil then return nil end
    return (tonumber(sheet[campos[1]]) or 0) + (tonumber(sheet[campos[2]]) or 0)
end

local function chatDaMesa(sheet)
    local mesa = Util.obterMesaDoPersonagem(sheet)
    if mesa == nil then return nil end
    return mesa.activeChat or mesa.chat
end

-- Retorna: expressaoResolvida, total (quando nao ha dados), temDados, erro, metade
function Dano.resolver(sheet, texto)
    if sheet == nil then return nil, nil, false, "Ficha indisponivel." end

    local expressao = normalizar(texto)
    if expressao == "" then return nil, nil, false, "Informe o dano." end

    local metade = false
    local semMetade, trocas = string.gsub(expressao, "METADE", " ")
    if trocas > 0 then
        metade = true
        expressao = semMetade
    end

    local partes = {}
    local total = 0
    local temDados = false
    local pos = 1
    local tamanho = #expressao

    while pos <= tamanho do
        while pos <= tamanho and string.sub(expressao, pos, pos) == " " do pos = pos + 1 end
        if pos > tamanho then break end

        local sinal = 1
        local caractere = string.sub(expressao, pos, pos)
        if caractere == "+" then
            pos = pos + 1
        elseif caractere == "-" then
            sinal = -1
            pos = pos + 1
        end

        while pos <= tamanho and string.sub(expressao, pos, pos) == " " do pos = pos + 1 end
        local inicio = pos
        while pos <= tamanho do
            local c = string.sub(expressao, pos, pos)
            if c == "+" or c == "-" then break end
            pos = pos + 1
        end

        local token = string.gsub(string.sub(expressao, inicio, pos - 1), "^%s+", "")
        token = string.gsub(token, "%s+$", "")
        if token == "" then return nil, nil, false, "Expressao incompleta." end

        local numero = tonumber(token)
        local textoParte = nil

        if numero ~= nil then
            textoParte = tostring(numero)
            total = total + sinal * numero
        elseif string.match(token, "^%d+D%d+$") ~= nil then
            textoParte = token
            temDados = true
        else
            local chave = ALIASES[token]
            if chave == nil then
                return nil, nil, false, "Abreviacao desconhecida: " .. token
            end
            local valor = valorDoAlias(sheet, chave)
            if valor < 0 then
                sinal = -sinal
                valor = -valor
            end
            textoParte = tostring(math.floor(valor))
            total = total + sinal * math.floor(valor)
        end

        partes[#partes + 1] = {sinal = sinal, texto = textoParte}
    end

    if #partes == 0 then return nil, nil, false, "Expressao vazia." end

    local resolvida = ""
    for i = 1, #partes do
        local parte = partes[i]
        if i == 1 then
            if parte.sinal < 0 then resolvida = "-" end
            resolvida = resolvida .. parte.texto
        else
            resolvida = resolvida .. (parte.sinal < 0 and " - " or " + ") .. parte.texto
        end
    end

    return resolvida, total, temDados, nil, metade
end

function Dano.rolar(sheet, texto, titulo)
    local resolvida, total, temDados, erro, metade = Dano.resolver(sheet, texto)
    if resolvida == nil then
        showMessage(erro or "Nao foi possivel interpretar o dano.")
        return
    end

    local chat = chatDaMesa(sheet)
    if chat == nil then
        showMessage("Abra esta ficha dentro da mesa para rolar o dano.")
        return
    end

    titulo = tostring(titulo or "Dano")

    if temDados then
        local rolagem = Firecast.interpretarRolagem(resolvida)
        if not rolagem.possuiAlgumDado then
            showMessage("Nao foi possivel interpretar a rolagem: " .. resolvida)
            return
        end

        if metade then
            local promise = chat:asyncRoll(rolagem, titulo .. ": " .. resolvida)
            local resultado = await(promise)
            local totalRolado = tonumber(resultado) or 0
            local metadeFinal = math.floor(totalRolado / 2)
            chat:enviarMensagem("[§K10]" .. titulo .. " (metade): [§K1]" .. metadeFinal .. " [§K8](rolagem " .. totalRolado .. ")")
        else
            chat:rolarDados(rolagem, titulo .. ": " .. resolvida)
        end
    else
        local exibir = resolvida
        if metade then
            total = math.floor(total / 2)
            exibir = resolvida .. " / 2"
        end
        chat:enviarMensagem("[§K10]" .. titulo .. ": [§K1]" .. tostring(total) .. " [§K8](" .. exibir .. ")")
    end
end

return Dano
