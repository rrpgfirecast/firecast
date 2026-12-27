-- Funcoes utilitarias compartilhadas pela ficha Herois do Eclipse.
local Util = {}

-- Artigo de acordo com o genero: Masculino = do, Feminino = da, Nao binario = de.
function Util.artigoDoIndividuo(sheet)
    local genero = ""
    if sheet ~= nil and sheet.genero_personagem ~= nil then
        genero = string.lower(tostring(sheet.genero_personagem))
    end

    if genero == "masculino" or genero == "masc" or genero == "m" then
        return "do"
    elseif genero == "feminino" or genero == "fem" or genero == "f" then
        return "da"
    end

    return "de"
end

function Util.referenciaDoIndividuo(sheet)
    -- O modo padrao e o heroi/vilao (codinome), como ja era antes. No modo
    -- civil a referencia usa o nome da pessoa fisica.
    local preferido, outro
    if sheet ~= nil and sheet.identidade_modo == "civil" then
        preferido = sheet.nome_personagem
        outro = sheet.codinome_personagem
    else
        preferido = sheet and sheet.codinome_personagem or nil
        outro = sheet and sheet.nome_personagem or nil
    end

    local nome = preferido
    if nome == nil or nome == "" then nome = outro end
    if nome == nil or nome == "" then
        return "de Indivíduo(a)"
    end
    return Util.artigoDoIndividuo(sheet) .. " " .. nome
end

function Util.obterPersonagem(sheet)
    if sheet == nil then return nil end

    local personagem = nil
    pcall(function() personagem = Firecast.getPersonagemDe(sheet) end)
    return personagem
end

-- Retorna a mesa apenas se o jogador for dono do personagem ou mestre.
function Util.obterMesaDoPersonagem(sheet)
    if sheet == nil then return nil end

    local personagem = Util.obterPersonagem(sheet)
    if personagem == nil then return nil end

    local mesa = personagem.mesa
    if mesa == nil or mesa.meuJogador == nil then return nil end

    if (personagem.dono == mesa.meuJogador) or (mesa.meuJogador.isMestre) then
        return Firecast.getMesaDe(sheet)
    end

    return nil
end

function Util.controlePorNome(form, nome)
    if form == nil then return nil end

    local controle = form[nome]
    if controle == nil and form.findControlByName ~= nil then
        controle = form:findControlByName(nome)
    end
    return controle
end

function Util.ehMobile()
    local sys = rawget(_G, "System") or rawget(_G, "system")
    if sys == nil or sys.isMobile == nil then return false end

    local ok, resultado = pcall(function() return sys.isMobile() end)
    return ok and resultado == true
end

local function dimensoesDaTela()
    local largura, altura = 0, 0
    local sys = rawget(_G, "System") or rawget(_G, "system")

    if sys ~= nil and sys.getScreenSize ~= nil then
        pcall(function()
            local w, h = sys.getScreenSize()
            largura = tonumber(w) or 0
            altura = tonumber(h) or 0
        end)
    end

    return largura, altura
end

-- Calcula um tamanho de popup que caiba na tela e na janela da ficha.
function Util.tamanhoPopup(form, pop, larguraPadrao, alturaPadrao, larguraMinima, alturaMinima)
    larguraPadrao = tonumber(larguraPadrao) or 400
    alturaPadrao = tonumber(alturaPadrao) or 400
    larguraMinima = tonumber(larguraMinima) or 280
    alturaMinima = tonumber(alturaMinima) or 220

    local larguraTela, alturaTela = dimensoesDaTela()
    local larguraForm, alturaForm = 0, 0

    if form ~= nil then
        pcall(function()
            larguraForm = tonumber(form.width) or 0
            alturaForm = tonumber(form.height) or 0
        end)
    end

    local disponivelLargura = larguraTela > 0 and larguraTela or (larguraForm > 0 and larguraForm or larguraPadrao + 24)
    local disponivelAltura = alturaTela > 0 and alturaTela or (alturaForm > 0 and alturaForm or alturaPadrao + 24)

    if larguraForm > 0 and larguraForm < disponivelLargura then
        disponivelLargura = larguraForm
    end
    if alturaForm > 0 and alturaForm < disponivelAltura then
        disponivelAltura = alturaForm
    end

    local margemLargura = Util.ehMobile() and 12 or 16
    local margemAltura = Util.ehMobile() and 16 or 24

    local largura = math.floor(math.min(larguraPadrao, math.max(0, disponivelLargura - margemLargura)))
    local altura = math.floor(math.min(alturaPadrao, math.max(0, disponivelAltura - margemAltura)))

    local minimoLargura = math.min(larguraMinima, math.max(0, disponivelLargura - 8))
    local minimoAltura = math.min(alturaMinima, math.max(0, disponivelAltura - 8))

    if largura < minimoLargura then largura = minimoLargura end
    if altura < minimoAltura then altura = minimoAltura end

    if pop ~= nil then
        pcall(function() pop.width = largura end)
        pcall(function() pop.height = altura end)
    end

    return largura, altura
end

-- Aplica o tema no controle e em todos os ancestrais (janela principal inclusa).
function Util.aplicarTemaNaHierarquia(ctrl, tema)
    local atual = ctrl
    for _ = 1, 20 do
        if atual == nil then break end
        pcall(function() atual.theme = tema end)

        local pai = nil
        pcall(function() pai = atual.parent end)
        atual = pai
    end
end

-- Ajusta a moldura (controle pai) de uma imagem ao formato real da foto.
-- A moldura cabe dentro de larguraMaxima x alturaMaxima, mantendo a
-- proporcao da foto e ficando centralizada na celula da grade.
-- larguraMaxima = 0 usa a largura da celula.
function Util.ajustarMolduraDaImagem(imagem, larguraMaxima, alturaMaxima, minimo, tentativa)
    if imagem == nil then return end

    local larguraFoto, alturaFoto = 0, 0
    pcall(function()
        larguraFoto = tonumber(imagem.naturalWidth) or 0
        alturaFoto = tonumber(imagem.naturalHeight) or 0
    end)

    -- A foto pode ainda nao ter carregado quando o evento dispara.
    if larguraFoto <= 0 or alturaFoto <= 0 then
        tentativa = tonumber(tentativa) or 0
        if tentativa < 40 and setTimeout ~= nil then
            setTimeout(function()
                Util.ajustarMolduraDaImagem(imagem, larguraMaxima, alturaMaxima, minimo, tentativa + 1)
            end, 100)
        end
        return
    end

    local moldura, celula = nil, nil
    pcall(function()
        moldura = imagem.parent
        celula = moldura and moldura.parent or nil
    end)
    if moldura == nil then return end

    local padding = nil
    pcall(function() padding = moldura.padding end)
    padding = padding or {}
    local padEsq = tonumber(padding.left) or 0
    local padDir = tonumber(padding.right) or 0
    local padTopo = tonumber(padding.top) or 0
    local padBase = tonumber(padding.bottom) or 0

    local maxLargura = tonumber(larguraMaxima) or 0
    if maxLargura <= 0 and celula ~= nil then
        pcall(function() maxLargura = tonumber(celula.width) or 0 end)
    end
    if maxLargura <= 0 then maxLargura = 360 end

    local maxAltura = tonumber(alturaMaxima) or 0
    if maxAltura <= 0 then maxAltura = 400 end

    local larguraInterna = math.max(0, maxLargura - padEsq - padDir)
    local alturaInterna = math.max(0, maxAltura - padTopo - padBase)
    if larguraInterna <= 0 or alturaInterna <= 0 then return end

    local razao = alturaFoto / larguraFoto

    -- Maior tamanho que cabe na area mantendo a proporcao da foto.
    local largura = larguraInterna
    local altura = largura * razao
    if altura > alturaInterna then
        altura = alturaInterna
        largura = altura / razao
    end

    -- Tamanho minimo visivel, sem estourar os maximos.
    local minTam = tonumber(minimo) or 0
    if minTam > 0 and altura < minTam then
        altura = math.min(minTam, alturaInterna)
        largura = altura / razao
        if largura > larguraInterna then
            largura = larguraInterna
            altura = largura * razao
        end
    end

    largura = largura + padEsq + padDir
    altura = altura + padTopo + padBase

    local mudou = false
    local larguraAtual = tonumber(moldura.width) or 0
    local alturaAtual = tonumber(moldura.height) or 0
    if math.abs(larguraAtual - largura) > 1 then
        pcall(function() moldura.width = largura end)
        mudou = true
    end
    if math.abs(alturaAtual - altura) > 1 then
        pcall(function() moldura.height = altura end)
        mudou = true
    end

    -- Centraliza a moldura dentro da celula da grade.
    if celula ~= nil then
        local larguraCelula = tonumber(celula.width) or 0
        local alturaCelula = tonumber(celula.height) or 0

        if larguraCelula > 0 then
            local esquerda = math.max(0, (larguraCelula - largura) / 2)
            local esquerdaAtual = tonumber(moldura.left) or 0
            if math.abs(esquerdaAtual - esquerda) > 1 then
                pcall(function() moldura.left = esquerda end)
                mudou = true
            end
        end

        if alturaCelula > 0 then
            local topo = math.max(0, (alturaCelula - altura) / 2)
            local topoAtual = tonumber(moldura.top) or 0
            if math.abs(topoAtual - topo) > 1 then
                pcall(function() moldura.top = topo end)
                mudou = true
            end
        end
    end

    -- Sem mudanca de tamanho/posicao nao invalida a grade (evita ciclo).
    if not mudou then return end

    -- Invalida as grades dos ancestrais para o layout recalcular.
    local atual = moldura
    for _ = 1, 8 do
        if atual == nil then break end

        local grid = nil
        pcall(function() grid = atual.grid end)
        if grid ~= nil then pcall(function() grid:invalidate() end) end

        local pai = nil
        pcall(function() pai = atual.parent end)
        atual = pai
    end
end

-- Normaliza uma cor em hexadecimal ou nomeada (ex.: "clWhite", "red").
function Util.corValida(cor)
    if type(cor) ~= "string" then return nil end

    cor = string.gsub(cor, "%s", "")
    if cor == "" then return nil end

    local minuscula = string.lower(cor)
    if minuscula == "null" or minuscula == "none" or minuscula == "clrnone" then
        return nil
    end

    if string.sub(cor, 1, 1) ~= "#" then
        if string.match(cor, "^%a[%a%d]*$") ~= nil then
            return cor
        end
        cor = "#" .. cor
    end

    if string.match(cor, "^#%x%x%x%x%x%x") ~= nil then
        return "#" .. string.upper(string.sub(cor, 2, 7))
    end

    return nil
end

return Util
