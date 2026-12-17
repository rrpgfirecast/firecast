-- Utilitarios da aba de inventario da ficha Herois do Eclipse.
local Inventario = {}

function Inventario.quantidade(valor, maximo)
    local n = math.floor(tonumber(valor) or 0)
    if n < 0 then n = 0 end
    if maximo ~= nil and n > maximo then n = maximo end
    return n
end

-- Liga/desliga os blocos "prefixo1", "prefixo2"... conforme a quantidade.
function Inventario.atualizarBlocos(form, quantidade, prefixo, maximo)
    if form == nil then return 0 end

    local qtd = Inventario.quantidade(quantidade, maximo)
    for i = 1, maximo do
        local nome = prefixo .. i
        local bloco = form[nome]
        if bloco == nil and form.findControlByName ~= nil then
            bloco = form:findControlByName(nome)
        end
        if bloco ~= nil then
            bloco.visible = i <= qtd
        end
    end
    return qtd
end

function Inventario.recalcularAltura(form, layoutConteudo, ctrlPadding, extra)
    if form == nil or layoutConteudo == nil then return end

    local altura = layoutConteudo.height or 0
    local padding = (ctrlPadding and ctrlPadding.padding) or {}
    altura = altura + (padding.top or 0) + (padding.bottom or 0) + (extra or 0)

    if form.height ~= altura then
        form.height = altura
    end
end

-- Invalida a grade e recalcula a altura depois que o layout terminar.
function Inventario.agendarRecalculo(form, layoutConteudo, ctrlPadding, extra, atraso)
    if form == nil or layoutConteudo == nil then return end

    if layoutConteudo.grid ~= nil then
        pcall(function() layoutConteudo.grid:invalidate() end)
    end

    local tentativas = 0
    local function recalcular()
        if (layoutConteudo.height or 0) <= 0 and tentativas < 5 then
            tentativas = tentativas + 1
            if setTimeout ~= nil then
                setTimeout(recalcular, 30)
                return
            end
        end

        pcall(function()
            Inventario.recalcularAltura(form, layoutConteudo, ctrlPadding, extra)
        end)
    end

    if setTimeout ~= nil then
        setTimeout(recalcular, atraso or 10)
    else
        recalcular()
    end
end

return Inventario
