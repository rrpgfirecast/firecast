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
    local codinome = sheet and sheet.codinome_personagem or nil
    if codinome == nil or codinome == "" then
        return "de Indivíduo(a)"
    end
    return Util.artigoDoIndividuo(sheet) .. " " .. codinome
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
