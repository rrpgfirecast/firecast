-- Barras da mesa exibidas e editaveis pela ficha Herois do Eclipse.
local Util = require("HeroisFichaUtil.lua")
local Cores = require("HeroisFichaCores.lua")
local Tema = require("HeroisTema.lua")
local Barras = {}

local CORES_BARRA_PADRAO = {"#E5484D", "#3E8BFF", "#4CC38A", "#cec9c1"}
local CAMPOS_COR_BARRA = {"barra_cor_1", "barra_cor_2", "barra_cor_3", "barra_cor_4"}
local CONTROLES_BARRA = {"barraMesa1", "barraMesa2", "barraMesa3", "barraMesa4"}
local TEXTOS_BARRA = {"barraMesaTexto1", "barraMesaTexto2", "barraMesaTexto3", "barraMesaTexto4"}
local NOMES_BARRA = {"Vida", "Mana", "Vigor", "Sanidade"}

local function corDaBarra(sheet, indice)
    local cor = nil
    if sheet ~= nil then
        cor = Util.corValida(sheet[CAMPOS_COR_BARRA[indice]])
    end
    return cor or CORES_BARRA_PADRAO[indice]
end

-- Resolve o alvo das barras: modo "principal" (personagem principal do
-- jogador dono: le/grava tambem as barras do jogador na mesa) ou modo
-- "espelho" (NPC sem dono ou personagem secundario: barras proprias do
-- personagem, editaveis so pelo mestre). Nunca usa o meuJogador como alvo.
local function resolverAlvoDasBarras(sheet)
    local alvo = {personagem = nil, mesa = nil, dono = nil, modo = "espelho", souMestre = false}
    if sheet == nil then return alvo end

    local personagem = Util.obterPersonagem(sheet)
    alvo.personagem = personagem
    if personagem == nil then return alvo end

    local mesa = Util.obterMesaDoPersonagem(sheet)
    alvo.mesa = mesa

    local dono = nil
    pcall(function() dono = personagem.dono end)
    alvo.dono = dono

    local eu = nil
    if mesa ~= nil then
        pcall(function() eu = mesa.meuJogador or mesa.me end)
    end
    alvo.souMestre = (eu ~= nil and eu.isMestre == true)
    local souDono = (eu ~= nil and dono ~= nil and dono == eu)

    local principal = false
    if dono ~= nil then
        local pp, cod, objId = nil, nil, nil
        pcall(function() pp = tonumber(dono.personagemPrincipal) end)
        pcall(function() cod = tonumber(personagem.codigoInterno) end)
        pcall(function() objId = tonumber(personagem.objectID) end)
        if pp ~= nil and pp ~= 0 and (cod ~= nil or objId ~= nil) then
            principal = (pp == cod) or (pp == objId)
        else
            principal = souDono
        end
    end

    alvo.modo = principal and "principal" or "espelho"
    return alvo
end

-- Le os valores atuais/maximos das 4 barras. No modo principal prioriza o
-- jogador dono (com o espelho do personagem como fallback); no modo
-- espelho le so o espelho do personagem.
local function lerValoresDasBarras(sheet, alvo)
    if alvo == nil then alvo = resolverAlvoDasBarras(sheet) end

    local valores = {}
    local personagem = alvo.personagem
    local dono = alvo.dono

    for i = 1, 4 do
        local valorJogador, maximoJogador = nil, nil
        local valorPersonagem, maximoPersonagem = nil, nil

        if personagem ~= nil then
            if alvo.modo == "principal" and dono ~= nil and dono.getBarValue ~= nil then
                pcall(function()
                    valorJogador, maximoJogador = dono:getBarValue(i)
                end)
            end

            pcall(function()
                valorPersonagem = tonumber(personagem["bar" .. (i - 1) .. "Val"])
                maximoPersonagem = tonumber(personagem["bar" .. (i - 1) .. "Max"])
            end)
        end

        valorJogador = tonumber(valorJogador)
        maximoJogador = tonumber(maximoJogador)
        valorPersonagem = tonumber(valorPersonagem)
        maximoPersonagem = tonumber(maximoPersonagem)

        local valor = 0
        local maximo = 0

        if alvo.modo == "espelho" then
            valor = valorPersonagem or 0
            maximo = maximoPersonagem or 0
        elseif valorJogador ~= nil or maximoJogador ~= nil then
            valor = valorJogador or 0
            maximo = maximoJogador or 0
            -- Se o jogador ainda nao tem a barra, usa o espelho do personagem.
            if maximo <= 0 and (maximoPersonagem or 0) > 0 then
                valor = valorPersonagem or 0
                maximo = maximoPersonagem
            end
            -- Vida temporaria: o espelho guarda atual acima do maximo,
            -- mas a barra do jogador na mesa e limitada ao maximo.
            if i == 1 and valorPersonagem ~= nil and maximoPersonagem ~= nil and maximoPersonagem == maximo and valorPersonagem > valor then
                valor = valorPersonagem
            end
        elseif valorPersonagem ~= nil or maximoPersonagem ~= nil then
            valor = valorPersonagem or 0
            maximo = maximoPersonagem or 0
        end

        valores[i] = {valor = valor, maximo = maximo}
    end

    return valores, personagem
end

local function avisar(texto)
    local api = Dialogs
    if api ~= nil and api.alert ~= nil then
        pcall(function() api.alert(texto) end)
        return
    end
    if showMessage ~= nil then
        pcall(function() showMessage(texto) end)
    end
end

-- Avalia uma conta simples (+ - * / e parenteses) sem usar loadstring.
local function calcularExpressao(texto)
    local pos = 1
    local tamanho = #texto
    local analisarExpressao, analisarTermo

    local function pularEspacos()
        while pos <= tamanho do
            local c = string.sub(texto, pos, pos)
            if c == " " or c == "\t" or c == "\n" then
                pos = pos + 1
            else
                break
            end
        end
    end

    local function analisarFator()
        pularEspacos()
        local c = string.sub(texto, pos, pos)
        if c == "(" then
            pos = pos + 1
            local valor = analisarExpressao()
            if valor == nil then return nil end
            pularEspacos()
            if string.sub(texto, pos, pos) ~= ")" then return nil end
            pos = pos + 1
            return valor
        end
        if c == "+" or c == "-" then
            pos = pos + 1
            local valor = analisarFator()
            if valor == nil then return nil end
            if c == "-" then return -valor end
            return valor
        end

        local inicio = pos
        while pos <= tamanho do
            local ch = string.sub(texto, pos, pos)
            if ch == "." or string.find(ch, "%d") then
                pos = pos + 1
            else
                break
            end
        end
        if pos == inicio then return nil end
        return tonumber(string.sub(texto, inicio, pos - 1))
    end

    analisarTermo = function()
        local valor = analisarFator()
        if valor == nil then return nil end
        while true do
            pularEspacos()
            local op = string.sub(texto, pos, pos)
            if op == "*" or op == "/" then
                pos = pos + 1
                local outro = analisarFator()
                if outro == nil then return nil end
                if op == "*" then
                    valor = valor * outro
                else
                    if outro == 0 then return nil end
                    valor = valor / outro
                end
            else
                break
            end
        end
        return valor
    end

    analisarExpressao = function()
        local valor = analisarTermo()
        if valor == nil then return nil end
        while true do
            pularEspacos()
            local op = string.sub(texto, pos, pos)
            if op == "+" or op == "-" then
                pos = pos + 1
                local outro = analisarTermo()
                if outro == nil then return nil end
                if op == "+" then
                    valor = valor + outro
                else
                    valor = valor - outro
                end
            else
                break
            end
        end
        return valor
    end

    local valor = analisarExpressao()
    if valor == nil then return nil end
    pularEspacos()
    if pos <= tamanho then return nil end
    return valor
end

-- Converte o texto de um campo em numero. Valores comecando com + ou -
-- (ex.: "-8", "+5") sao ajustes sobre o valor original; o restante e uma
-- conta/valor absoluto (ex.: "12", "10+5", "2*8").
local function lerNumeroDoCampo(controle, valorOriginal)
    if controle == nil then return nil end

    local texto = tostring(controle.text or "")
    texto = string.gsub(texto, "%s", "")
    texto = string.gsub(texto, ",", ".")
    if texto == "" then return nil end

    local primeiro = string.sub(texto, 1, 1)
    local relativo = (primeiro == "+" or primeiro == "-")

    local numero = calcularExpressao(texto)
    if numero == nil then return nil end

    if relativo then
        numero = (tonumber(valorOriginal) or 0) + numero
    end
    return numero
end

-- Cria uma instancia com o estado das barras para uma ficha.
function Barras.novo()
    local api = {}
    local formDaFicha = nil
    local cacheFormulario = {}

    local function usarForm(form)
        if form ~= nil and form.findControlByName ~= nil then
            formDaFicha = form
            return form
        end
        return formDaFicha
    end

    local function obterPopup(form)
        return Util.controlePorNome(form, "popBarras")
    end

    -- Atualiza as 4 barrinhas do personagem com os valores atuais.
    -- Cacheia os controles por formulario e so chama setters quando o valor muda.
    function api.atualizar(form, sheet)
        form = usarForm(form)
        if form == nil then return end

        local cache = cacheFormulario[form]
        if cache == nil then
            cache = {barras = {}, textos = {}, aplicados = {}}
            for i = 1, 4 do
                cache.barras[i] = Util.controlePorNome(form, CONTROLES_BARRA[i])
                cache.textos[i] = Util.controlePorNome(form, TEXTOS_BARRA[i])
                cache.aplicados[i] = {}
            end
            cacheFormulario[form] = cache
        end

        local valores = lerValoresDasBarras(sheet, resolverAlvoDasBarras(sheet))
        local corRotulo = Cores.coresAtuais(sheet).rotulo

        for i = 1, 4 do
            local barra = cache.barras[i]
            local texto = cache.textos[i]
            local aplicado = cache.aplicados[i]
            local dados = valores[i]
            local valor = dados.valor or 0
            local maximo = dados.maximo or 0

            local maximoInteiro = math.max(1, math.floor(maximo))
            local valorInteiro = math.max(0, math.min(math.floor(valor), maximoInteiro))
            local corBarra = corDaBarra(sheet, i)

            local textoBarra = tostring(math.floor(valor)) .. " / " .. tostring(math.floor(maximo))
            if i == 1 and valor > maximo then
                textoBarra = textoBarra .. " (+" .. tostring(math.floor(valor - maximo)) .. " temp)"
            end

            if barra ~= nil then
                if aplicado.cor ~= corBarra then
                    if pcall(function() barra.color = corBarra end) then aplicado.cor = corBarra end
                end
                if aplicado.maximo ~= maximoInteiro then
                    if pcall(function() barra.max = maximoInteiro end) then aplicado.maximo = maximoInteiro end
                end
                if aplicado.valor ~= valorInteiro then
                    if pcall(function() barra.value = valorInteiro end) then aplicado.valor = valorInteiro end
                end
            end

            if texto ~= nil then
                if aplicado.corRotulo ~= corRotulo then
                    if pcall(function() texto.fontColor = corRotulo end) then aplicado.corRotulo = corRotulo end
                end
                if aplicado.texto ~= textoBarra then
                    if pcall(function() texto.text = textoBarra end) then aplicado.texto = textoBarra end
                end
            end
        end
    end

    local function preencherPopup(form, sheet, indice, alvo)
        local pop = obterPopup(form)
        if pop == nil then return nil end

        -- Aplica a paleta atual antes de destacar a barra clicada.
        pcall(function() Tema.aplicar(pop, sheet) end)

        local valores = lerValoresDasBarras(sheet, alvo)
        local cores = Cores.coresAtuais(sheet)

        for i = 1, 4 do
            local dados = valores[i]
            local nome = Util.controlePorNome(form, "lblBarraNome" .. i)
            local atualEdit = Util.controlePorNome(form, "edBarraAtual" .. i)
            local maxEdit = Util.controlePorNome(form, "edBarraMax" .. i)

            if nome ~= nil then nome.text = NOMES_BARRA[i] end
            if atualEdit ~= nil then atualEdit.text = tostring(math.floor(dados.valor)) end
            if maxEdit ~= nil then maxEdit.text = tostring(math.floor(dados.maximo)) end

            local cor = corDaBarra(sheet, i)
            local faixa = Util.controlePorNome(form, "acBarra" .. i)
            if faixa ~= nil then pcall(function() faixa.color = cor end) end

            local linha = Util.controlePorNome(form, "rowBarra" .. i)
            if linha ~= nil then
                local corBorda = (i == indice) and cor or cores.borda
                pcall(function() linha.strokeColor = corBorda end)
            end
        end

        return pop
    end

    function api.editar(form, sheet, indice)
        form = usarForm(form)
        if form == nil then return end

        local alvo = resolverAlvoDasBarras(sheet)
        if alvo.personagem == nil then
            avisar("Nao foi possivel localizar o personagem desta ficha para editar as barras.")
            return
        end

        if alvo.mesa == nil then
            avisar("Abra esta ficha dentro da mesa, como dono do personagem ou mestre, para editar as barras.")
            return
        end

        -- Sem dono (NPC) ou ficha secundaria: so o mestre edita, pelo espelho.
        if alvo.modo == "espelho" and not alvo.souMestre then
            avisar("So o mestre pode editar as barras desta ficha (sem dono ou nao e o personagem principal).")
            return
        end

        indice = tonumber(indice) or 1
        local pop = preencherPopup(form, sheet, indice, alvo)
        if pop ~= nil then
            Util.tamanhoPopup(form, pop, 440, 340, 300, 340)
            pcall(function() pop:show("center") end)
        end
    end

    function api.fechar(form)
        form = usarForm(form)
        if form == nil then return end

        local pop = obterPopup(form)
        if pop ~= nil then
            pcall(function() pop:close() end)
        end
    end

    function api.salvar(form, sheet)
        form = usarForm(form)
        if form == nil then return end

        local alvo = resolverAlvoDasBarras(sheet)
        local personagem = alvo.personagem
        if personagem == nil then
            avisar("Nao foi possivel localizar o personagem desta ficha para salvar as barras.")
            return
        end

        if alvo.mesa == nil then
            avisar("Abra esta ficha dentro da mesa, como dono do personagem ou mestre, para editar as barras.")
            return
        end

        if alvo.modo == "espelho" and not alvo.souMestre then
            avisar("So o mestre pode editar as barras desta ficha (sem dono ou nao e o personagem principal).")
            return
        end

        -- No modo principal grava tambem no jogador dono. No modo espelho
        -- grava so no espelho do personagem (nunca nas barras de outra
        -- pessoa, como o fallback antigo para o meuJogador fazia).
        local dono = (alvo.modo == "principal") and alvo.dono or nil
        if personagem.asyncUpdate == nil and (dono == nil or dono.requestSetBarValue == nil) then
            avisar("Nao foi possivel localizar o personagem desta ficha para salvar as barras.")
            return
        end

        local valores = lerValoresDasBarras(sheet, alvo)
        local alteracoes = {}

        for i = 1, 4 do
            local atualEdit = Util.controlePorNome(form, "edBarraAtual" .. i)
            local maxEdit = Util.controlePorNome(form, "edBarraMax" .. i)
            local antigoAtual = math.floor(valores[i].valor)
            local antigoMax = math.floor(valores[i].maximo)
            local digitadoAtual = lerNumeroDoCampo(atualEdit, antigoAtual)
            local digitadoMax = lerNumeroDoCampo(maxEdit, antigoMax)

            if digitadoAtual == nil or digitadoMax == nil then
                avisar("Informe um valor ou conta valida (ex.: +5, -8, 10+5) para a barra de " .. NOMES_BARRA[i] .. ".")
                return
            end

            if digitadoAtual < 0 or digitadoMax < 0 then
                avisar("Os valores da barra de " .. NOMES_BARRA[i] .. " nao podem ficar negativos.")
                return
            end

            local novoAtual = math.floor(digitadoAtual)
            local novoMax = math.floor(digitadoMax)

            if novoAtual ~= antigoAtual or novoMax ~= antigoMax then
                if novoMax < 1 then
                    avisar("O maximo da barra de " .. NOMES_BARRA[i] .. " deve ser pelo menos 1.")
                    return
                end
                -- Vida (1) aceita atual acima do maximo: e a vida temporaria,
                -- guardada no espelho do personagem. As demais barras limitam.
                if novoAtual > novoMax and i ~= 1 then novoAtual = novoMax end
                alteracoes[#alteracoes + 1] = {
                    indice = i,
                    atual = novoAtual,
                    maximo = novoMax,
                }
            end
        end

        local falhas = {}
        if #alteracoes > 0 then
            -- Atualiza as barras do personagem (espelho usado pela ficha e
            -- pelos avatares da mesa).
            local mudancasPersonagem = {}
            for _, alteracao in ipairs(alteracoes) do
                local campoIndice = alteracao.indice - 1
                mudancasPersonagem["bar" .. campoIndice .. "Val"] = alteracao.atual
                mudancasPersonagem["bar" .. campoIndice .. "Max"] = alteracao.maximo
            end
            if personagem.asyncUpdate ~= nil then
                local ok, erro = pcall(function() personagem:asyncUpdate(mudancasPersonagem) end)
                if not ok then falhas[#falhas + 1] = tostring(erro) end
            end

            -- Atualiza tambem as barras do jogador na mesa (API oficial),
            -- apenas no modo principal (silencioso, sem mensagem no chat).
            if alvo.modo == "principal" and dono ~= nil and dono.requestSetBarValue ~= nil then
                for _, alteracao in ipairs(alteracoes) do
                    -- Na mesa a barra nao passa do maximo: o excedente de
                    -- vida temporaria fica so no espelho/ficha.
                    local valorJogador = alteracao.atual
                    if alteracao.indice ~= 1 and valorJogador > alteracao.maximo then
                        valorJogador = alteracao.maximo
                    end
                    local ok, erro = pcall(function()
                        dono:requestSetBarValue(alteracao.indice, valorJogador, alteracao.maximo)
                    end)
                    if not ok then falhas[#falhas + 1] = tostring(erro) end
                end
            end
        end

        local pop = obterPopup(form)
        if pop ~= nil then pcall(function() pop:close() end) end

        if #falhas > 0 and (alvo.modo == "espelho" or #falhas >= #alteracoes) then
            avisar("Nao foi possivel salvar as barras: " .. tostring(falhas[1] or "erro desconhecido"))
        end

        if setTimeout ~= nil then
            local function atualizarDepois()
                pcall(function() api.atualizar(form, sheet) end)
            end
            setTimeout(atualizarDepois, 350)
            setTimeout(atualizarDepois, 1100)
        end
    end

    return api
end

return Barras
