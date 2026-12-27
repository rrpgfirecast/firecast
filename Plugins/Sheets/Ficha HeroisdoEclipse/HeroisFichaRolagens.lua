-- Rolagens de atributos e pericias da ficha Herois do Eclipse.
local Util = require("HeroisFichaUtil.lua")
local Rolagens = {}

-- Coleta os resultados dos dados e o valor imediato (modificador) de uma rolagem.
local function coletarOpsDaRolagem(rollObject)
    local dados = {}
    local soma = 0

    if rollObject == nil or rollObject.ops == nil then
        return dados, soma
    end

    for i = 1, #rollObject.ops do
        local op = rollObject.ops[i]
        if op.tipo == "dado" and op.resultados ~= nil then
            for j = 1, #op.resultados do
                dados[#dados + 1] = op.resultados[j]
            end
        elseif op.tipo == "imediato" then
            soma = soma + (tonumber(op.valor) or 0)
        end
    end

    return dados, soma
end

local function chatDaMesa(sheet)
    local mesa = Util.obterMesaDoPersonagem(sheet)
    if mesa == nil then return nil end
    return mesa.activeChat or mesa.chat
end

-- Rola um atributo: (1 + floor(|graduacao efetiva| / 2))d20 + modificador efetivo.
-- A cada 2 pontos completos de graduacao efetiva soma 1 dado extra.
-- Os valores temporarios sao somados aos valores base.
-- Graduacao efetiva positiva = vantagem; negativa = desvantagem.
function Rolagens.rolarAtributo(sheet, nomeAtributo, campoStatus, campoGraduacao, campoStatusTemp, campoGraduacaoTemp, prefixo, modExtra, gradExtra)
    if sheet == nil then return end

    local graduacaoEfetiva = (tonumber(sheet[campoGraduacao]) or 0) + (tonumber(sheet[campoGraduacaoTemp]) or 0) + (tonumber(gradExtra) or 0)
    local dadosExtras = math.floor(math.abs(graduacaoEfetiva) / 2)
    local usarMenor = graduacaoEfetiva < 0 and dadosExtras > 0

    local chat = chatDaMesa(sheet)
    if chat == nil then return end

    local modificador = (tonumber(sheet[campoStatus]) or 0) + (tonumber(sheet[campoStatusTemp]) or 0) + (tonumber(modExtra) or 0)
    local rolagem = Firecast.interpretarRolagem(tostring(modificador))
    if not rolagem.possuiAlgumDado then
        rolagem = Firecast.interpretarRolagem((dadosExtras + 1) .. "d20"):concatenar(rolagem)
    end

    local mensagem
    local referencia = Util.referenciaDoIndividuo(sheet)
    local inicio = ""
    if prefixo ~= nil and tostring(prefixo) ~= "" then
        inicio = tostring(prefixo) .. " - "
    end
    if dadosExtras == 0 then
        mensagem = "[§K1]" .. inicio .. nomeAtributo .. " " .. referencia
    elseif usarMenor then
        mensagem = "[§K5]" .. inicio .. "Desvantagem em " .. nomeAtributo .. " " .. referencia
    else
        mensagem = "[§K3]" .. inicio .. "Vantagem em " .. nomeAtributo .. " " .. referencia
    end

    local promise = chat:asyncRoll(rolagem, mensagem)
    local _, rollObject = await(promise)

    local dados, soma = coletarOpsDaRolagem(rollObject)
    table.sort(dados)

    local dadoEscolhido
    if usarMenor then
        dadoEscolhido = tonumber(dados[1]) or 0
    else
        dadoEscolhido = tonumber(dados[#dados]) or 0
    end

    local valorDado = math.floor(dadoEscolhido)
    local valorSoma = math.floor(tonumber(soma) or 0)
    local resultadoFinal = math.floor(valorDado + valorSoma)
    -- Espaco antes do ")" final: senao um modificador terminado em 8
    -- (ex.: "+ 8)") vira o emote de oculos de sol do chat.
    local sinalSoma = (valorSoma >= 0) and "+" or "-"
    chat:enviarMensagem("[§K10]Resultado: [§K1]" .. resultadoFinal .. " ( " .. valorDado .. " " .. sinalSoma .. " " .. math.abs(valorSoma) .. " )")
end

-- Rola uma pericia: (|bonus efetivo| + 1)d6. Bonus efetivo negativo gera aviso no chat.
-- O bonus temporario e somado ao bonus base.
function Rolagens.rolarPericiaPorValores(sheet, nomePericia, bonusBase, bonusTemp)
    if sheet == nil then return end

    local bonus = (tonumber(bonusBase) or 0) + (tonumber(bonusTemp) or 0)
    local chat = chatDaMesa(sheet)
    if chat == nil then return end

    local rolagem = Firecast.interpretarRolagem((math.abs(bonus) + 1) .. "d6")

    local mensagem
    local referencia = Util.referenciaDoIndividuo(sheet)
    if bonus == 0 then
        mensagem = "[§K1]" .. nomePericia .. " " .. referencia
    elseif bonus > 0 then
        mensagem = "[§K3]Vantagem em " .. nomePericia .. " " .. referencia
    else
        mensagem = "[§K4]Desvantagem em " .. nomePericia .. " " .. referencia
    end

    local promise = chat:asyncRoll(rolagem, mensagem)
    await(promise)

    if bonus < 0 then
        chat:enviarMensagem("[§K5]Perícia falhou por estar negativa.")
    end
end

function Rolagens.rolarPericia(sheet, nomePericia, campoPericia, campoPericiaTemp)
    if sheet == nil then return end
    Rolagens.rolarPericiaPorValores(sheet, nomePericia, sheet[campoPericia], sheet[campoPericiaTemp])
end

-- Chaves usadas pelo seletor de atributo: nome exibido e campos da ficha.
local ATRIBUTOS = {
    forca = {"Força", "status_forca", "graduacao_forca", "status_temp_forca", "graduacao_temp_forca"},
    agilidade = {"Agilidade", "status_agilidade", "graduacao_agilidade", "status_temp_agilidade", "graduacao_temp_agilidade"},
    luta = {"Luta", "status_luta", "graduacao_luta", "status_temp_luta", "graduacao_temp_luta"},
    vigor = {"Vigor", "status_vigor", "graduacao_vigor", "status_temp_vigor", "graduacao_temp_vigor"},
    prontidao = {"Prontidão", "status_prontidao", "graduacao_prontidao", "status_temp_prontidao", "graduacao_temp_prontidao"},
    destreza = {"Destreza", "status_destreza", "graduacao_destreza", "status_temp_destreza", "graduacao_temp_destreza"},
    intelecto = {"Intelecto", "status_intelecto", "graduacao_intelecto", "status_temp_intelecto", "graduacao_temp_intelecto"},
    presenca = {"Presença", "status_presenca", "graduacao_presenca", "status_temp_presenca", "graduacao_temp_presenca"},
}

function Rolagens.rolarAtributoPorChave(sheet, chave, prefixo, modExtra, gradExtra)
    local atributo = ATRIBUTOS[chave]
    if atributo == nil then return false end

    Rolagens.rolarAtributo(sheet, atributo[1], atributo[2], atributo[3], atributo[4], atributo[5], prefixo, modExtra, gradExtra)
    return true
end

return Rolagens
