-- Fachada dos modulos da ficha Herois do Eclipse.
-- O LFM usa esta fachada para registrar os eventos da ficha.
local Cores = require("HeroisFichaCores.lua")
local Barras = require("HeroisFichaBarras.lua")
local Rolagens = require("HeroisFichaRolagens.lua")
local Pericias = require("HeroisFichaPericias.lua")

local Ficha = {}

-- getSheet e uma funcao porque o objeto "sheet" so e atribuido depois
-- que o formulario e criado.
function Ficha.novo(getSheet)
    local api = {}
    local cores = Cores.novo(getSheet)
    local barras = Barras.novo()

    function api.rolarAtributo(nomeAtributo, campoStatus, campoGraduacao, campoStatusTemp, campoGraduacaoTemp)
        return Rolagens.rolarAtributo(getSheet(), nomeAtributo, campoStatus, campoGraduacao, campoStatusTemp, campoGraduacaoTemp)
    end

    function api.rolarPericia(nomePericia, campoPericia, campoPericiaTemp)
        return Rolagens.rolarPericia(getSheet(), nomePericia, campoPericia, campoPericiaTemp)
    end

    function api.aplicarCores(form) return cores.aplicar(form) end
    function api.aoMudarCor(form) return cores.aoMudar(form) end
    function api.aplicarPaletaPronta(form, chave) return cores.aplicarPaletaPronta(form, chave) end
    function api.abrirCores(form) return cores.abrir(form) end
    function api.fecharCores(form) return cores.fechar(form) end
    function api.abrirPericias(form) return Pericias.abrir(form, getSheet()) end
    function api.fecharPericias(form) return Pericias.fechar(form) end

    function api.atualizarBarras(form) return barras.atualizar(form, getSheet()) end
    function api.aoMudarCorBarra(form) return barras.atualizar(form, getSheet()) end
    function api.editarBarra(form, indice) return barras.editar(form, getSheet(), indice) end
    function api.fecharBarras(form) return barras.fechar(form) end
    function api.salvarBarras(form) return barras.salvar(form, getSheet()) end

    return api
end

return Ficha
