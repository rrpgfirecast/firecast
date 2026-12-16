-- Zona Morta 1.2: dados do livro e regras da ficha (gerado automaticamente)
local ZM = {}

ZM.pericias = {
  {key="acrobacia", nome="Acrobacia", atr="agi", obs="C"},
  {key="adestramento", nome="Adestramento", atr="pre", obs="T"},
  {key="artes", nome="Artes", atr="pre", obs="T"},
  {key="atletismo", nome="Atletismo", atr="for", obs=""},
  {key="atualidades", nome="Atualidades", atr="int", obs=""},
  {key="ciencias", nome="Ciências", atr="int", obs="T"},
  {key="crime", nome="Crime", atr="agi", obs="T C K"},
  {key="diplomacia", nome="Diplomacia", atr="pre", obs=""},
  {key="enganacao", nome="Enganação", atr="pre", obs="K"},
  {key="fortitude", nome="Fortitude", atr="vig", obs=""},
  {key="furtividade", nome="Furtividade", atr="agi", obs="C"},
  {key="iniciativa", nome="Iniciativa", atr="agi", obs=""},
  {key="intimidacao", nome="Intimidação", atr="pre", obs=""},
  {key="intuicao", nome="Intuição", atr="pre", obs=""},
  {key="investigacao", nome="Investigação", atr="int", obs=""},
  {key="luta", nome="Luta", atr="for", obs=""},
  {key="medicina", nome="Medicina", atr="int", obs="K"},
  {key="percepcao", nome="Percepção", atr="pre", obs=""},
  {key="pilotagem", nome="Pilotagem", atr="agi", obs="T"},
  {key="pontaria", nome="Pontaria", atr="agi", obs=""},
  {key="profissao", nome="Profissão", atr="int", obs="T"},
  {key="reflexos", nome="Reflexos", atr="agi", obs=""},
  {key="religiao", nome="Religião", atr="pre", obs="T"},
  {key="sobrevivencia", nome="Sobrevivência", atr="int", obs=""},
  {key="tatica", nome="Tática", atr="int", obs="T"},
  {key="tecnologia", nome="Tecnologia", atr="int", obs="T K"},
  {key="vontade", nome="Vontade", atr="pre", obs=""},
}
ZM.origens = {
  {nome="Acadêmico", pericias="Ciências, Investigação", poder_nome="Saber é Poder", poder="Saber é Poder. Ao testar Intelecto, gaste 2 PE para +5 no teste."},
  {nome="Agente de Saúde", pericias="Intuição, Medicina", poder_nome="Técnica Medicinal", poder="Técnica Medicinal. Ao curar alguém, soma seu Intelecto ao total de PV curados."},
  {nome="Ambulante", pericias="Diplomacia, Percepção", poder_nome="Olho no Freguês", poder="Olho no Freguês. Origem de Zona Morta. Ao regatear, gaste 2 PE para +5 no teste. Uma vez por sessão, vende um item de categoria II ou menor a 50% do preço, em vez de 40%."},
  {nome="Amnésico", pericias="Duas à escolha do mestre", poder_nome="Vislumbres do Passado", poder="Vislumbres do Passado. Uma vez por sessão, Intelecto (DT 10) para reconhecer lugares e pessoas; se passar, recebe 1d4 PE temporários e uma informação útil."},
  {nome="Artista", pericias="Artes, Enganação", poder_nome="Magnum Opus", poder="Magnum Opus. Uma vez por sessão, uma pessoa em cena de interação o reconhece: +5 em Presença e perícias de Presença contra ela."},
  {nome="Atleta", pericias="Acrobacia, Atletismo", poder_nome="110%", poder="110%. Em testes de Força ou Agilidade (exceto Luta e Pontaria), gaste 2 PE para +5."},
  {nome="Bombeiro", pericias="Atletismo, Fortitude", poder_nome="Resgate", poder="Resgate. Origem de Zona Morta. Carregar ou arrastar um aliado caído não reduz seu deslocamento; +5 em Fortitude contra fumaça, calor e fogo."},
  {nome="Caçador", pericias="Pontaria, Sobrevivência", poder_nome="Rastro Fresco", poder="Rastro Fresco. Origem de Zona Morta. Em Sobrevivência para rastrear ou caçar, gaste 2 PE para +5. Cada caça bem-sucedida rende 1 ração a mais."},
  {nome="Catador", pericias="Percepção, Sobrevivência", poder_nome="Olho de Sucata", poder="Olho de Sucata. Origem de Zona Morta. Uma vez por local saqueado, um achado comum também rende 1 peça de construção."},
  {nome="Chef", pericias="Fortitude, Profissão (cozinheiro)", poder_nome="Ingrediente Secreto", poder="Ingrediente Secreto. No acampamento, quem fez Alimentar-se com você recebe os benefícios de dois pratos."},
  {nome="Coveiro", pericias="Medicina, Vontade", poder_nome="Estômago Forte", poder="Estômago Forte. Origem de Zona Morta. +5 nos testes de estresse de Horror causados por corpos e mortos, e +5 para coletar amostras."},
  {nome="Criminoso", pericias="Crime, Furtividade", poder_nome="O Crime Compensa", poder="O Crime Compensa. No fim da sessão, escolha um item achado: na próxima, ele não ocupa espaço no inventário."},
  {nome="Desgarrado", pericias="Fortitude, Sobrevivência", poder_nome="Calejado", poder="Calejado. +1 PV para cada 15% de NSA. (No Ordem é +1 por 5%; reduzido em Zona Morta, veja o aviso abaixo.)"},
  {nome="Entregador", pericias="Atletismo, Pilotagem", poder_nome="Conhece o Atalho", poder="Conhece o Atalho. Origem de Zona Morta. Guiando o grupo nos anéis 1 e 2, a chance de evento de rota cai 10 pontos."},
  {nome="Engenheiro", pericias="Profissão, Tecnologia", poder_nome="Ferramenta Favorita", poder="Ferramenta Favorita. Um item à escolha (exceto armas) conta como uma categoria abaixo para você."},
  {nome="Ex-fanático", pericias="Religião, Enganação", poder_nome="Conhece a Seita", poder="Conhece a Seita. Conhece códigos e rituais de seitas: +5 em Religião e Diplomacia com membros delas. Uma vez por sessão, ao falhar em Vontade, repita o teste. (Troca Ocultismo por Enganação.)"},
  {nome="Executivo", pericias="Diplomacia, Profissão", poder_nome="Processo Otimizado", poder="Processo Otimizado. Em testes estendidos ou ao revisar documentos, gaste 2 PE para +5."},
  {nome="Investigador", pericias="Investigação, Percepção", poder_nome="Faro para Saque", poder="Faro para Saque. Uma vez por cena, gaste 1 PE para +5 num teste de vasculhar."},
  {nome="Lutador", pericias="Luta, Reflexos", poder_nome="Mão Pesada", poder="Mão Pesada. +2 nas rolagens de dano corpo a corpo."},
  {nome="Magnata", pericias="Diplomacia, Pilotagem", poder_nome="Reserva Escondida", poder="Reserva Escondida. No início de cada sessão, o mestre libera um item de categoria I que você tinha guardado (cofre, carro, bunker). Ele não ocupa espaço no inventário até ser usado."},
  {nome="Mercenário", pericias="Iniciativa, Intimidação", poder_nome="Posição de Combate", poder="Posição de Combate. No primeiro turno de cada cena de ação, gaste 2 PE para uma ação de movimento adicional."},
  {nome="Militar", pericias="Pontaria, Tática", poder_nome="Para Bellum", poder="Para Bellum. +2 nas rolagens de dano com armas de fogo."},
  {nome="Motorista", pericias="Pilotagem, Percepção", poder_nome="Pé na Tábua", poder="Pé na Tábua. Origem de Zona Morta. +2 em Pilotagem e dirige veículos improvisados sem penalidade."},
  {nome="Músico de Rua", pericias="Artes, Diplomacia", poder_nome="Roda de Violão", poder="Roda de Violão. Origem de Zona Morta. Uma vez por noite de acampamento, toca para o grupo: quem ouve recupera +1 de Estresse (conta como o item de conforto do dia), e a noite tem +1 de Alerta. Gaste 2 PE para +5 em Artes ou Diplomacia ao distrair ou acalmar alguém."},
  {nome="Operário", pericias="Fortitude, Profissão", poder_nome="Ferramenta de Trabalho", poder="Ferramenta de Trabalho. Uma arma simples ou tática que sirva de ferramenta: +1 em ataque, dano e margem de ameaça com ela."},
  {nome="Pichador", pericias="Atletismo, Furtividade", poder_nome="Leitura de Muro", poder="Leitura de Muro. Origem de Zona Morta. Lê marcas de bandos sem teste. Uma vez por cena, gaste 2 PE para +5 em Atletismo (escalar) ou em Furtividade na cidade."},
  {nome="Policial", pericias="Percepção, Pontaria", poder_nome="Patrulha", poder="Patrulha. +2 na Defesa."},
  {nome="Presidiário", pericias="Luta, Crime", poder_nome="Lei da Cadeia", poder="Lei da Cadeia. Origem de Zona Morta. +2 nas rolagens de dano com armas improvisadas, e elas não quebram no 1 natural."},
  {nome="Professor", pericias="Diplomacia, Atualidades", poder_nome="Turma", poder="Turma. Origem de Zona Morta. Seu Cuidado em grupo recupera +2 de Estresse. Fora de combate, gaste 2 PE para dar +5 no teste de um aliado que você orienta."},
  {nome="Radioamador", pericias="Tecnologia, Atualidades", poder_nome="Ouvido no Dial", poder="Ouvido no Dial. Origem de Zona Morta. +5 em testes com rádios. Com um rádio que funcione, uma vez por sessão sintoniza uma informação útil à escolha do mestre: uma rota livre, um estoque ou uma horda em movimento."},
  {nome="Religioso", pericias="Religião, Vontade", poder_nome="Acalentar", poder="Acalentar. +5 em Religião para acalmar; quem você acalma recebe 1d6 + Presença PE temporários até o fim da cena."},
  {nome="Servidor Público", pericias="Intuição, Vontade", poder_nome="Espírito Cívico", poder="Espírito Cívico. Ao ajudar, gaste 1 PE para aumentar em +2 o bônus concedido."},
  {nome="Teórico da Conspiração", pericias="Investigação, Sobrevivência", poder_nome="Eu Já Sabia", poder="Eu Já Sabia. Você previa o colapso: +5 em Vontade contra medo (inclui o Grito do Gritador) e começa cada sessão com uma ração e uma água extras."},
  {nome="T.I.", pericias="Investigação, Tecnologia", poder_nome="Motor de Busca", poder="Motor de Busca. Com terminal ou rádio funcional, gaste 2 PE para trocar um teste qualquer por Tecnologia."},
  {nome="Trabalhador Rural", pericias="Adestramento, Sobrevivência", poder_nome="Desbravador", poder="Desbravador. Em Adestramento ou Sobrevivência, gaste 2 PE para +5; ignora a penalidade de terreno difícil."},
  {nome="Trambiqueiro", pericias="Crime, Enganação", poder_nome="Impostor", poder="Impostor. Uma vez por cena, gaste 2 PE para trocar um teste qualquer por Enganação."},
  {nome="Universitário", pericias="Atualidades, Investigação", poder_nome="Dedicação", poder="Dedicação. +1 PE, e +1 PE adicional a cada NSA ímpar (15%, 25%…). O limite de PE por turno aumenta em 1 (não afeta DT)."},
  {nome="Vítima", pericias="Reflexos, Vontade", poder_nome="Cicatrizes", poder="Cicatrizes. +1 Saúde máxima para cada 10% de NSA (versão de Zona Morta, para não dobrar o valor da barra)."},
}
ZM.armas = {
  {nome="Coronhada", cat="—", dano="1d6/1d8", crit="x2", alcance="—", tipo="I", emp="L", esp="0", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Faca", cat="0", dano="1d6", crit="19", alcance="Curto", tipo="C", emp="L · Ág", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Martelo", cat="0", dano="2d4", crit="x2", alcance="—", tipo="I", emp="L", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Punhal", cat="0", dano="1d6", crit="x3", alcance="—", tipo="P", emp="L · Ág", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Bastão", cat="0", dano="2d4/2d6", crit="x2", alcance="—", tipo="I", emp="1M (2M)", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Machete", cat="0", dano="2d4", crit="19", alcance="—", tipo="C", emp="1M", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Lança", cat="0", dano="2d4", crit="x2", alcance="Curto", tipo="P", emp="1M", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Cajado", cat="0", dano="2d4/2d4", crit="x2", alcance="—", tipo="I", emp="2M · Ág", esp="2", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Soco inglês", cat="0", dano="1d6", crit="x2", alcance="—", tipo="I", emp="L", esp="0", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Pé de cabra", cat="0", dano="2d4", crit="x2", alcance="—", tipo="I", emp="1M", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Taco de beisebol", cat="0", dano="2d4/2d6", crit="x2", alcance="—", tipo="I", emp="1M (2M)", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Cassetete / tonfa", cat="0", dano="1d8", crit="x2", alcance="—", tipo="I", emp="1M", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Arco (flechas)", cat="0", dano="2d4", crit="x3", alcance="Médio", tipo="P", emp="2M", esp="2", pericia="pontaria", alerta=0, espalha=false, municao="flechas", nota="", pen=0},
  {nome="Besta (flechas)", cat="0", dano="2d6", crit="19", alcance="Médio", tipo="P", emp="2M", esp="2", pericia="pontaria", alerta=0, espalha=false, municao="flechas", nota="", pen=0},
  {nome="Pistola (balas curtas)", cat="I", dano="2d8", crit="18", alcance="Curto", tipo="B", emp="L", esp="1", pericia="pontaria", alerta=2, espalha=false, municao="balas curtas", nota="", pen=0},
  {nome="Revólver (balas curtas)", cat="I", dano="3d6", crit="19/x3", alcance="Curto", tipo="B", emp="L", esp="1", pericia="pontaria", alerta=2, espalha=false, municao="balas curtas", nota="", pen=0},
  {nome="Fuzil de caça (balas longas)", cat="I", dano="3d8", crit="19/x3", alcance="Médio", tipo="B", emp="2M", esp="2", pericia="pontaria", alerta=2, espalha=false, municao="balas longas", nota="", pen=0},
  {nome="Estilingue (pedras)", cat="0", dano="1d4", crit="x2", alcance="Curto", tipo="I", emp="2M", esp="1", pericia="pontaria", alerta=0, espalha=false, municao="pedras", nota="", pen=0},
  {nome="Pistola compacta (balas curtas)", cat="I", dano="2d6", crit="19", alcance="Curto", tipo="B", emp="L", esp="1", pericia="pontaria", alerta=2, espalha=false, municao="balas curtas", nota="", pen=0},
  {nome="Carabina .22 (balas curtas)", cat="I", dano="2d6", crit="19/x3", alcance="Médio", tipo="B", emp="2M", esp="2", pericia="pontaria", alerta=2, espalha=false, municao="balas curtas", nota="", pen=0},
  {nome="Machadinha", cat="0", dano="2d4", crit="x3", alcance="Curto", tipo="C", emp="L", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Nunchaku / Corrente", cat="0", dano="2d6", crit="x2", alcance="—", tipo="I", emp="L · Ág", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Espada", cat="I", dano="2d6/2d8", crit="19", alcance="—", tipo="C", emp="1M (2M)", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Florete", cat="I", dano="2d4", crit="18", alcance="—", tipo="C", emp="1M · Ág", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Machado", cat="I", dano="2d6", crit="x3", alcance="—", tipo="C", emp="1M", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Maça", cat="I", dano="3d4", crit="x2", alcance="—", tipo="I", emp="1M", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Acha", cat="I", dano="3d6", crit="x3", alcance="—", tipo="C", emp="2M", esp="2", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Gadanho", cat="I", dano="3d4", crit="x4", alcance="—", tipo="C", emp="2M", esp="2", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Katana", cat="I", dano="2d8", crit="19", alcance="—", tipo="C", emp="2M · Ág", esp="2", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Marreta", cat="I", dano="3d6", crit="x2", alcance="—", tipo="I", emp="2M", esp="2", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Montante", cat="I", dano="3d6", crit="19", alcance="—", tipo="C", emp="2M", esp="2", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Motosserra", cat="I", dano="3d10", crit="x2", alcance="—", tipo="C", emp="2M", esp="2", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Luvas com espinhos", cat="I", dano="1d8", crit="x2", alcance="—", tipo="P", emp="L", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Picareta", cat="I", dano="2d6", crit="x4", alcance="—", tipo="P", emp="2M", esp="2", pericia="luta", alerta=1, espalha=false, municao="", nota="", pen=0},
  {nome="Arco composto", cat="I", dano="2d8", crit="x3", alcance="Médio", tipo="P", emp="2M", esp="2", pericia="pontaria", alerta=0, espalha=false, municao="", nota="", pen=0},
  {nome="Balestra", cat="I", dano="3d6", crit="19", alcance="Médio", tipo="P", emp="2M", esp="2", pericia="pontaria", alerta=0, espalha=false, municao="", nota="", pen=0},
  {nome="Submetralhadora (balas curtas)", cat="I", dano="3d6", crit="19/x3", alcance="Curto", tipo="B", emp="1M", esp="1", pericia="pontaria", alerta=3, espalha=false, municao="balas curtas", nota="", pen=0},
  {nome="Espingarda (cartuchos)", cat="I", dano="6d6", crit="x3", alcance="Curto", tipo="B", emp="2M", esp="2", pericia="pontaria", alerta=3, espalha=true, municao="cartuchos", nota="", pen=0},
  {nome="Espingarda de cano duplo (cartuchos)", cat="I", dano="6d6", crit="x3", alcance="Curto", tipo="B", emp="2M", esp="2", pericia="pontaria", alerta=3, espalha=true, municao="cartuchos", nota="", pen=0},
  {nome="Fuzil de assalto (balas longas)", cat="II", dano="3d10", crit="19/x3", alcance="Médio", tipo="B", emp="2M", esp="2", pericia="pontaria", alerta=3, espalha=false, municao="balas longas", nota="", pen=0},
  {nome="Fuzil de precisão (balas longas)", cat="III", dano="4d8", crit="19/x3", alcance="Longo", tipo="B", emp="2M", esp="2", pericia="pontaria", alerta=2, espalha=false, municao="balas longas", nota="", pen=0},
  {nome="Bazuca (foguete)", cat="III", dano="12d8", crit="x2", alcance="Médio", tipo="I", emp="2M", esp="2", pericia="pontaria", alerta=4, espalha=true, municao="foguete", nota="", pen=0},
  {nome="Lança-chamas (combustível)", cat="III", dano="8d6", crit="x2", alcance="Curto", tipo="Fogo", emp="2M", esp="2", pericia="pontaria", alerta=2, espalha=true, municao="combustível", nota="", pen=0},
  {nome="Metralhadora (balas longas)", cat="II", dano="3d12", crit="19/x3", alcance="Médio", tipo="B", emp="2M", esp="2", pericia="pontaria", alerta=3, espalha=false, municao="balas longas", nota="", pen=0},
  {nome="Tábua com pregos (improvisada)", cat="0", dano="2d4", crit="x2", alcance="—", tipo="P", emp="1M", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="2d4 perfuração, x2. Crítico: sangramento leve.", pen=0},
  {nome="Bastão de arame farpado (improvisada)", cat="0", dano="2d4", crit="19", alcance="—", tipo="C", emp="1M", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="2d4 corte, 19. Ataque que acerta: Fort. DT 12 ou sangrando leve.", pen=0},
  {nome="Estilete / lâmina de serra (improvisada)", cat="0", dano="1d6", crit="19", alcance="—", tipo="C", emp="L · Ág", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="1d6 corte, 19. Leve e ágil. Silencioso.", pen=0},
  {nome="Marreta de sucata (improvisada)", cat="I", dano="2d8", crit="x2", alcance="—", tipo="I", emp="2M", esp="2", pericia="luta", alerta=1, espalha=false, municao="", nota="2d8 impacto, x2. Duas mãos.", pen=0},
  {nome="Lança de cabo de vassoura (improvisada)", cat="0", dano="1d8", crit="x2", alcance="—", tipo="P", emp="2M", esp="2", pericia="luta", alerta=1, espalha=false, municao="", nota="1d8 perfuração, x2. Alcança um alvo a até 3 m.", pen=0},
  {nome="Machado de placa de trânsito (improvisada)", cat="0", dano="1d8", crit="x3", alcance="—", tipo="C", emp="1M", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="1d8 corte, x3. A placa serve de anteparo: +1 na Defesa contra corpo a corpo.", pen=0},
  {nome="Cadeado na meia (improvisada)", cat="0", dano="1d6", crit="x2", alcance="—", tipo="I", emp="L · Ág", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="1d6 impacto, x2. Leve, ágil e escondido (Percepção DT 15 para notar).", pen=0},
  {nome="Corrente de bicicleta (improvisada)", cat="0", dano="1d8", crit="x2", alcance="—", tipo="I", emp="1M · Ág", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="1d8 impacto, x2. Ágil. +2 para desarmar e derrubar.", pen=0},
  {nome="Chave de roda (improvisada)", cat="0", dano="1d8", crit="x2", alcance="—", tipo="I", emp="1M", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="1d8 impacto, x2. Também força portas e porcas (+2, como pé de cabra).", pen=0},
  {nome="Facão de lâmina de serra (improvisada)", cat="0", dano="1d8", crit="19", alcance="—", tipo="C", emp="1M", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="1d8 corte, 19.", pen=0},
  {nome="Besta de sucata (improvisada)", cat="0", dano="2d4", crit="19", alcance="Curto", tipo="P", emp="2M", esp="2", pericia="pontaria", alerta=0, espalha=false, municao="", nota="2d4 perfuração, 19, alcance curto. Recarregar: ação de movimento.", pen=0},
  {nome="Arco de cano de PVC (improvisada)", cat="0", dano="1d6", crit="x3", alcance="Médio", tipo="P", emp="2M", esp="2", pericia="pontaria", alerta=0, espalha=false, municao="", nota="1d6 perfuração, x3, alcance médio. Silencioso.", pen=0},
  {nome="Zarabatana (improvisada)", cat="0", dano="1d4", crit="x2", alcance="Curto", tipo="P", emp="1M", esp="1", pericia="pontaria", alerta=0, espalha=false, municao="", nota="1d4 perfuração; carrega veneno. Ruído 0.", pen=0},
  {nome="Pistola de cano (zip gun) (improvisada)", cat="I", dano="2d6", crit="19", alcance="Curto", tipo="B", emp="1M", esp="1", pericia="pontaria", alerta=2, espalha=false, municao="", nota="2d6 balístico, 19, curto. Um disparo por carga. Falha em 1: trava.", pen=0},
  {nome="Pistola de pregos (improvisada)", cat="I", dano="1d8", crit="19", alcance="Curto", tipo="P", emp="2M", esp="2", pericia="pontaria", alerta=0, espalha=false, municao="", nota="1d8 perfuração, 19, alcance de 3 m. Quase silenciosa (Alerta 0). Bateria para 1 cena.", pen=0},
  {nome="Escopeta serrada (improvisada)", cat="I", dano="5d6", crit="x3", alcance="Curto", tipo="B", emp="1M", esp="1", pericia="pontaria", alerta=3, espalha=false, municao="", nota="5d6 balístico, x3, curto, uma mão. Ruído +3.", pen=0},
  {nome="Lança-chamas de spray (improvisada)", cat="0", dano="2d6", crit="x2", alcance="Curto", tipo="Fogo", emp="1M", esp="1", pericia="pontaria", alerta=2, espalha=true, municao="", nota="2d6 fogo num cone de 3 m (Reflexos DT 12 reduz à metade). Três usos. No 1 natural, a lata estoura: 1d6 em quem segura.", pen=0},
  {nome="Coquetel molotov (improvisada)", cat="0", dano="4d6", crit="x2", alcance="Curto", tipo="Fogo", emp="1M", esp="1", pericia="pontaria", alerta=2, espalha=true, municao="", nota="4d6 fogo, raio 1,5 m. Alvo em chamas (Reflexos DT 15).", pen=0},
  {nome="Bomba de cano (improvisada)", cat="I", dano="8d6", crit="x2", alcance="Curto", tipo="I", emp="1M", esp="1", pericia="pontaria", alerta=4, espalha=true, municao="", nota="8d6 impacto, raio 3 m (Reflexos DT 15 reduz). Pavio; Ruído +4.", pen=0},
  {nome="Granada de sucata (improvisada)", cat="I", dano="6d6", crit="x2", alcance="Curto", tipo="P", emp="1M", esp="1", pericia="pontaria", alerta=2, espalha=true, municao="", nota="6d6 perfuração, raio 3 m (Reflexos DT 15 reduz).", pen=0},
  {nome="Armadilha de estilhaços (improvisada)", cat="I", dano="6d6", crit="x2", alcance="Curto", tipo="P", emp="1M", esp="1", pericia="pontaria", alerta=2, espalha=false, municao="", nota="6d6 perfuração em 3 m (Reflexos DT 15). Instalar: Crime ou Tática DT 15.", pen=0},
  {nome="Desarmado (soco, chute, cabeçada)", cat="—", dano="1d3", crit="x2", alcance="—", tipo="I", emp="L", esp="0", pericia="luta", alerta=1, espalha=false, municao="", nota="Dano não letal. Sempre leve. Artista Marcial e soco inglês melhoram.", pen=0},
  {nome="Arma improvisada comum (cadeira, cano, pedra)", cat="—", dano="1d6", crit="x2", alcance="—", tipo="I", emp="1M", esp="1", pericia="luta", alerta=1, espalha=false, municao="", nota="−1d20 no ataque; quebra num 1 natural.", pen=1},
}
ZM.venenos = {
  {nome="Raticida (chumbinho)", contato="Ingestão", dt="18", efeito="Depois de 10 min: enjoado e 1d12 químico por rodada, por 1d4 rodadas"},
  {nome="Inseticida agrícola", contato="Inalação ou pele", dt="15", efeito="Enjoado e fraco até o fim da cena"},
  {nome="Clorofórmio ou éter", contato="Inalação", dt="18", efeito="Inconsciente por 1d4 × 10 min (passou: enjoado 1 rodada)"},
  {nome="Sedativo injetável", contato="Ferimento", dt="15", efeito="Inconsciente por 1d4 rodadas"},
  {nome="Anestésico veterinário", contato="Ferimento", dt="18", efeito="Lento e confuso por 1d4 rodadas"},
  {nome="Veneno de jararaca", contato="Ferimento", dt="18", efeito="1d8 químico por rodada, por 3 rodadas, e sangramento leve"},
  {nome="Escorpião amarelo", contato="Ferimento", dt="15", efeito="1d6 químico por rodada, por 3 rodadas; depois fraco por 1 hora"},
  {nome="Semente de mamona moída", contato="Ingestão", dt="20", efeito="Depois de 1 hora: 2d12 químico e debilitado por 1 dia"},
  {nome="Comigo-ninguém-pode", contato="Ingestão ou olhos", dt="12", efeito="Enjoado por 1d4 horas; nos olhos, cego por 1d4 rodadas"},
  {nome="Metanol (bebida batizada)", contato="Ingestão", dt="15", efeito="Depois de 1d4 horas: 2d6 químico e cego por 1 dia (falhou por 10: cego para sempre)"},
  {nome="Gás de cloro caseiro", contato="Inalação", dt="15", efeito="Na nuvem: 1d6 químico por rodada e enjoado"},
  {nome="Veneno de Bancada", contato="Ferimento", dt="15 + Int", efeito="2d6 químico por rodada, por 3 rodadas (Toxicologista)"},
}
ZM.fogo = {
  {nome="Chama pequena (fogueira, tocha, carro começando a queimar)", dano="Tocar ou atravessar: 1d6 de fogo", ref="DT 12 ou em chamas"},
  {nome="Poça de combustível acesa (3 m)", dano="2d6 de fogo", ref="DT 15 ou em chamas"},
  {nome="Cômodo em chamas", dano="2d6 de fogo e fumaça densa", ref="DT 15 ou em chamas"},
  {nome="Prédio, posto ou galpão em chamas", dano="4d6 de fogo e fumaça densa; a estrutura pode ceder", ref="DT 20 ou em chamas"},
}
ZM.trabalhos = {
  {nome="Horta ou criação", rende="+8 rações (com a melhoria Horta: +14)"},
  {nome="Vigia", rende="Guarnição +1 contra ataques ao abrigo"},
  {nome="Oficina", rende="1 peça de construção ou conserta 1 item"},
  {nome="Coleta no anel 1", rende="1d4 achados comuns (até o anel esgotar)"},
  {nome="Cozinha", rende="O grupo tem “Alimentar-se” todo acampamento no abrigo"},
  {nome="Cuidar de feridos", rende="Conta como Aliado Socorrista no abrigo"},
}
ZM.condicoes = {
  {key="c_abalado", nome="Abalado", desc="−1d20 em testes. Abalado de novo vira apavorado. (Medo)"},
  {key="c_agarrado", nome="Agarrado", desc="Desprevenido e imóvel; −1d20 em ataques; só ataca com armas leves. (Paralisia)"},
  {key="c_apavorado", nome="Apavorado", desc="−2d20 em perícias; deve fugir da fonte do medo. (Medo)"},
  {key="c_asfixiado", nome="Asfixiado", desc="Sem ar (afogando, garroteado, preso sem ar). Prende a respiração por Vigor rodadas (mínimo 1); depois Fortitude por rodada (DT 5, +5 por teste); falhou: inconsciente e −1d6 PV por rodada."},
  {key="c_atordoado", nome="Atordoado", desc="Desprevenido e sem ações. (Mental)"},
  {key="c_caido", nome="Caído", desc="−2d20 em ataques corpo a corpo; deslocamento 1,5 m; −5 na Defesa contra corpo a corpo e +5 contra distância."},
  {key="c_cego", nome="Cego", desc="Desprevenido e lento; sem Percepção visual; −2d20 em Agilidade e Força; alvos têm camuflagem total contra você. (Sentidos)"},
  {key="c_confuso", nome="Confuso", desc="Role 1d6 a cada turno: 1 anda ao acaso; 2–3 balbucia; 4–5 ataca o mais próximo; 6 volta ao normal. (Mental)"},
  {key="c_debilitado", nome="Debilitado", desc="−2d20 em Agilidade, Força e Vigor. De novo: inconsciente."},
  {key="c_desprevenido", nome="Desprevenido", desc="−5 na Defesa e −1d20 em Reflexos. Fica assim contra quem não percebe."},
  {key="c_doente", nome="Doente", desc="Sofre os efeitos de uma doença (Capítulo 8)."},
  {key="c_em_chamas", nome="Em Chamas", desc="1d6 de fogo no início do turno. Três turnos seguidos em chamas: queimadura leve."},
  {key="c_enjoado", nome="Enjoado", desc="Uma ação padrão ou de movimento por rodada."},
  {key="c_enredado", nome="Enredado", desc="Lento, vulnerável e −1d20 em ataques. (Paralisia)"},
  {key="c_envenenado", nome="Envenenado", desc="Sofre o efeito do veneno (veja Venenos): dano por rodada, outra condição ou os dois. Venenos diferentes acumulam; a mesma dose recomeça a duração."},
  {key="c_esmorecido", nome="Esmorecido", desc="−2d20 em Intelecto e Presença. (Mental)"},
  {key="c_exausto", nome="Exausto", desc="Debilitado, lento e vulnerável. De novo: inconsciente. (Fadiga)"},
  {key="c_fascinado", nome="Fascinado", desc="−2d20 em Percepção; só observa o que o fascinou; ação hostil contra ele anula. (Mental)"},
  {key="c_fatigado", nome="Fatigado", desc="Fraco e vulnerável. De novo: exausto. (Fadiga)"},
  {key="c_fraco", nome="Fraco", desc="−1d20 em Agilidade, Força e Vigor. De novo: debilitado."},
  {key="c_frustrado", nome="Frustrado", desc="−1d20 em Intelecto e Presença. De novo: esmorecido. (Mental)"},
  {key="c_imovel", nome="Imóvel", desc="Deslocamento 0. (Paralisia)"},
  {key="c_inconsciente", nome="Inconsciente", desc="Indefeso, sem ações nem reações."},
  {key="c_indefeso", nome="Indefeso", desc="Desprevenido, −10 na Defesa, falha automática em Reflexos; sofre golpe de misericórdia."},
  {key="c_insano", nome="Insano", desc="Efeito do Kuru (Saúde). −1d20 em Diplomacia, Intuição e Vontade; ao sofrer dano ou ver sangue, Vontade DT 15 ou confuso por 1 rodada."},
  {key="c_lento", nome="Lento", desc="Deslocamento pela metade; sem corrida nem investida. (Paralisia)"},
  {key="c_machucado", nome="Machucado", desc="Metade ou menos dos PV totais."},
  {key="c_desmaiado", nome="Desmaiado", desc="Efeito de dano massivo. Inconsciente, indefeso e sem ações. Qualquer um pode finalizá-lo (padrão, acerto automático, mata). Acordado antes por um aliado (Medicina DT 10, padrão). Ao fim, se estava a 0 PV, passa a Morrendo."},
  {key="c_morrendo", nome="Morrendo", desc="0 PV. Três turnos na cena e morre."},
  {key="c_ofuscado", nome="Ofuscado", desc="−1d20 em ataques e Percepção. (Sentidos)"},
  {key="c_paralisado", nome="Paralisado", desc="Imóvel e indefeso; só ações mentais. (Paralisia)"},
  {key="c_pasmo", nome="Pasmo", desc="Sem ações. (Mental)"},
  {key="c_sangrando", nome="Sangrando", desc="Perde PV no início do turno: leve 1 PV; severo 1d6 PV. Um segundo leve vira severo. Detalhes em Condições de ferimento."},
  {key="c_surdo", nome="Surdo", desc="Sem Percepção auditiva; −2d20 em Iniciativa. (Sentidos)"},
  {key="c_surpreendido", nome="Surpreendido", desc="Desprevenido e sem ações."},
  {key="c_vulneravel", nome="Vulnerável", desc="−2 na Defesa."},
}
ZM.condferimento = {
  {key="f_sangramento_leve", nome="Sangramento leve", desc="Perde 1 PV no início do turno. Para sozinho depois de 10 rodadas sem esforço.", trat="Medicina DT 10 (bandagem, ação padrão). Protocolo Estancar."},
  {key="f_sangramento_severo", nome="Sangramento severo", desc="Perde 1d6 PV no início do turno.", trat="Medicina DT 15 (torniquete ou compressão, ação padrão). Hemorragia interna: só cirurgia."},
  {key="f_fratura", nome="Fratura", desc="Membro inutilizado. Braço: não empunha arma de duas mãos; perna: metade do deslocamento, não corre.", trat="Imobilização (DT 15, tala): uso parcial com −1d20. Cura plena em 1d6 descansos confortáveis."},
  {key="f_amputacao", nome="Amputação", desc="Perda permanente do membro ou extremidade, com sangramento severo.", trat="Torniquete (DT 10) para parar o sangramento. Cirurgia para fechar."},
  {key="f_sufocando", nome="Sufocando", desc="Pulmão ferido: respira mal, mas respira (não é a condição asfixiado). Em cada turno: Fortitude DT 15 ou perde 1d4 PV e fica fatigado.", trat="Medicina DT 20 (selar) ou Cirurgia de Campo."},
  {key="f_contusao", nome="Contusão", desc="−1d20 nos testes com a região até o próximo descanso (uma noite).", trat="Descansar. Cuidado em grupo ou analgésico a encerra na hora."},
  {key="f_hemorragia_interna", nome="Hemorragia interna", desc="Perde 1d4 PV a cada 10 minutos (não por turno), sem sangue à vista. Medicina DT 15 para perceber.", trat="Só cirurgia. Morfina e repouso dobram o intervalo."},
  {key="f_concussao", nome="Concussão", desc="Atordoado por 1 rodada; depois −1d20 em Percepção e Vontade e não pode correr até descansar. Um segundo golpe na cabeça: inconsciente.", trat="Repouso de uma noite (DT 15 de Medicina para acompanhar). Sem repouso, vira lesão leve."},
  {key="f_queimadura_leve", nome="Queimadura leve", desc="−1d20 nos testes com a região. Dói ao usar: Vontade DT 12 para usar a região em esforço.", trat="Água limpa e bandagem (Medicina DT 10). Sara em 2 dias."},
  {key="f_queimadura_grave", nome="Queimadura grave", desc="Como a leve, e perde 1 de Saúde (coluna Contágio) por dia sem curativo limpo, por infecção.", trat="Medicina DT 18 com kit e água limpa, troca diária. Lesão média."},
  {key="f_estilhaco_alojado", nome="Estilhaço alojado", desc="Perde 1 PV sempre que fizer esforço físico (correr, lutar, carregar). Pode virar ferida infectada em 2 dias.", trat="Medicina DT 18 e kit para retirar (1 PV de dano). Falhar por 5: sangramento leve."},
  {key="f_ferida_infectada", nome="Ferida infectada", desc="Ferida aberta sem limpeza por 1 dia: Fortitude DT 15 ou doente. Fatigado, −1d20 em Fortitude e cura lenta (dormir recupera metade dos PV). Perde 1 de Saúde (Contágio) por dia até tratar. Não é o vírus, mas parece.", trat="Antibiótico e Medicina DT 15. Supressor e Antiviral não funcionam."},
  {key="f_choque", nome="Choque", desc="Quem perdeu metade dos PV num só sangramento: pálido, frio, −1d20 em tudo. Se cair a 0 PV em choque, a DT para estabilizar sobe +5.", trat="Manter aquecido, deitado e hidratado por 10 min (Medicina DT 15). Some com o primeiro descanso."},
}
ZM.contagio = {
  {nome="Garras de infectado comum", dt=15, perda="1d6"},
  {nome="Mordida de infectado", dt=18, perda="2d6"},
  {nome="Fluido infectado em ferida aberta", dt=15, perda="2d4"},
  {nome="Água ou comida contaminada", dt=12, perda="1d6"},
  {nome="Área contaminada (esporos), por turno", dt=15, perda="1d6"},
  {nome="Explosão de esporos (Inchado, Mutante)", dt=20, perda="3d6"},
}
ZM.estresse = {
  {nome="Tensão", desc="Tensão: noite em campo aberto, ruído alto ou constante, horas de silêncio com algo por perto", dt=10, perda="1d3"},
  {nome="Privação", desc="Privação: dia sem comer, sem beber ou sem dormir (cada uma), por dia", dt=12, perda="1d4"},
  {nome="Horror", desc="Horror: ver alguém morrer ou ser transformado, matar um sobrevivente, ser cercado por uma horda, descobrir um corpo conhecido", dt=15, perda="1d6"},
  {nome="Perda grave", desc="Perda grave: perder o abrigo ou o estoque, perder um aliado próximo, ser refém ou torturado", dt=18, perda="1d8"},
}
ZM.estagios = {
  {nome="Saudável", faixa="Mais de 75%", efeito="Nenhum."},
  {nome="Desgastado", faixa="51% a 75%", efeito="Sem penalidade. Você começa a ficar vulnerável a doenças comuns (DT 10)."},
  {nome="Abatido", faixa="26% a 50%", efeito="−1d20 em Vontade. Na primeira vez em cada cena, role 1d8 na tabela de sintomas. Doenças comuns com DT 13."},
  {nome="Frágil", faixa="1% a 25%", efeito="−1d20 em Vontade e Percepção. Se falhar em Vontade por 5 ou mais, você perde a ação do turno. Doenças comuns com DT 16."},
  {nome="Saúde 0", faixa="Zero", efeito="Contagiado: Em Transformação. Não contagiado: Colapso."},
}
ZM.finais = {
  {nome="Em Transformação", efeito="Febre e delírio. −1d20 em todos os testes. Em cada turno: Vontade DT 15; se falhar, o mestre decide sua ação. Três turnos na mesma cena e o personagem é Transformado e vira NPC."},
  {nome="Colapso", efeito="Inconsciente, sem ações nem reações (como Inconsciente). Acorda após 1d4 horas ou antes, com Diplomacia ou Medicina (DT 20) de um aliado. Volta com Estresse reduzido em 1d6 e fica Frágil. Não é morte."},
}
ZM.marcas = {
  {nome="Limpo", max="75% ou mais", efeito="Nenhum."},
  {nome="Marcado", max="Menos de 75%", efeito="A DT de todas as exposições contra você aumenta em +2. Infectados o reconhecem: −5 em Furtividade contra eles."},
  {nome="Contaminado", max="Menos de 50%", efeito="Tratamentos de Redução recuperam apenas metade. Você não recupera PV ao dormir sem tratamento (cura natural só pela metade)."},
  {nome="Latente", max="Menos de 25%", efeito="Em Transformação passa a durar até 2 turnos para se tornar Transformado (em vez de 3), e o Supressor só funciona uma vez por dia."},
  {nome="Perdido", max="0", efeito="O personagem é Transformado. A ficha vira NPC."},
}
ZM.doencas = {
  {n="1", nome="Gripe", efeito="−1d20 em testes de Vigor e Fortitude.", remedio="Repouso, analgésico"},
  {n="2", nome="Dor nas costas", efeito="−1d20 em Atletismo, Acrobacia e testes de Força.", remedio="Analgésico, repouso"},
  {n="3", nome="Gastroenterite", efeito="Enjoado; consome o dobro de água.", remedio="Hidratação, repouso"},
  {n="4", nome="Enxaqueca", efeito="−1d20 em Percepção e Investigação.", remedio="Analgésico, escuro e silêncio"},
  {n="5", nome="Insônia", efeito="O descanso não recupera Estresse.", remedio="Calmante, conforto"},
  {n="6", nome="Febre", efeito="Fatigado.", remedio="Antibiótico, repouso"},
  {n="7", nome="Ansiedade", efeito="−1d20 em Vontade e Diplomacia.", remedio="Cuidado em grupo, calmante"},
  {n="8", nome="Tosse persistente", efeito="−5 em Furtividade; o Alerta da cena sobe +1 por cena.", remedio="Xarope, repouso"},
  {n="9", nome="Conjuntivite", efeito="−1d20 em Percepção visual; −5 em Pontaria à distância.", remedio="Água limpa, colírio (analgésico serve)"},
  {n="10", nome="Sarna ou micose", efeito="O descanso recupera metade do Estresse. −5 em Furtividade (você se coça).", remedio="Roupa limpa, banho, sabão"},
  {n="11", nome="Infecção urinária", efeito="Fatigado ao fim de cada jornada; consome o dobro de água.", remedio="Antibiótico, água"},
  {n="12", nome="Dengue (só com chuva ou calor; se não, role de novo)", efeito="Fatigado e −1d20 em Fortitude. Dura 1d4 + 2 dias.", remedio="Repouso, água e analgésico (−1 dia)"},
}
ZM.doencasEsp = {
  {nome="Ferida infectada", causa="Ferimento sem limpeza por 1 dia", efeito="Fortitude DT 15 ou doente (veja Condições de ferimento)", trat="Medicina DT 15 + limpeza e antibiótico"},
  {nome="Intoxicação alimentar", causa="Comida ou água estragada", efeito="Enjoado por 1d4 horas", trat="Descanso e hidratação"},
  {nome="Desidratação", causa="Dia sem água", efeito="Veja Fome e sede", trat="Beber"},
  {nome="Frio ou calor extremo", causa="Exposição sem abrigo", efeito="Veja Perigos: frio e calor", trat="Abrigo, roupa e fogo"},
}
ZM.kuru = {
  {nome="1. Tremores", efeito="As mãos não param: −1d20 em Pontaria, Crime e Medicina. No início de cada cena tensa, Vontade DT 12 ou um riso nervoso escapa (+1 de Alerta)."},
  {nome="2. Riso", efeito="No início de cada cena tensa, Vontade DT 15 ou uma crise de riso: +3 de Alerta e perde a ação de movimento da primeira rodada. −5 em Furtividade. Perde 1 de Saúde por dia (coluna Estresse), e o descanso não recupera Estresse."},
  {nome="3. Insano", efeito="Tudo do Riso, mais a condição Insano. A cada dia em que houver carne humana por perto, Vontade DT 15 ou come. Se a Saúde chegar a 0, a mente não volta: o personagem vira NPC."},
}
ZM.grave = {
  {regiao="Cabeça", r12="Concussão. Atordoado por 1 rodada; −1d20 em Percepção até descansar.", r34="Rosto/ouvido ferido. Ofuscado e surdo até o fim da cena; sangramento leve.", r5="Fratura de crânio. Inconsciente e sangramento severo.", r6="Trauma fatal. Fortitude DT 25 ou 0 PV (morrendo). Se passar, inconsciente por 1d4 rodadas."},
  {regiao="Peito", r12="Costelas fraturadas. −1d20 em Força, Agilidade e Atletismo (fratura).", r34="Pulmão perfurado (3): sufocando. Hemorragia interna (4): sangramento severo que só a cirurgia estanca.", r5="Pulmão perfurado e sangramento leve.", r6="Vasos principais. Reduzido a 0 PV (morrendo); estabilizar tem DT +5."},
  {regiao="Abdômen", r12="Contusão visceral. Enjoado e caído.", r34="Sangramento severo. (3) ou hemorragia interna (4).", r5="Hemorragia interna. Só a cirurgia estanca.", r6="Perfuração intestinal. Sangramento severo e doente (infecção de ferida em 1 dia sem tratamento)."},
  {regiao="Braço", r12="Deslocamento. Braço inutilizado até o fim da cena; larga o item.", r34="Fratura. Braço inutilizado até ser tratado.", r5="Artéria. Sangramento severo.", r6="Amputação. Perde o braço; sangramento severo."},
  {regiao="Perna", r12="Mancar. Deslocamento −3 m.", r34="Fratura. Deslocamento pela metade; não corre.", r5="Artéria. Sangramento severo.", r6="Amputação. Caído; deslocamento 1,5 m; sangramento severo."},
  {regiao="Extremidades", r12="Mão/pé ferido. −1d20 no uso; mão larga o item, pé dá −3 m.", r34="Fratura de mão/pé. Inutilizado até tratado.", r5="Fratura exposta. Inutilizado até tratado e sangramento leve.", r6="Perda de mão/pé. Sangramento leve."},
}
ZM.portes = {
  {nome="Improvisado", ex="Carro, vão de escada, sala de aula", max="2", desc="Precário", montar="Sobrevivência DT 10, 1 hora. Some ao primeiro sinal de perigo."},
  {nome="Pequeno", ex="Casa, apartamento, loja", max="6", desc="Normal", montar="Profissão ou Tecnologia DT 15, meio dia, materiais."},
  {nome="Médio", ex="Escola, galpão, igreja, andar de prédio", max="10", desc="Normal", montar="Profissão DT 20, 1 dia, equipe e materiais."},
  {nome="Grande", ex="Hospital, quartel, fábrica, condomínio", max="14", desc="Normal", montar="Profissão DT 25, 2 dias, equipe e muitos materiais."},
}
ZM.melhorias = {
  {nome="Barricada", pecas="4", dias="1", efeito="DA +1. Portas e janelas fechadas.", grupo="Defesa"},
  {nome="Cerca ou muro", pecas="8", dias="2", efeito="DA +2. Perímetro reforçado.", grupo="Defesa"},
  {nome="Portão reforçado", pecas="6", dias="2", efeito="DA +1.", grupo="Defesa"},
  {nome="Vigia", pecas="4", dias="1", efeito="DA +1. Exige um vigia por turno; ele avisa 1d4 rodadas antes de um ataque.", grupo="Defesa"},
  {nome="Armadilhas", pecas="4", dias="1", efeito="DA +1. Depois de cada ataque, 2 peças para repor.", grupo="Defesa"},
  {nome="Torre de tiro", pecas="10", dias="3", efeito="DA +2. Exige um atirador treinado.", grupo="Defesa"},
  {nome="Horta", pecas="6", dias="2", efeito="Depois de 7 dias, produz 1 ração a cada 3 dias. Pode ser saqueada.", grupo="Sustento"},
  {nome="Cisterna e filtro", pecas="6", dias="2", efeito="Produz 1 ração a cada 3 dias (água). Só a cisterna dá água limpa em seca.", grupo="Sustento"},
  {nome="Cozinha e despensa", pecas="5", dias="1", efeito="Refeição quente: um item de conforto grátis por dia. Estoque guardado: uma ração a menos roubada por ataque.", grupo="Sustento"},
  {nome="Dormitório", pecas="6", dias="2", efeito="Descanso Confortável (× 2).", grupo="Conforto e saúde"},
  {nome="Sala comum", pecas="4", dias="1", efeito="Cuidado em grupo com +2 no teste e +1 no valor recuperado.", grupo="Conforto e saúde"},
  {nome="Enfermaria", pecas="8", dias="2", efeito="Medicina +2 no abrigo. Lesões de ferimentos curam em metade do tempo.", grupo="Conforto e saúde"},
  {nome="Quarentena", pecas="6", dias="2", efeito="Um contagiado isolado não expõe ninguém. Medicina +2 contra Em Transformação.", grupo="Conforto e saúde"},
  {nome="Laboratório", pecas="10", dias="3", efeito="Um laboratório fixo: terapias, soros e análise de sangue no abrigo, sem o laboratório portátil. Ciências +2. Exige Gerador e luz ou Painéis solares.", grupo="Conforto e saúde"},
  {nome="Oficina", pecas="8", dias="2", efeito="Profissão +2 e modificações em metade do tempo. Manutenção grátis.", grupo="Operação"},
  {nome="Gerador e luz", pecas="10", dias="3", efeito="Luz elétrica: +1 de conforto por dia. Combustível: 1 por semana. O Alerta do abrigo sobe +1 por noite.", grupo="Operação"},
  {nome="Rádio", pecas="6", dias="1", efeito="Notícias, pedidos de ajuda e contato com facções. Uma vez por semana, rola um gancho de campanha.", grupo="Operação"},
  {nome="Esconderijo", pecas="4", dias="1", efeito="Guarda metade do estoque numa invasão ou saque.", grupo="Operação"},
  {nome="Garagem", pecas="8", dias="2", efeito="Guarda um veículo em segurança.", grupo="Operação"},
  {nome="Canil", pecas="5", dias="1", efeito="Cães de guarda: DA +1 e vigia com +5 em Percepção à noite. Custa 1 ração a cada 2 dias.", grupo="Operação"},
  {nome="Painéis solares", pecas="10", dias="2", efeito="Energia de dia sem barulho: rádio e luz sem Alerta. Não alimenta Oficina nem Enfermaria à noite.", grupo="Operação"},
  {nome="Estufa", pecas="8", dias="2", efeito="Horta coberta: produz também no frio intenso. Exige uma Horta.", grupo="Operação"},
  {nome="Antena repetidora", pecas="6", dias="1", efeito="Dobra o alcance do Rádio do abrigo. Exige Rádio.", grupo="Operação"},
  {nome="Fumeiro", pecas="4", dias="1", efeito="Transforma caça e pesca em rações que duram 2 semanas (2 rações por animal grande).", grupo="Operação"},
  {nome="Armaria", pecas="6", dias="1", efeito="Conserta armas quebradas sem teste; +2 em Manutenção. Guarda munição: pacotes não estragam.", grupo="Operação"},
  {nome="Eclusa (portão duplo)", pecas="8", dias="2", efeito="DA +1. Quem entra espera entre dois portões: impede infiltração e permite triagem.", grupo="Operação"},
  {nome="Túnel de fuga", pecas="12", dias="3", efeito="Numa invasão, o grupo e os aliados saem sem teste, levando metade do estoque.", grupo="Operação"},
  {nome="Sala de aula ou biblioteca", pecas="4", dias="1", efeito="Conforto: +1 de Estresse recuperado por semana para todos; aliados aprendem (um Aliado ganha +2 numa perícia por mês).", grupo="Operação"},
  {nome="Jardim de ervas", pecas="4", dias="1", efeito="Depois de 7 dias, 1 dose de analgésico ou calmante por semana.", grupo="Operação"},
}
ZM.veiculos = {
  {nome="Bicicleta", cat="0", pv="8", rd="0", defesa="10", vel="15 m", ocup="1", carga="2", notas="Silenciosa. Sem combustível."},
  {nome="Moto", cat="I", pv="25", rd="0", defesa="12", vel="36 m", ocup="2", carga="4", notas="Ágil. −5 na Defesa de quem fica de pé sobre ela."},
  {nome="Moto de trilha", cat="I", pv="20", rd="0", defesa="13", vel="30 m", ocup="1", carga="3", notas="Ignora terreno difícil (entulho, mato, escadaria). Salta obstáculo baixo com Pilotagem DT 15."},
  {nome="Quadriciclo", cat="I", pv="35", rd="0", defesa="11", vel="24 m", ocup="2", carga="8", notas="Ignora terreno difícil leve."},
  {nome="Carro velho (popular)", cat="I", pv="45", rd="1", defesa="12", vel="30 m", ocup="4", carga="8", notas="Pega no tranco. Num 1 natural de Pilotagem o motor morre: ação completa e Profissão DT 10 para religar."},
  {nome="Carro de passeio", cat="II", pv="60", rd="2", defesa="13", vel="36 m", ocup="4", carga="10", notas="Cobertura leve. Janelas quebram fácil."},
  {nome="Viatura policial", cat="II", pv="65", rd="3", defesa="13", vel="39 m", ocup="4", carga="10", notas="Já vem com holofote e sirene (como a modificação). Banco de trás com grade: só abre por fora."},
  {nome="Caminhonete 4x4", cat="II", pv="75", rd="3", defesa="12", vel="33 m", ocup="5", carga="14", notas="Ignora terreno difícil leve. Guincho de fábrica (como a modificação)."},
  {nome="Picape", cat="II", pv="80", rd="3", defesa="12", vel="30 m", ocup="3 + 4", carga="20", notas="Carga e suporte de arma na caçamba."},
  {nome="Kombi / perua", cat="I", pv="55", rd="2", defesa="10", vel="24 m", ocup="9", carga="25", notas="Lenta e confiável. O motor também morre no 1 natural, como o carro velho."},
  {nome="Van / Furgão", cat="II", pv="90", rd="3", defesa="11", vel="27 m", ocup="8", carga="30", notas="Abrigo móvel para descanso precário."},
  {nome="Ambulância", cat="II", pv="80", rd="3", defesa="11", vel="30 m", ocup="2 + 3", carga="20", notas="Medicina +5 lá dentro; estabilizar em movimento sem penalidade. Descanso precário para 2 feridos deitados."},
  {nome="Trator", cat="I", pv="70", rd="4", defesa="9", vel="12 m", ocup="1", carga="10", notas="Lentíssimo. Atravessa lama e entulho; empurra carros parados sem teste; reboca 40 espaços. Atropelar causa +1d6."},
  {nome="Ônibus urbano", cat="II", pv="110", rd="4", defesa="9", vel="24 m", ocup="40", carga="30", notas="Enorme: −5 em Pilotagem para manobrar. Janelas largas: sem cobertura contra corpo a corpo."},
  {nome="Caminhão", cat="III", pv="150", rd="5", defesa="10", vel="24 m", ocup="3 + 12", carga="60", notas="Atropelar causa +1d6. Lento para virar."},
  {nome="Caminhão-pipa", cat="III", pv="140", rd="5", defesa="10", vel="21 m", ocup="2", carga="—", notas="Leva 60 rações de água (ferver ou filtrar antes). Tiro no tanque vaza, não explode."},
  {nome="Ônibus blindado", cat="III", pv="180", rd="8", defesa="10", vel="24 m", ocup="16", carga="40", notas="Fortaleza sobre rodas. Ruído +3 em movimento."},
  {nome="Carro-forte", cat="IV", pv="160", rd="10", defesa="10", vel="27 m", ocup="2 + 6", carga="15", notas="Blindagem total: ocupantes com cobertura total contra tiros; atiram por seteiras sem penalidade de movimento."},
  {nome="Barco a motor", cat="II", pv="60", rd="2", defesa="12", vel="30 m", ocup="6", carga="15", notas="Água. Infectados raramente nadam."},
  {nome="Bote (remo ou motor de popa)", cat="I", pv="15", rd="0", defesa="12", vel="9 / 24 m", ocup="4", carga="6", notas="No remo é silencioso (Ruído 0). Furado, afunda em 2 rodadas."},
  {nome="Carroça", cat="0", pv="15", rd="0", defesa="10", vel="12 m", ocup="4", carga="20", notas="Puxada por cavalo ou mula. Sem combustível e sem barulho de motor. O animal come como um sobrevivente."},
}
ZM.animais = {
  {nome="Cão de guarda", pv="12", defesa="14", ataque="Mordida 2d20+5 | 1d6+2 corte; derrubar", funcao="Alerta (+5 em Percepção contra emboscadas), rastro e proteção. Latir: +1 Ruído."},
  {nome="Cavalo", pv="25", defesa="12", ataque="Coice 2d20+3 | 1d8", funcao="Montaria: 18 m por ação de movimento; sem Ruído de motor. Carrega 15 espaços."},
  {nome="Mula", pv="30", defesa="12", ataque="Coice 1d20+3 | 1d6", funcao="Carga: 20 espaços. Lenta (9 m). Teimosa, nunca foge."},
  {nome="Falcão / corvo", pv="4", defesa="15", ataque="—", funcao="Batedor: +1d20 em Percepção para mapear uma área em 1 hora. Ruído 0."},
  {nome="Cabra / galinha", pv="6", defesa="10", ataque="—", funcao="Alimento: um dos três pratos de Alimentar-se fica acessível sem mercado."},
}
ZM.repNiveis = {
  {nome="Inimigo", pontos="−10 ou menos", postura="Atacam à vista. Rolam um encontro hostil por semana na zona deles."},
  {nome="Hostil", pontos="−5 a −9", postura="Negam serviço, patrulhas atiram nos avisos, preços não existem."},
  {nome="Desconfiado", pontos="−2 a −4", postura="Preços +25%, inspeção e “pedágios”. Não dão favores."},
  {nome="Desconhecido", pontos="−1 a +2", postura="Tratam como qualquer estranho."},
  {nome="Conhecido", pontos="+3 a +6", postura="Reconhecem o grupo. Primeiros benefícios."},
  {nome="Amigo", pontos="+7 a +11", postura="Confiam. Pedem favores e oferecem ajuda de verdade."},
  {nome="Aliado", pontos="+12 a +17", postura="Contam com o grupo e dão o que têm de melhor."},
  {nome="Irmão", pontos="+18 ou mais", postura="O grupo é da casa. Máximo."},
}
ZM.repBenef = {
  cordao = {
  {nivel="Conhecido", benef="Posto de triagem. Uma vez por semana, atendimento médico: cura 2d6 PV ou trata uma doença comum. Compra de armas (cat. I e II) e munição no preço normal."},
  {nivel="Amigo", benef="Credencial. Passa em bloqueios sem pedágio ou inspeção. −20% em armas e munição. Aviso de operações: um evento de rota “bloqueio” vira ajuda."},
  {nivel="Aliado", benef="Apoio de fogo. Uma vez por missão, um esquadrão (dois Guerrilheiros como Aliados) acompanha o grupo. Empréstimo de um veículo militar (cat. III) por uma missão."},
  {nivel="Irmão", benef="Posto do Comando. Pode usar o perímetro do Cordão como abrigo Grande (Descanso Confortável, Guarnição +4 grátis). Uma evacuação de emergência por campanha: tira o grupo de uma cena sem teste."},
},
  vizinhanca = {
  {nivel="Conhecido", benef="Escambo. Troca 1 ração por 1 peça, sem lucro nem perda. Pernoite no bairro (Descanso Normal). O bairro conta onde há estoque: −2 na DT do primeiro saque do dia no anel 1."},
  {nivel="Amigo", benef="Mutirão. Construções de abrigo saem 30% mais baratas e na metade do prazo. Sopa. Uma vez por semana, todo o grupo recupera +1d4 de Estresse. Um vigia do bairro dá a melhoria Vigia de graça."},
  {nivel="Aliado", benef="Rede. Aviso de ataques: o primeiro ataque do mês ao abrigo tem DA +2. Estoque comunitário em emergência: 4 rações por semana, grátis."},
  {nivel="Irmão", benef="O bairro inteiro. Em uma invasão, 2d6 vizinhos armados ajudam (Guarnição +4 imediata). O grupo é acolhido em qualquer casa do bairro, com Descanso Confortável."},
},
  corvos = {
  {nivel="Conhecido", benef="Pedágio fixo. 5 ct por pessoa em vez de combate. Combustível e peças no preço normal, sem perguntas."},
  {nivel="Amigo", benef="Aluguel. Um veículo (moto ou carro) por missão por 40 ct. Rota livre: −15% na chance de evento de rota nos anéis 3 e 4. Contrabando: itens cat. II sem perguntas."},
  {nivel="Aliado", benef="Piloto de fuga. Um piloto (Aliado Mecânico) acompanha. Carona: uma vez por sessão, ignora um trecho de rota (sem evento). Desmanche: transforma um carro em 1d6 peças."},
  {nivel="Irmão", benef="Comboio. Um veículo armado do bando escolta o grupo. Uma entrega por semana: 4 rações e 1 de combustível no abrigo, sem custo."},
},
  instituto = {
  {nivel="Conhecido", benef="Análise. Uma amostra por semana analisada de graça (revela a variante). Antiviral por 60 ct (−25%)."},
  {nivel="Amigo", benef="Triagem. Uma vez por semana, um Supressor Viral grátis. Terapia: uma sessão por semana (2d6 de Estresse). Acesso ao laboratório (Terapia Experimental)."},
  {nivel="Aliado", benef="Antídoto. Uma dose de Antídoto NHX-73 por missão de coleta cumprida. Protocolo de Soro para uma variante."},
  {nivel="Irmão", benef="Acesso total. Um pesquisador do Instituto vive no abrigo (Aliado Socorrista, Medicina treinada). Uma sequela de Saúde máxima removida por mês, sem custo."},
},
}
ZM.materiais = {
  {key="pano", nome="Pano (lençol, roupa, gaze)", valor=1},
  {key="sucata", nome="Sucata (prego, cano, arame, lata)", valor=1},
  {key="fita", nome="Fita, cola ou abraçadeira", valor=1},
  {key="alcool", nome="Álcool ou combustível (dose)", valor=2},
  {key="quimico", nome="Químico (alvejante, salitre, fertilizante, açúcar)", valor=2},
  {key="polvora", nome="Pólvora (dose)", valor=3},
  {key="eletronico", nome="Eletrônico (fio, placa, pilha velha, motorzinho)", valor=3},
  {key="peca", nome="Peça (madeira, metal e ferragem boas)", valor=5},
}
ZM.habilidades = {
  {nome="Ataque Especial", fonte="Habilidade de classe", classe="Combatente", nsa="", custo="2 PE", texto="Quando faz um ataque, você pode gastar PE para receber um bônus no teste de ataque ou na rolagem de dano. O custo e o bônus crescem com o NSA, respeitando o limite de PE por turno.", escolhe=false},
  {nome="Habilidade de Trilha", fonte="Habilidade de classe", classe="Combatente", nsa="", custo="Passiva", texto="Em NSA 10% você escolhe uma das trilhas de combatente e recebe seu primeiro poder. Os demais chegam em 40%, 65% e 100%.", escolhe=false},
  {nome="Poder de Combatente", fonte="Habilidade de classe", classe="Combatente", nsa="", custo="Passiva", texto="Em NSA 15%, 30%, 45%, 60%, 75% e 90% você escolhe um poder da lista a seguir.", escolhe=false},
  {nome="Armamento Pesado", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="Passiva", texto="Proficiência com armas pesadas. Pré-requisito: For 2.", escolhe=false},
  {nome="Artista Marcial", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="Passiva", texto="Seus ataques desarmados causam 1d6, podem causar dano letal e contam como armas ágeis. Em NSA 35% o dano vai a 1d8 e, em 70%, a 1d10.", escolhe=false},
  {nome="Ataque de Oportunidade", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="1 PE", texto="Quando um ser sai voluntariamente de um espaço adjacente ao seu, gaste uma reação e 1 PE para atacá-lo corpo a corpo.", escolhe=false},
  {nome="Combater com Duas Armas", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="Passiva", texto="Empunhando duas armas (ao menos uma leve) e agredindo, você faz um ataque com cada uma, com −1d20 em todos os ataques até seu próximo turno. Pré-req.: Agi 3, treinado em Luta ou Pontaria.", escolhe=false},
  {nome="Combate Defensivo", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="Passiva", texto="Ao agredir, você pode combater defensivamente: −1d20 nos ataques e +5 na Defesa até seu próximo turno. Pré-req.: Int 2.", escolhe=false},
  {nome="Golpe Demolidor", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="1 PE", texto="Ao usar a manobra quebrar ou atacar um objeto, gaste 1 PE para causar dois dados de dano extras do tipo da arma. Pré-req.: For 2, treinado em Luta.", escolhe=false},
  {nome="Golpe Pesado", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="Passiva", texto="Empunhando arma corpo a corpo, o dano dela aumenta em mais um dado do mesmo tipo.", escolhe=false},
  {nome="Incansável", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="2 PE", texto="Uma vez por cena, gaste 2 PE para fazer uma ação de saque adicional, usando Força ou Agilidade como atributo-base do teste.", escolhe=false},
  {nome="Presteza Atlética", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="1 PE", texto="Ao facilitar um saque, gaste 1 PE para usar Força ou Agilidade como atributo-base. Se passar, o próximo aliado a usar seu bônus também recebe +1d20.", escolhe=false},
  {nome="Proteção Pesada", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="Passiva", texto="Proficiência com proteções pesadas. Pré-req.: NSA 30%.", escolhe=false},
  {nome="Reflexos Defensivos", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="Passiva", texto="+2 na Defesa e em testes de resistência. Pré-req.: Agi 2.", escolhe=false},
  {nome="Saque Rápido", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="Passiva", texto="Sacar ou guardar itens vira ação livre; uma vez por rodada, recarregar uma arma de disparo também. Pré-req.: treinado em Iniciativa.", escolhe=false},
  {nome="Segurar o Gatilho", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="2 PE", texto="Quando acerta com arma de fogo, faça outro ataque com a mesma arma no mesmo alvo pagando 2 PE por cada ataque já feito no turno, até errar ou chegar ao limite de PE. Pré-req.: NSA 60%.", escolhe=false},
  {nome="Sentido Tático", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="2 PE", texto="Ação de movimento e 2 PE: você recebe, até o fim da cena, bônus em Defesa e resistência igual ao Intelecto. Pré-req.: Int 2, treinado em Percepção e Tática.", escolhe=false},
  {nome="Tanque de Guerra", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="Passiva", texto="Com proteção pesada, a Defesa e a resistência a dano que ela dá aumentam em +2. Pré-req.: Proteção Pesada.", escolhe=false},
  {nome="Tiro Certeiro", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="Passiva", texto="Com arma de disparo, some sua Agilidade ao dano e ignore a penalidade contra alvos engajados em corpo a corpo. Pré-req.: treinado em Pontaria.", escolhe=false},
  {nome="Tiro de Cobertura", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="1 PE", texto="Ação padrão e 1 PE: dispare para forçar um ser a se proteger. Pontaria contra Vontade; se vencer, o alvo não sai do lugar e sofre −5 em ataques até seu próximo turno. Efeito de medo.", escolhe=false},
  {nome="Treinamento em Perícia", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="Passiva", texto="Escolha duas perícias: você se torna treinado nelas. A partir de NSA 35% pode torná-las veteranas e, de 70%, expert. Pode ser escolhido várias vezes.", escolhe=true},
  {nome="Treino de Trauma", fonte="Poder de Combatente", classe="Combatente", nsa="", custo="Passiva", texto="Poder de Zona Morta. Reduza em 1 as rolagens na Tabela de Ferimentos Graves e receba +2 em Fortitude contra dano massivo.", escolhe=false},
  {nome="A Favorita", fonte="Trilha: Aniquilador", classe="Combatente", nsa="10%", custo="Passiva", texto="Escolha uma arma como favorita (katana, fuzil de assalto…). A categoria dela é reduzida em I para você.", escolhe=true},
  {nome="Técnica Secreta", fonte="Trilha: Aniquilador", classe="Combatente", nsa="40%", custo="2 PE", texto="A categoria da favorita passa a ser reduzida em II. Ao atacar com ela, gaste 2 PE para um efeito, +2 PE por efeito adicional: Amplo (atinge um alvo adicional adjacente ao original, mesmo teste) ou Destruidor (+1 no multiplicador de crítico).", escolhe=false},
  {nome="Técnica Sublime", fonte="Trilha: Aniquilador", classe="Combatente", nsa="65%", custo="Passiva", texto="Novos efeitos: Letal (+2 na margem de ameaça; escolhido duas vezes, +5) e Perfurante (ignora até 5 de resistência a dano do alvo).", escolhe=false},
  {nome="Máquina de Matar", fonte="Trilha: Aniquilador", classe="Combatente", nsa="100%", custo="Passiva", texto="A categoria da favorita é reduzida em III, ela recebe +2 na margem de ameaça e +1 dado de dano do mesmo tipo.", escolhe=false},
  {nome="Inspirar Confiança", fonte="Trilha: Comandante de Campo", classe="Combatente", nsa="10%", custo="2 PE", texto="Reação e 2 PE: um aliado em alcance curto rola novamente um teste recém-realizado.", escolhe=false},
  {nome="Estrategista", fonte="Trilha: Comandante de Campo", classe="Combatente", nsa="40%", custo="1 PE", texto="Ação padrão e 1 PE por aliado (limitado pelo Intelecto) em alcance curto: no próximo turno deles, ganham uma ação de movimento adicional.", escolhe=false},
  {nome="Brecha na Guarda", fonte="Trilha: Comandante de Campo", classe="Combatente", nsa="65%", custo="2 PE", texto="Uma vez por rodada, quando um aliado causa dano a um inimigo em seu alcance curto, gaste reação e 2 PE para que você ou outro aliado em alcance curto faça um ataque adicional contra ele. O alcance de Inspirar Confiança e Estrategista vira médio.", escolhe=false},
  {nome="Oficial Comandante", fonte="Trilha: Comandante de Campo", classe="Combatente", nsa="100%", custo="5 PE", texto="Ação padrão e 5 PE: cada aliado que você vê em alcance médio recebe uma ação padrão adicional no próximo turno.", escolhe=false},
  {nome="Técnica Letal", fonte="Trilha: Guerreiro", classe="Combatente", nsa="10%", custo="Passiva", texto="+2 na margem de ameaça com todos os ataques corpo a corpo.", escolhe=false},
  {nome="Revidar", fonte="Trilha: Guerreiro", classe="Combatente", nsa="40%", custo="2 PE", texto="Ao bloquear um ataque, gaste reação e 2 PE para fazer um ataque corpo a corpo contra o atacante.", escolhe=false},
  {nome="Força Opressora", fonte="Trilha: Guerreiro", classe="Combatente", nsa="65%", custo="1 PE", texto="Ao acertar corpo a corpo, gaste 1 PE para fazer, como ação livre, derrubar ou empurrar contra o alvo. Empurrando, ganha +5 no teste para cada 10 de dano causado. Se derrubar, pode gastar 1 PE para um ataque adicional contra o caído.", escolhe=false},
  {nome="Potência Máxima", fonte="Trilha: Guerreiro", classe="Combatente", nsa="100%", custo="Passiva", texto="Seu Ataque Especial corpo a corpo tem todos os bônus numéricos dobrados.", escolhe=false},
  {nome="Iniciativa Aprimorada", fonte="Trilha: Operações Especiais", classe="Combatente", nsa="10%", custo="Passiva", texto="+5 em Iniciativa e uma ação de movimento adicional na primeira rodada.", escolhe=false},
  {nome="Ataque Extra", fonte="Trilha: Operações Especiais", classe="Combatente", nsa="40%", custo="2 PE", texto="Uma vez por rodada, ao atacar, gaste 2 PE para um ataque adicional.", escolhe=false},
  {nome="Surto de Adrenalina", fonte="Trilha: Operações Especiais", classe="Combatente", nsa="65%", custo="5 PE", texto="Uma vez por rodada, gaste 5 PE para uma ação padrão ou de movimento adicional.", escolhe=false},
  {nome="Sempre Alerta", fonte="Trilha: Operações Especiais", classe="Combatente", nsa="100%", custo="Passiva", texto="Você recebe uma ação padrão adicional no início de cada cena de combate.", escolhe=false},
  {nome="Casca Grossa", fonte="Trilha: Tropa de Choque", classe="Combatente", nsa="10%", custo="Passiva", texto="+1 PV para cada 5% de NSA e, ao bloquear, soma seu Vigor à resistência a dano.", escolhe=false},
  {nome="Cai Dentro", fonte="Trilha: Tropa de Choque", classe="Combatente", nsa="40%", custo="1 PE", texto="Quando um oponente em alcance curto ataca um aliado, gaste reação e 1 PE: Vontade do oponente (DT Vig). Se falhar, ele ataca você. Quem passa fica imune ao poder na cena.", escolhe=false},
  {nome="Duro de Matar", fonte="Trilha: Tropa de Choque", classe="Combatente", nsa="65%", custo="2 PE", texto="Ao sofrer dano, gaste reação e 2 PE para reduzi-lo à metade.", escolhe=false},
  {nome="Inquebrável", fonte="Trilha: Tropa de Choque", classe="Combatente", nsa="100%", custo="Passiva", texto="Machucado, você recebe +5 na Defesa e resistência a dano 5. Morrendo, não fica indefeso e ainda pode agir (as regras de morte seguem normais).", escolhe=false},
  {nome="Eclético", fonte="Habilidade de classe", classe="Especialista", nsa="", custo="2 PE", texto="Ao testar uma perícia, gaste 2 PE para receber os benefícios de ser treinado nela.", escolhe=false},
  {nome="Perito", fonte="Habilidade de classe", classe="Especialista", nsa="", custo="2 PE", texto="Escolha duas perícias em que seja treinado (exceto Luta e Pontaria). Ao testá-las, gaste PE para somar um dado extra ao resultado.", escolhe=true},
  {nome="Engenhosidade", fonte="Habilidade de classe", classe="Especialista", nsa="", custo="2 PE", texto="Em NSA 40%, ao usar Eclético, gaste 2 PE adicionais para ter os benefícios de veterano. Em 75%, 4 PE adicionais para expert.", escolhe=false},
  {nome="Habilidade de Trilha e Poderes", fonte="Habilidade de classe", classe="Especialista", nsa="", custo="Passiva", texto="Trilha em 10% (e 40%, 65%, 100%). Poder de Especialista em 15%, 30%, 45%, 60%, 75% e 90%. Versatilidade em 50%. Grau de treinamento em 35% e 70% (5 + Int perícias). Atributos em 20%, 50%, 80% e 95%.", escolhe=false},
  {nome="Artista Marcial", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="Passiva", texto="Igual ao poder de Combatente (ataques desarmados 1d6 → 1d8 → 1d10).", escolhe=false},
  {nome="Balística Avançada", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="Passiva", texto="Proficiência com armas táticas de fogo e +2 em rolagens de dano com armas de fogo.", escolhe=false},
  {nome="Conhecimento Aplicado", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="2 PE", texto="Ao testar uma perícia (exceto Luta e Pontaria), gaste 2 PE para usar Intelecto como atributo-base. Pré-req.: Int 2.", escolhe=false},
  {nome="Hacker", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="Passiva", texto="+5 em Tecnologia para invadir sistemas e hackear qualquer sistema em uma ação completa. Pré-req.: treinado em Tecnologia.", escolhe=false},
  {nome="Mãos Rápidas", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="1 PE", texto="Ao testar Crime, gaste 1 PE para fazê-lo como ação livre. Pré-req.: Agi 3, treinado em Crime.", escolhe=false},
  {nome="Mochila de Utilidades", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="Passiva", texto="Um item à escolha (exceto armas) conta como uma categoria abaixo e ocupa 1 espaço a menos.", escolhe=true},
  {nome="Movimento Tático", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="1 PE", texto="Gaste 1 PE para ignorar a penalidade de deslocamento por terreno difícil e por escalar até o fim do turno. Pré-req.: treinado em Atletismo.", escolhe=false},
  {nome="Na Trilha Certa", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="1 PE", texto="Ao passar num teste de saque, gaste 1 PE para receber +1d20 no próximo teste de saque. Custos e bônus são cumulativos.", escolhe=false},
  {nome="Nerd", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="2 PE", texto="Uma vez por cena, gaste 2 PE e teste Atualidades (DT 20): em combate, descobre uma fraqueza do inimigo; em saque, uma dica de onde procurar.", escolhe=false},
  {nome="Ninja Urbano", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="Passiva", texto="Proficiência com armas táticas corpo a corpo e de disparo (exceto de fogo) e +2 no dano com elas.", escolhe=false},
  {nome="Pensamento Ágil", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="2 PE", texto="Uma vez por rodada, em cena de saque, gaste 2 PE para uma ação de procurar adicional.", escolhe=false},
  {nome="Perito em Explosivos", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="Passiva", texto="Soma seu Intelecto à DT para resistir aos seus explosivos e exclui da explosão alvos iguais ao seu Intelecto.", escolhe=false},
  {nome="Primeira Impressão", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="Passiva", texto="Recebe +2d20 no primeiro teste de Diplomacia, Enganação, Intimidação ou Intuição de cada cena.", escolhe=false},
  {nome="Treinamento em Perícia", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="Passiva", texto="Igual ao poder de Combatente.", escolhe=false},
  {nome="Gambiarra", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="2 PE", texto="Poder de Zona Morta. Gaste 2 PE para improvisar um reparo ou armadilha com sucata, ignorando a falta de kit.", escolhe=false},
  {nome="Olho de Saqueador", fonte="Poder de Especialista", classe="Especialista", nsa="", custo="Passiva", texto="Poder de Zona Morta. Em cenas de saque, role 1d20 adicional em Investigação e Percepção para vasculhar um local.", escolhe=false},
  {nome="Mira de Elite", fonte="Trilha: Atirador de Elite", classe="Especialista", nsa="10%", custo="Passiva", texto="Proficiência com armas de fogo de balas longas (fuzis de caça e de precisão) e soma Intelecto ao dano com elas.", escolhe=false},
  {nome="Disparo Letal", fonte="Trilha: Atirador de Elite", classe="Especialista", nsa="40%", custo="1 PE", texto="Ao mirar, gaste 1 PE: +2 na margem de ameaça do próximo ataque até o fim do seu próximo turno.", escolhe=false},
  {nome="Disparo Impactante", fonte="Trilha: Atirador de Elite", classe="Especialista", nsa="65%", custo="2 PE", texto="Ao atacar com arma de fogo, gaste 2 PE e, em vez de dano, faça derrubar, desarmar, empurrar ou quebrar.", escolhe=false},
  {nome="Atirar para Matar", fonte="Trilha: Atirador de Elite", classe="Especialista", nsa="100%", custo="Passiva", texto="Crítico com arma de fogo causa dano máximo, sem rolar dados.", escolhe=false},
  {nome="Ataque Furtivo", fonte="Trilha: Infiltrador", classe="Especialista", nsa="10%", custo="1 PE", texto="Uma vez por rodada, ao atingir alvo desprevenido (corpo a corpo ou alcance curto) ou flanqueado, gaste 1 PE: +1d6 de dano. Sobe para +2d6 (40%), +3d6 (65%) e +4d6 (100%).", escolhe=false},
  {nome="Gatuno", fonte="Trilha: Infiltrador", classe="Especialista", nsa="40%", custo="Passiva", texto="+5 em Atletismo e Crime; percorre o deslocamento normal ao se esconder sem penalidade.", escolhe=false},
  {nome="Assassinar", fonte="Trilha: Infiltrador", classe="Especialista", nsa="65%", custo="3 PE", texto="Ação de movimento e 3 PE para analisar um alvo em alcance curto. Seu primeiro Ataque Furtivo que causar dano nele tem os dados extras dobrados e o alvo faz Fortitude (DT Agi) ou fica inconsciente ou morrendo, à sua escolha.", escolhe=true},
  {nome="Sombra Fugaz", fonte="Trilha: Infiltrador", classe="Especialista", nsa="100%", custo="3 PE", texto="Ao testar Furtividade após atacar ou agir chamativamente, gaste 3 PE para ignorar a penalidade de −3d20.", escolhe=false},
  {nome="Paramédico", fonte="Trilha: Médico de Campo", classe="Especialista", nsa="10%", custo="2 PE", texto="Ação padrão e 2 PE: cura 2d10 PV de si ou de um aliado adjacente. +1d10 em 40%, 65% e 100%, com +1 PE por dado adicional.", escolhe=false},
  {nome="Equipe de Trauma", fonte="Trilha: Médico de Campo", classe="Especialista", nsa="40%", custo="2 PE", texto="Ação padrão e 2 PE: remove uma condição negativa (exceto morrendo) de um aliado adjacente.", escolhe=false},
  {nome="Resgate", fonte="Trilha: Médico de Campo", classe="Especialista", nsa="65%", custo="Passiva", texto="Uma vez por rodada, aproxime-se de aliado machucado ou morrendo em alcance curto com ação livre. Ao curar ou remover condições, você e ele recebem +5 na Defesa até seu próximo turno. Carregar um personagem ocupa metade dos espaços.", escolhe=false},
  {nome="Reanimação", fonte="Trilha: Médico de Campo", classe="Especialista", nsa="100%", custo="10 PE", texto="Uma vez por cena, ação completa e 10 PE: traz de volta quem morreu na mesma cena (exceto dano massivo).", escolhe=false},
  {nome="Eloquência", fonte="Trilha: Negociador", classe="Especialista", nsa="10%", custo="1 PE", texto="Ação completa e 1 PE por alvo em alcance curto: Diplomacia, Enganação ou Intimidação contra a Vontade. Se vencer, os alvos ficam fascinados enquanto você se concentrar. Alvo hostil ou em combate recebe +5. Infectados não são afetados.", escolhe=false},
  {nome="Discurso Motivador", fonte="Trilha: Negociador", classe="Especialista", nsa="40%", custo="4 PE", texto="Ação padrão e 4 PE: você e os aliados em alcance curto ganham +1d20 em perícias até o fim da cena. De 65% em diante, 8 PE para +2d20.", escolhe=false},
  {nome="Eu Conheço um Cara", fonte="Trilha: Negociador", classe="Especialista", nsa="65%", custo="Passiva", texto="Uma vez por sessão, ative sua rede de contatos: trocar o equipamento do grupo (como um novo saque na base), conseguir abrigo ou ser resgatado. O mestre decide o que é possível.", escolhe=false},
  {nome="Truque de Mestre", fonte="Trilha: Negociador", classe="Especialista", nsa="100%", custo="5 PE", texto="Gaste 5 PE para simular qualquer habilidade que viu um aliado usar na cena, pagando todos os custos e usando seus parâmetros.", escolhe=false},
  {nome="Inventário Otimizado", fonte="Trilha: Técnico", classe="Especialista", nsa="10%", custo="Passiva", texto="Soma o Intelecto à Força para calcular a capacidade de carga.", escolhe=false},
  {nome="Remendão", fonte="Trilha: Técnico", classe="Especialista", nsa="40%", custo="1 PE", texto="Ação completa e 1 PE: remove a condição quebrado de equipamento adjacente até o fim da cena. Equipamentos gerais têm categoria reduzida em I para você.", escolhe=false},
  {nome="Improvisar", fonte="Trilha: Técnico", classe="Especialista", nsa="65%", custo="2 PE", texto="Escolha um equipamento geral; ação completa e 2 PE (+2 por categoria) criam uma versão funcional que some no fim da cena.", escolhe=true},
  {nome="Preparado para Tudo", fonte="Trilha: Técnico", classe="Especialista", nsa="100%", custo="3 PE", texto="Para qualquer item (exceto armas), ação de movimento e 3 PE por categoria: você lembra que o colocou no fundo da bolsa.", escolhe=false},
  {nome="Especialização", fonte="Habilidade de classe", classe="Pesquisador", nsa="", custo="Passiva", texto="Escolha uma das três áreas: Medicina, Infectologia ou Anatomia. Você recebe +2 em testes de perícia relacionados a ela.", escolhe=true},
  {nome="Protocolos de Campo", fonte="Habilidade de classe", classe="Pesquisador", nsa="", custo="Varia", texto="Protocolos são técnicas médicas e biológicas que você executa gastando PE (seu esforço, seus insumos e sua concentração). Você começa conhecendo 3 protocolos de 1º grau. O grau máximo que você pode usar é 1º em NSA 5%, 2º em 25%, 3º em 55% e 4º em 85%. A DT de protocolos que exigem teste do alvo é 10 + limite de PE + Intelecto.", escolhe=false},
  {nome="Aprendiz de Protocolos", fonte="Poder de Pesquisador", classe="Pesquisador", nsa="", custo="Passiva", texto="Você aprende 2 protocolos adicionais, de qualquer grau que já possa usar. Pode ser escolhido várias vezes.", escolhe=false},
  {nome="Bagagem de Campo", fonte="Poder de Pesquisador", classe="Pesquisador", nsa="", custo="Passiva", texto="Seu kit de medicina e seu laboratório portátil ocupam 1 espaço a menos e você recebe +2 em Medicina e Ciências ao usá-los.", escolhe=false},
  {nome="Mãos Firmes", fonte="Poder de Pesquisador", classe="Pesquisador", nsa="", custo="2 PE", texto="Sob pressão (combate, perseguição), você faz testes de Medicina sem penalidade. Uma vez por cena, gaste 2 PE para repetir um teste de Medicina falho.", escolhe=false},
  {nome="Triagem de Emergência", fonte="Poder de Pesquisador", classe="Pesquisador", nsa="", custo="3 PE", texto="Gaste 3 PE para que um protocolo de Medicina afete dois alvos ao mesmo tempo.", escolhe=false},
  {nome="Biossegurança", fonte="Poder de Pesquisador", classe="Pesquisador", nsa="", custo="Passiva", texto="Você recebe +5 em Fortitude contra doenças e exposição ao contágio, e aliados adjacentes recebem +2.", escolhe=false},
  {nome="Olho Clínico", fonte="Poder de Pesquisador", classe="Pesquisador", nsa="", custo="Passiva", texto="Como ação livre, percebe ferimentos graves e o estágio de Saúde de um ser à vista.", escolhe=false},
  {nome="Imunidade Parcial", fonte="Poder de Pesquisador", classe="Pesquisador", nsa="", custo="Passiva", texto="Toda perda de Saúde que você sofre por uma exposição é reduzida em 1 (mínimo 1). Em NSA 65%, em 2.", escolhe=false},
  {nome="Farmacêutico", fonte="Poder de Pesquisador", classe="Pesquisador", nsa="", custo="Passiva", texto="Com kit e 1 hora, converta materiais em Cicatrizante ou Supressor Viral (Ciências ou Medicina, DT 15).", escolhe=false},
  {nome="Pesquisa Aplicada", fonte="Poder de Pesquisador", classe="Pesquisador", nsa="", custo="Passiva", texto="Após coletar uma amostra de uma variante nova, você recebe +5 em testes contra ela e +1d6 de dano nos protocolos de Anatomia contra ela por 1 dia.", escolhe=false},
  {nome="Plantão", fonte="Trilha: Clínico de Emergência", classe="Pesquisador", nsa="10%", custo="1 PE", texto="Protocolos de Medicina custam 1 PE a menos (mínimo 1).", escolhe=false},
  {nome="Mãos que Salvam", fonte="Trilha: Clínico de Emergência", classe="Pesquisador", nsa="40%", custo="Passiva", texto="Quando cura um aliado machucado, ele recupera 1d6 PV adicionais.", escolhe=false},
  {nome="Cirurgião de Guerra", fonte="Trilha: Clínico de Emergência", classe="Pesquisador", nsa="65%", custo="Passiva", texto="Você realiza Cirurgia de Campo sem kit (−5 no teste) e na metade do tempo.", escolhe=false},
  {nome="Segunda Chance", fonte="Trilha: Clínico de Emergência", classe="Pesquisador", nsa="100%", custo="Passiva", texto="Uma vez por dia, como reação, um aliado que iria morrer (3º turno morrendo) estabiliza com 1 PV.", escolhe=false},
  {nome="Olhar Treinado", fonte="Trilha: Infectologista", classe="Pesquisador", nsa="10%", custo="Passiva", texto="Você recebe +5 em testes para identificar variantes e sintomas, e Triagem Viral passa a ser uma ação livre.", escolhe=false},
  {nome="Soro de Emergência", fonte="Trilha: Infectologista", classe="Pesquisador", nsa="40%", custo="Passiva", texto="Supressor Improvisado afeta até 3 alvos ao mesmo tempo.", escolhe=false},
  {nome="Imunizador", fonte="Trilha: Infectologista", classe="Pesquisador", nsa="65%", custo="Passiva", texto="Antiviral Aplicado recupera +1d6, e Terapia Experimental leva 10 minutos.", escolhe=false},
  {nome="Contramedida", fonte="Trilha: Infectologista", classe="Pesquisador", nsa="100%", custo="Passiva", texto="Uma vez por semana, produza uma dose de Soro sem precisar de amostra.", escolhe=false},
  {nome="Estudo de Campo", fonte="Trilha: Anatomista", classe="Pesquisador", nsa="10%", custo="Passiva", texto="O primeiro uso de Ponto Fraco em cada cena não custa PE.", escolhe=false},
  {nome="Cirurgia Marcial", fonte="Trilha: Anatomista", classe="Pesquisador", nsa="40%", custo="Passiva", texto="Mira Anatômica concede +1d20 no ataque, e os ferimentos que você causa exigem Fortitude com +5 na DT.", escolhe=false},
  {nome="Precisão Clínica", fonte="Trilha: Anatomista", classe="Pesquisador", nsa="65%", custo="Passiva", texto="Seu multiplicador de crítico contra alvos estudados aumenta em 1.", escolhe=false},
  {nome="Anatomia Perfeita", fonte="Trilha: Anatomista", classe="Pesquisador", nsa="100%", custo="2 PE", texto="Execução Anatômica funciona contra alvos com 3/4 ou menos dos PV e custa 2 PE a menos.", escolhe=false},
  {nome="Higiene de Campo", fonte="Trilha: Sanitarista", classe="Pesquisador", nsa="10%", custo="Passiva", texto="Aliados que descansam sob seus cuidados (acampamento) recebem +2 em Fortitude contra doenças e contaminação até o fim do dia. Você purifica água e comida para o grupo sem gastar itens.", escolhe=false},
  {nome="Área Isolada", fonte="Trilha: Sanitarista", classe="Pesquisador", nsa="40%", custo="2 PE", texto="Com uma ação completa e 2 PE, delimite uma área de até 6 m: aliados dentro dela recebem +3 contra exposição ao contágio por uma cena.", escolhe=false},
  {nome="Cerco Sanitário", fonte="Trilha: Sanitarista", classe="Pesquisador", nsa="65%", custo="Passiva", texto="O abrigo que você prepara ganha +2 de qualidade para fins de descanso, e a DT para detectar o grupo por Ruído de acampamento aumenta em +5.", escolhe=false},
  {nome="Comitê de Crise", fonte="Trilha: Sanitarista", classe="Pesquisador", nsa="100%", custo="Passiva", texto="Uma vez por semana de jogo, remova a condição doente de todos os aliados em seu abrigo e reduza em 1 a sequela de Saúde máxima de um deles.", escolhe=false},
  {nome="Veneno de Bancada", fonte="Trilha: Toxicologista", classe="Pesquisador", nsa="10%", custo="Passiva", texto="Com kit de ciências e 1 hora, produza uma dose de veneno (DT 15 + Int, 2d6 de dano recorrente por 3 rodadas, categoria II) ou antídoto. Aplicar em arma leva uma ação de movimento.", escolhe=false},
  {nome="Dose Calculada", fonte="Trilha: Toxicologista", classe="Pesquisador", nsa="40%", custo="Passiva", texto="Seus venenos e granadas químicas causam +1d6 de dano e a DT para resistir a eles aumenta em +2.", escolhe=false},
  {nome="Gás Irritante", fonte="Trilha: Toxicologista", classe="Pesquisador", nsa="65%", custo="4 PE", texto="Ação padrão e 4 PE: lance uma nuvem de 3 m de raio. Quem falhar em Fortitude (DT do protocolo) fica enjoado e cego por 1d4 rodadas. Infectados têm +5 de resistência.", escolhe=false},
  {nome="Dose Letal", fonte="Trilha: Toxicologista", classe="Pesquisador", nsa="100%", custo="Passiva", texto="Uma vez por cena, um ataque com veneno contra alvo sob efeito do seu veneno aplica o dano recorrente integral de uma vez.", escolhe=false},
  {nome="Caçador de Cabeças", fonte="Poder Geral", classe="", nsa="", custo="Passiva", texto="Uma vez por rodada, ao atacar um infectado, receba +1d20 no teste de ataque. Pré-req.: treinado em Pontaria ou Luta.", escolhe=false},
  {nome="Corpo Treinado", fonte="Poder Geral", classe="", nsa="", custo="Passiva", texto="Soma +1 PV a cada 20% de NSA e +2 em Fortitude contra doenças e exposição ao contágio.", escolhe=false},
  {nome="Dedos Rápidos", fonte="Poder Geral", classe="", nsa="", custo="Passiva", texto="Recarregar um pacote de munição é ação de movimento (em vez de padrão). Na mesma ação você saca outra arma.", escolhe=false},
  {nome="Farejador", fonte="Poder Geral", classe="", nsa="", custo="Passiva", texto="Você sente infectados e perigos próximos: +5 em Percepção para detectar emboscadas e nunca é surpreendido por infectados parados.", escolhe=false},
  {nome="Fôlego de Maratonista", fonte="Poder Geral", classe="", nsa="", custo="Passiva", texto="Corrida e perseguição: você soma Vigor ao deslocamento em corrida e testa Atletismo com +5 para fugir.", escolhe=false},
  {nome="Guarda Alta", fonte="Poder Geral", classe="", nsa="", custo="Passiva", texto="Ao bloquear, soma o dobro de seu Vigor à resistência a dano do bloqueio (uma vez por rodada). Pré-req.: treinado em Fortitude.", escolhe=false},
  {nome="Instinto de Sobrevivente", fonte="Poder Geral", classe="", nsa="", custo="2 PE", texto="Uma vez por cena, ao falhar num teste de resistência (inclui exposição ao contágio), gaste 2 PE para rolar novamente.", escolhe=false},
  {nome="Maleta de Remédios", fonte="Poder Geral", classe="", nsa="", custo="Passiva", texto="Seu kit de medicina rende uma carga extra por saque, e você cura +1d6 PV ao usá-lo em alguém que acabou de ser estabilizado.", escolhe=false},
  {nome="Mestre do Escambo", fonte="Poder Geral", classe="", nsa="", custo="Passiva", texto="Você compra com 10% de desconto e vende por 50% (em vez de 40%) do preço. Pré-req.: Diplomacia ou Intuição treinada.", escolhe=false},
  {nome="Mira Estável", fonte="Poder Geral", classe="", nsa="", custo="Passiva", texto="Ao mirar, sua arma de fogo também ganha +2 no dano naquele ataque. Pré-req.: treinado em Pontaria.", escolhe=false},
  {nome="Passos Leves", fonte="Poder Geral", classe="", nsa="", custo="Passiva", texto="Suas falhas de Furtividade ao se mover não somam Alerta (a do grupo sim), e você se move escondido com o deslocamento inteiro sem o −1d20. Uma vez por cena, age normalmente em terreno difícil por uma ação de movimento.", escolhe=false},
  {nome="Sangue de Ferro", fonte="Poder Geral", classe="", nsa="", custo="Passiva", texto="Machucado, você recebe +5 em Fortitude e +2 na Defesa.", escolhe=false},
  {nome="Sede de Viver", fonte="Poder Geral", classe="", nsa="", custo="3 PE", texto="Uma vez por dia, quando fica morrendo, gaste 3 PE e faça Fortitude (DT 15): se passar, você estabiliza sozinho, inconsciente, com 1 PV. Pré-req.: NSA 30%.", escolhe=false},
  {nome="Tiro de Advertência", fonte="Poder Geral", classe="", nsa="", custo="Passiva", texto="Um disparo ao alto (1 Ruído extra) afasta humanos hostis desmoralizados: Intimidação com +5 contra eles, uma vez por cena.", escolhe=false},
  {nome="Curativo de Campo", fonte="Protocolo: Medicina", classe="Pesquisador", nsa="1º grau", custo="2 PE", texto="2 PE, padrão. Toque. Cura 2d8 + Intelecto PV.", escolhe=false},
  {nome="Estancar", fonte="Protocolo: Medicina", classe="Pesquisador", nsa="1º grau", custo="1 PE", texto="1 PE, movimento. Encerra sangramento leve. Em sangramento severo, o reduz a leve.", escolhe=false},
  {nome="Estabilizar", fonte="Protocolo: Medicina", classe="Pesquisador", nsa="2º grau", custo="3 PE", texto="3 PE, padrão. Encerra a condição morrendo de um aliado adjacente (sem teste) e ele recupera 1d6 PV.", escolhe=false},
  {nome="Imobilização", fonte="Protocolo: Medicina", classe="Pesquisador", nsa="2º grau", custo="3 PE", texto="3 PE, padrão. Trata uma fratura: o membro volta a ser usado até o fim da cena, com −1d20 nos testes dele.", escolhe=false},
  {nome="Cirurgia de Campo", fonte="Protocolo: Medicina", classe="Pesquisador", nsa="3º grau", custo="6 PE", texto="6 PE, 10 min. Exige kit de medicina (dispensa o cirúrgico) e Medicina DT 20. Trata perfuração de pulmão ou hemorragia interna e cura 4d8 + Intelecto PV.", escolhe=false},
  {nome="Reanimação", fonte="Protocolo: Medicina", classe="Pesquisador", nsa="4º grau", custo="10 PE", texto="10 PE, completa. Aliado morto há até 3 rodadas volta com 1 PV (Medicina DT 30). Uma vez por dia; o alvo perde 5 PV máximos até um descanso confortável.", escolhe=false},
  {nome="Triagem Viral", fonte="Protocolo: Infectologia", classe="Pesquisador", nsa="1º grau", custo="1 PE", texto="1 PE, padrão. Revela o estágio de Saúde de um ser, se uma ferida é infectante e a variante de um infectado (Ciências ou Medicina, DT 15).", escolhe=false},
  {nome="Supressor Improvisado", fonte="Protocolo: Infectologia", classe="Pesquisador", nsa="1º grau", custo="2 PE", texto="2 PE, padrão. Controle. Exige kit. O alvo não perde Saúde até o fim da cena.", escolhe=false},
  {nome="Quarentena Tática", fonte="Protocolo: Infectologia", classe="Pesquisador", nsa="2º grau", custo="3 PE", texto="3 PE, padrão. Controle. O alvo ignora os sintomas do estágio Sintomático por 1 dia; aliados em 3 m recebem +5 contra exposição por 1 cena.", escolhe=false},
  {nome="Antiviral Aplicado", fonte="Protocolo: Infectologia", classe="Pesquisador", nsa="2º grau", custo="4 PE", texto="4 PE, padrão. Redução. Consome uma dose de Antiviral. O alvo recupera 1d6 + Intelecto de Saúde. Uma vez por dia por alvo.", escolhe=false},
  {nome="Terapia Experimental", fonte="Protocolo: Infectologia", classe="Pesquisador", nsa="3º grau", custo="7 PE", texto="7 PE, 1 hora. Redução. Exige laboratório portátil e amostra. Recupera 3d6 + Intelecto de Saúde; o alvo fica fatigado até descansar. Uma vez por semana por alvo.", escolhe=false},
  {nome="Soro", fonte="Protocolo: Infectologia", classe="Pesquisador", nsa="4º grau", custo="10 PE", texto="10 PE, 1 dia. Redução. Exige laboratório e amostra de variante. Produz uma dose de Soro: recupera 6d6 de Saúde e encerra a condição Em Transformação. Uma dose por semana.", escolhe=false},
  {nome="Ponto Fraco", fonte="Protocolo: Anatomia", classe="Pesquisador", nsa="1º grau", custo="1 PE", texto="1 PE, movimento. Estude um alvo à vista: seu próximo ataque contra ele causa +1d8 de dano e ignora 5 de resistência.", escolhe=false},
  {nome="Leitura de Postura", fonte="Protocolo: Anatomia", classe="Pesquisador", nsa="1º grau", custo="1 PE", texto="1 PE, reação. Você recebe +2 na Defesa contra o alvo estudado até seu próximo turno.", escolhe=false},
  {nome="Mira Anatômica", fonte="Protocolo: Anatomia", classe="Pesquisador", nsa="2º grau", custo="3 PE", texto="3 PE, padrão. Um ataque em região à sua escolha, sem penalidade de dado, com margem de ameaça +2.", escolhe=true},
  {nome="Quebrar Movimento", fonte="Protocolo: Anatomia", classe="Pesquisador", nsa="2º grau", custo="3 PE", texto="3 PE, padrão. Ataque; se acertar, o alvo faz Fortitude (DT do protocolo) ou sofre uma fratura no membro que você escolher.", escolhe=false},
  {nome="Dissecação", fonte="Protocolo: Anatomia", classe="Pesquisador", nsa="3º grau", custo="5 PE", texto="5 PE, 10 min. Examine um cadáver ou amostra: descobre resistências, vulnerabilidades e pontos fracos da variante. Aliados causam +1d6 de dano contra ela até o fim da cena.", escolhe=false},
  {nome="Execução Anatômica", fonte="Protocolo: Anatomia", classe="Pesquisador", nsa="4º grau", custo="8 PE", texto="8 PE, padrão. Ataque contra infectado com metade ou menos dos PV: se acertar, ele morre (exceto chefes).", escolhe=false},
  {nome="Saber é Poder", fonte="Origem: Acadêmico", classe="", nsa="", custo="2 PE", texto="Ao testar Intelecto, gaste 2 PE para +5 no teste.", escolhe=false},
  {nome="Técnica Medicinal", fonte="Origem: Agente de Saúde", classe="", nsa="", custo="Passiva", texto="Ao curar alguém, soma seu Intelecto ao total de PV curados.", escolhe=false},
  {nome="Olho no Freguês", fonte="Origem: Ambulante", classe="", nsa="", custo="2 PE", texto="Origem de Zona Morta. Ao regatear, gaste 2 PE para +5 no teste. Uma vez por sessão, vende um item de categoria II ou menor a 50% do preço, em vez de 40%.", escolhe=false},
  {nome="Vislumbres do Passado", fonte="Origem: Amnésico", classe="", nsa="", custo="4 PE", texto="Uma vez por sessão, Intelecto (DT 10) para reconhecer lugares e pessoas; se passar, recebe 1d4 PE temporários e uma informação útil.", escolhe=false},
  {nome="Magnum Opus", fonte="Origem: Artista", classe="", nsa="", custo="Passiva", texto="Uma vez por sessão, uma pessoa em cena de interação o reconhece: +5 em Presença e perícias de Presença contra ela.", escolhe=false},
  {nome="110%", fonte="Origem: Atleta", classe="", nsa="", custo="2 PE", texto="Em testes de Força ou Agilidade (exceto Luta e Pontaria), gaste 2 PE para +5.", escolhe=false},
  {nome="Resgate", fonte="Origem: Bombeiro", classe="", nsa="", custo="Passiva", texto="Origem de Zona Morta. Carregar ou arrastar um aliado caído não reduz seu deslocamento; +5 em Fortitude contra fumaça, calor e fogo.", escolhe=false},
  {nome="Rastro Fresco", fonte="Origem: Caçador", classe="", nsa="", custo="2 PE", texto="Origem de Zona Morta. Em Sobrevivência para rastrear ou caçar, gaste 2 PE para +5. Cada caça bem-sucedida rende 1 ração a mais.", escolhe=false},
  {nome="Olho de Sucata", fonte="Origem: Catador", classe="", nsa="", custo="Passiva", texto="Origem de Zona Morta. Uma vez por local saqueado, um achado comum também rende 1 peça de construção.", escolhe=false},
  {nome="Ingrediente Secreto", fonte="Origem: Chef", classe="", nsa="", custo="Passiva", texto="No acampamento, quem fez Alimentar-se com você recebe os benefícios de dois pratos.", escolhe=false},
  {nome="Estômago Forte", fonte="Origem: Coveiro", classe="", nsa="", custo="Passiva", texto="Origem de Zona Morta. +5 nos testes de estresse de Horror causados por corpos e mortos, e +5 para coletar amostras.", escolhe=false},
  {nome="O Crime Compensa", fonte="Origem: Criminoso", classe="", nsa="", custo="Passiva", texto="No fim da sessão, escolha um item achado: na próxima, ele não ocupa espaço no inventário.", escolhe=true},
  {nome="Calejado", fonte="Origem: Desgarrado", classe="", nsa="", custo="Passiva", texto="+1 PV para cada 15% de NSA. (No Ordem é +1 por 5%; reduzido em Zona Morta, veja o aviso abaixo.)", escolhe=false},
  {nome="Conhece o Atalho", fonte="Origem: Entregador", classe="", nsa="", custo="Passiva", texto="Origem de Zona Morta. Guiando o grupo nos anéis 1 e 2, a chance de evento de rota cai 10 pontos.", escolhe=false},
  {nome="Ferramenta Favorita", fonte="Origem: Engenheiro", classe="", nsa="", custo="Passiva", texto="Um item à escolha (exceto armas) conta como uma categoria abaixo para você.", escolhe=true},
  {nome="Conhece a Seita", fonte="Origem: Ex-fanático", classe="", nsa="", custo="Passiva", texto="Conhece códigos e rituais de seitas: +5 em Religião e Diplomacia com membros delas. Uma vez por sessão, ao falhar em Vontade, repita o teste. (Troca Ocultismo por Enganação.)", escolhe=false},
  {nome="Processo Otimizado", fonte="Origem: Executivo", classe="", nsa="", custo="2 PE", texto="Em testes estendidos ou ao revisar documentos, gaste 2 PE para +5.", escolhe=false},
  {nome="Faro para Saque", fonte="Origem: Investigador", classe="", nsa="", custo="1 PE", texto="Uma vez por cena, gaste 1 PE para +5 num teste de vasculhar.", escolhe=false},
  {nome="Mão Pesada", fonte="Origem: Lutador", classe="", nsa="", custo="Passiva", texto="+2 nas rolagens de dano corpo a corpo.", escolhe=false},
  {nome="Reserva Escondida", fonte="Origem: Magnata", classe="", nsa="", custo="Passiva", texto="No início de cada sessão, o mestre libera um item de categoria I que você tinha guardado (cofre, carro, bunker). Ele não ocupa espaço no inventário até ser usado.", escolhe=false},
  {nome="Posição de Combate", fonte="Origem: Mercenário", classe="", nsa="", custo="2 PE", texto="No primeiro turno de cada cena de ação, gaste 2 PE para uma ação de movimento adicional.", escolhe=false},
  {nome="Para Bellum", fonte="Origem: Militar", classe="", nsa="", custo="Passiva", texto="+2 nas rolagens de dano com armas de fogo.", escolhe=false},
  {nome="Pé na Tábua", fonte="Origem: Motorista", classe="", nsa="", custo="Passiva", texto="Origem de Zona Morta. +2 em Pilotagem e dirige veículos improvisados sem penalidade.", escolhe=false},
  {nome="Roda de Violão", fonte="Origem: Músico de Rua", classe="", nsa="", custo="2 PE", texto="Origem de Zona Morta. Uma vez por noite de acampamento, toca para o grupo: quem ouve recupera +1 de Estresse (conta como o item de conforto do dia), e a noite tem +1 de Alerta. Gaste 2 PE para +5 em Artes ou Diplomacia ao distrair ou acalmar alguém.", escolhe=false},
  {nome="Ferramenta de Trabalho", fonte="Origem: Operário", classe="", nsa="", custo="Passiva", texto="Uma arma simples ou tática que sirva de ferramenta: +1 em ataque, dano e margem de ameaça com ela.", escolhe=false},
  {nome="Leitura de Muro", fonte="Origem: Pichador", classe="", nsa="", custo="2 PE", texto="Origem de Zona Morta. Lê marcas de bandos sem teste. Uma vez por cena, gaste 2 PE para +5 em Atletismo (escalar) ou em Furtividade na cidade.", escolhe=false},
  {nome="Patrulha", fonte="Origem: Policial", classe="", nsa="", custo="Passiva", texto="+2 na Defesa.", escolhe=false},
  {nome="Lei da Cadeia", fonte="Origem: Presidiário", classe="", nsa="", custo="Passiva", texto="Origem de Zona Morta. +2 nas rolagens de dano com armas improvisadas, e elas não quebram no 1 natural.", escolhe=false},
  {nome="Turma", fonte="Origem: Professor", classe="", nsa="", custo="2 PE", texto="Origem de Zona Morta. Seu Cuidado em grupo recupera +2 de Estresse. Fora de combate, gaste 2 PE para dar +5 no teste de um aliado que você orienta.", escolhe=false},
  {nome="Ouvido no Dial", fonte="Origem: Radioamador", classe="", nsa="", custo="Passiva", texto="Origem de Zona Morta. +5 em testes com rádios. Com um rádio que funcione, uma vez por sessão sintoniza uma informação útil à escolha do mestre: uma rota livre, um estoque ou uma horda em movimento.", escolhe=false},
  {nome="Acalentar", fonte="Origem: Religioso", classe="", nsa="", custo="Passiva", texto="+5 em Religião para acalmar; quem você acalma recebe 1d6 + Presença PE temporários até o fim da cena.", escolhe=false},
  {nome="Espírito Cívico", fonte="Origem: Servidor Público", classe="", nsa="", custo="1 PE", texto="Ao ajudar, gaste 1 PE para aumentar em +2 o bônus concedido.", escolhe=false},
  {nome="Eu Já Sabia", fonte="Origem: Teórico da Conspiração", classe="", nsa="", custo="Passiva", texto="Você previa o colapso: +5 em Vontade contra medo (inclui o Grito do Gritador) e começa cada sessão com uma ração e uma água extras.", escolhe=false},
  {nome="Motor de Busca", fonte="Origem: T.I.", classe="", nsa="", custo="2 PE", texto="Com terminal ou rádio funcional, gaste 2 PE para trocar um teste qualquer por Tecnologia.", escolhe=false},
  {nome="Desbravador", fonte="Origem: Trabalhador Rural", classe="", nsa="", custo="2 PE", texto="Em Adestramento ou Sobrevivência, gaste 2 PE para +5; ignora a penalidade de terreno difícil.", escolhe=false},
  {nome="Impostor", fonte="Origem: Trambiqueiro", classe="", nsa="", custo="2 PE", texto="Uma vez por cena, gaste 2 PE para trocar um teste qualquer por Enganação.", escolhe=false},
  {nome="Dedicação", fonte="Origem: Universitário", classe="", nsa="", custo="1 PE", texto="+1 PE, e +1 PE adicional a cada NSA ímpar (15%, 25%…). O limite de PE por turno aumenta em 1 (não afeta DT).", escolhe=false},
  {nome="Cicatrizes", fonte="Origem: Vítima", classe="", nsa="", custo="Passiva", texto="+1 Saúde máxima para cada 10% de NSA (versão de Zona Morta, para não dobrar o valor da barra).", escolhe=false},
}
ZM.mods = {
  {nome="Blindagem leve", cat="I", efeito="+10 PV de casco, RD +2. Veloc. −3 m."},
  {nome="Blindagem pesada", cat="II", efeito="+25 PV, RD +4. Veloc. −6 m. Passageiros têm cobertura total contra tiros leves (pistola, revólver, submetralhadora, carabina .22)."},
  {nome="Para-choque reforçado", cat="I", efeito="Atropelar causa +1d6 e o veículo sofre metade do dano devolvido."},
  {nome="Grade de arame", cat="I", efeito="Infectados que colidem sofrem 1d6 de corte; evita que subam no capô."},
  {nome="Pneus off-road", cat="I", efeito="Ignora terreno difícil. +5 em Pilotagem fora de estrada."},
  {nome="Motor turbo", cat="II", efeito="+9 m de velocidade. +1 de Ruído em movimento."},
  {nome="Tanque extra", cat="I", efeito="+2 jornadas por tanque."},
  {nome="Bagageiro / caçamba coberta", cat="I", efeito="+10 espaços de carga."},
  {nome="Silenciador de escapamento", cat="I", efeito="−1 de Ruído em movimento."},
  {nome="Suporte de arma", cat="II", efeito="Arma pesada montada. O atirador usa Pontaria com −1d20 em movimento."},
  {nome="Holofotes e sirene", cat="I", efeito="Ilumina cone longo. A sirene soma +5 de Ruído (atrai infectados de propósito)."},
  {nome="Guincho", cat="I", efeito="Reboca outro veículo, destrói obstáculos leves, ajuda em escalada."},
  {nome="Rodas com cravos", cat="I", efeito="Ignora lama e gelo. Infectados atropelados ficam presos sob o veículo (não se levantam na rodada seguinte)."},
  {nome="Placas nas janelas", cat="I", efeito="Passageiros com cobertura total contra corpo a corpo. Motorista com −5 em Percepção."},
  {nome="Rádio veicular", cat="I", efeito="Rádio PX de 50 km ligado à bateria do veículo."},
  {nome="Compartimento escondido", cat="I", efeito="5 espaços que passam numa revista (Investigação DT 20 para achar)."},
  {nome="Beliches e toldo", cat="I", efeito="Van, caminhão ou ônibus: descanso normal dentro do veículo."},
  {nome="Kit de reparo de bordo", cat="I", efeito="Uma vez por cena, Profissão DT 15 devolve 1d6 PV de casco sem oficina."},
  {nome="Tanque de água", cat="I", efeito="Leva água para 8 rações (pode ser enchido em rio com filtro)."},
  {nome="Rampa e aríete", cat="II", efeito="Atravessa barricadas e carros parados: Pilotagem DT 15, veículo sofre 1d6."},
}
ZM.habFontes = {"Habilidade de classe", "Poder de Combatente", "Trilha: Aniquilador", "Trilha: Comandante de Campo", "Trilha: Guerreiro", "Trilha: Operações Especiais", "Trilha: Tropa de Choque", "Poder de Especialista", "Trilha: Atirador de Elite", "Trilha: Infiltrador", "Trilha: Médico de Campo", "Trilha: Negociador", "Trilha: Técnico", "Poder de Pesquisador", "Trilha: Clínico de Emergência", "Trilha: Infectologista", "Trilha: Anatomista", "Trilha: Sanitarista", "Trilha: Toxicologista", "Poder Geral", "Protocolo: Medicina", "Protocolo: Infectologia", "Protocolo: Anatomia", "Origem: Acadêmico", "Origem: Agente de Saúde", "Origem: Ambulante", "Origem: Amnésico", "Origem: Artista", "Origem: Atleta", "Origem: Bombeiro", "Origem: Caçador", "Origem: Catador", "Origem: Chef", "Origem: Coveiro", "Origem: Criminoso", "Origem: Desgarrado", "Origem: Entregador", "Origem: Engenheiro", "Origem: Ex-fanático", "Origem: Executivo", "Origem: Investigador", "Origem: Lutador", "Origem: Magnata", "Origem: Mercenário", "Origem: Militar", "Origem: Motorista", "Origem: Músico de Rua", "Origem: Operário", "Origem: Pichador", "Origem: Policial", "Origem: Presidiário", "Origem: Professor", "Origem: Radioamador", "Origem: Religioso", "Origem: Servidor Público", "Origem: Teórico da Conspiração", "Origem: T.I.", "Origem: Trabalhador Rural", "Origem: Trambiqueiro", "Origem: Universitário", "Origem: Vítima"}
ZM.catalogo = {
  ["Armas"] = {
  {nome="Coronhada", cat="—", esp="0", desc="1d6/1d8, crítico x2, alcance —, tipo I.", tipo="arma", marcas=0},
  {nome="Faca", cat="0", esp="1", desc="1d6, crítico 19, alcance Curto, tipo C.", tipo="arma", marcas=0},
  {nome="Martelo", cat="0", esp="1", desc="2d4, crítico x2, alcance —, tipo I.", tipo="arma", marcas=0},
  {nome="Punhal", cat="0", esp="1", desc="1d6, crítico x3, alcance —, tipo P.", tipo="arma", marcas=0},
  {nome="Bastão", cat="0", esp="1", desc="2d4/2d6, crítico x2, alcance —, tipo I.", tipo="arma", marcas=0},
  {nome="Machete", cat="0", esp="1", desc="2d4, crítico 19, alcance —, tipo C.", tipo="arma", marcas=0},
  {nome="Lança", cat="0", esp="1", desc="2d4, crítico x2, alcance Curto, tipo P.", tipo="arma", marcas=0},
  {nome="Cajado", cat="0", esp="2", desc="2d4/2d4, crítico x2, alcance —, tipo I.", tipo="arma", marcas=0},
  {nome="Soco inglês", cat="0", esp="0", desc="1d6, crítico x2, alcance —, tipo I.", tipo="arma", marcas=0},
  {nome="Pé de cabra", cat="0", esp="1", desc="2d4, crítico x2, alcance —, tipo I.", tipo="arma", marcas=0},
  {nome="Taco de beisebol", cat="0", esp="1", desc="2d4/2d6, crítico x2, alcance —, tipo I.", tipo="arma", marcas=0},
  {nome="Cassetete / tonfa", cat="0", esp="1", desc="1d8, crítico x2, alcance —, tipo I.", tipo="arma", marcas=0},
  {nome="Arco (flechas)", cat="0", esp="2", desc="2d4, crítico x3, alcance Médio, tipo P.", tipo="arma", marcas=0},
  {nome="Besta (flechas)", cat="0", esp="2", desc="2d6, crítico 19, alcance Médio, tipo P.", tipo="arma", marcas=0},
  {nome="Pistola (balas curtas)", cat="I", esp="1", desc="2d8, crítico 18, alcance Curto, tipo B.", tipo="arma", marcas=0},
  {nome="Revólver (balas curtas)", cat="I", esp="1", desc="3d6, crítico 19/x3, alcance Curto, tipo B.", tipo="arma", marcas=0},
  {nome="Fuzil de caça (balas longas)", cat="I", esp="2", desc="3d8, crítico 19/x3, alcance Médio, tipo B.", tipo="arma", marcas=0},
  {nome="Estilingue (pedras)", cat="0", esp="1", desc="1d4, crítico x2, alcance Curto, tipo I.", tipo="arma", marcas=0},
  {nome="Pistola compacta (balas curtas)", cat="I", esp="1", desc="2d6, crítico 19, alcance Curto, tipo B.", tipo="arma", marcas=0},
  {nome="Carabina .22 (balas curtas)", cat="I", esp="2", desc="2d6, crítico 19/x3, alcance Médio, tipo B.", tipo="arma", marcas=0},
  {nome="Machadinha", cat="0", esp="1", desc="2d4, crítico x3, alcance Curto, tipo C.", tipo="arma", marcas=0},
  {nome="Nunchaku / Corrente", cat="0", esp="1", desc="2d6, crítico x2, alcance —, tipo I.", tipo="arma", marcas=0},
  {nome="Espada", cat="I", esp="1", desc="2d6/2d8, crítico 19, alcance —, tipo C.", tipo="arma", marcas=0},
  {nome="Florete", cat="I", esp="1", desc="2d4, crítico 18, alcance —, tipo C.", tipo="arma", marcas=0},
  {nome="Machado", cat="I", esp="1", desc="2d6, crítico x3, alcance —, tipo C.", tipo="arma", marcas=0},
  {nome="Maça", cat="I", esp="1", desc="3d4, crítico x2, alcance —, tipo I.", tipo="arma", marcas=0},
  {nome="Acha", cat="I", esp="2", desc="3d6, crítico x3, alcance —, tipo C.", tipo="arma", marcas=0},
  {nome="Gadanho", cat="I", esp="2", desc="3d4, crítico x4, alcance —, tipo C.", tipo="arma", marcas=0},
  {nome="Katana", cat="I", esp="2", desc="2d8, crítico 19, alcance —, tipo C.", tipo="arma", marcas=0},
  {nome="Marreta", cat="I", esp="2", desc="3d6, crítico x2, alcance —, tipo I.", tipo="arma", marcas=0},
  {nome="Montante", cat="I", esp="2", desc="3d6, crítico 19, alcance —, tipo C.", tipo="arma", marcas=0},
  {nome="Motosserra", cat="I", esp="2", desc="3d10, crítico x2, alcance —, tipo C.", tipo="arma", marcas=0},
  {nome="Luvas com espinhos", cat="I", esp="1", desc="1d8, crítico x2, alcance —, tipo P.", tipo="arma", marcas=0},
  {nome="Picareta", cat="I", esp="2", desc="2d6, crítico x4, alcance —, tipo P.", tipo="arma", marcas=0},
  {nome="Arco composto", cat="I", esp="2", desc="2d8, crítico x3, alcance Médio, tipo P.", tipo="arma", marcas=0},
  {nome="Balestra", cat="I", esp="2", desc="3d6, crítico 19, alcance Médio, tipo P.", tipo="arma", marcas=0},
  {nome="Submetralhadora (balas curtas)", cat="I", esp="1", desc="3d6, crítico 19/x3, alcance Curto, tipo B.", tipo="arma", marcas=0},
  {nome="Espingarda (cartuchos)", cat="I", esp="2", desc="6d6, crítico x3, alcance Curto, tipo B.", tipo="arma", marcas=0},
  {nome="Espingarda de cano duplo (cartuchos)", cat="I", esp="2", desc="6d6, crítico x3, alcance Curto, tipo B.", tipo="arma", marcas=0},
  {nome="Fuzil de assalto (balas longas)", cat="II", esp="2", desc="3d10, crítico 19/x3, alcance Médio, tipo B.", tipo="arma", marcas=0},
  {nome="Fuzil de precisão (balas longas)", cat="III", esp="2", desc="4d8, crítico 19/x3, alcance Longo, tipo B.", tipo="arma", marcas=0},
  {nome="Bazuca (foguete)", cat="III", esp="2", desc="12d8, crítico x2, alcance Médio, tipo I.", tipo="arma", marcas=0},
  {nome="Lança-chamas (combustível)", cat="III", esp="2", desc="8d6, crítico x2, alcance Curto, tipo Fogo.", tipo="arma", marcas=0},
  {nome="Metralhadora (balas longas)", cat="II", esp="2", desc="3d12, crítico 19/x3, alcance Médio, tipo B.", tipo="arma", marcas=0},
},
  ["Armas improvisadas"] = {
  {nome="Tábua com pregos (improvisada)", cat="0", esp="1", desc="2d4 perfuração, x2. Crítico: sangramento leve.", tipo="arma", marcas=0},
  {nome="Bastão de arame farpado (improvisada)", cat="0", esp="1", desc="2d4 corte, 19. Ataque que acerta: Fort. DT 12 ou sangrando leve.", tipo="arma", marcas=0},
  {nome="Estilete / lâmina de serra (improvisada)", cat="0", esp="1", desc="1d6 corte, 19. Leve e ágil. Silencioso.", tipo="arma", marcas=0},
  {nome="Marreta de sucata (improvisada)", cat="I", esp="2", desc="2d8 impacto, x2. Duas mãos.", tipo="arma", marcas=0},
  {nome="Lança de cabo de vassoura (improvisada)", cat="0", esp="2", desc="1d8 perfuração, x2. Alcança um alvo a até 3 m.", tipo="arma", marcas=0},
  {nome="Machado de placa de trânsito (improvisada)", cat="0", esp="1", desc="1d8 corte, x3. A placa serve de anteparo: +1 na Defesa contra corpo a corpo.", tipo="arma", marcas=0},
  {nome="Cadeado na meia (improvisada)", cat="0", esp="1", desc="1d6 impacto, x2. Leve, ágil e escondido (Percepção DT 15 para notar).", tipo="arma", marcas=0},
  {nome="Corrente de bicicleta (improvisada)", cat="0", esp="1", desc="1d8 impacto, x2. Ágil. +2 para desarmar e derrubar.", tipo="arma", marcas=0},
  {nome="Chave de roda (improvisada)", cat="0", esp="1", desc="1d8 impacto, x2. Também força portas e porcas (+2, como pé de cabra).", tipo="arma", marcas=0},
  {nome="Facão de lâmina de serra (improvisada)", cat="0", esp="1", desc="1d8 corte, 19.", tipo="arma", marcas=0},
  {nome="Besta de sucata (improvisada)", cat="0", esp="2", desc="2d4 perfuração, 19, alcance curto. Recarregar: ação de movimento.", tipo="arma", marcas=0},
  {nome="Arco de cano de PVC (improvisada)", cat="0", esp="2", desc="1d6 perfuração, x3, alcance médio. Silencioso.", tipo="arma", marcas=0},
  {nome="Zarabatana (improvisada)", cat="0", esp="1", desc="1d4 perfuração; carrega veneno. Ruído 0.", tipo="arma", marcas=0},
  {nome="Pistola de cano (zip gun) (improvisada)", cat="I", esp="1", desc="2d6 balístico, 19, curto. Um disparo por carga. Falha em 1: trava.", tipo="arma", marcas=0},
  {nome="Pistola de pregos (improvisada)", cat="I", esp="2", desc="1d8 perfuração, 19, alcance de 3 m. Quase silenciosa (Alerta 0). Bateria para 1 cena.", tipo="arma", marcas=0},
  {nome="Escopeta serrada (improvisada)", cat="I", esp="1", desc="5d6 balístico, x3, curto, uma mão. Ruído +3.", tipo="arma", marcas=0},
  {nome="Lança-chamas de spray (improvisada)", cat="0", esp="1", desc="2d6 fogo num cone de 3 m (Reflexos DT 12 reduz à metade). Três usos. No 1 natural, a lata estoura: 1d6 em quem segura.", tipo="arma", marcas=0},
  {nome="Coquetel molotov (improvisada)", cat="0", esp="1", desc="4d6 fogo, raio 1,5 m. Alvo em chamas (Reflexos DT 15).", tipo="arma", marcas=0},
  {nome="Bomba de cano (improvisada)", cat="I", esp="1", desc="8d6 impacto, raio 3 m (Reflexos DT 15 reduz). Pavio; Ruído +4.", tipo="arma", marcas=0},
  {nome="Granada de sucata (improvisada)", cat="I", esp="1", desc="6d6 perfuração, raio 3 m (Reflexos DT 15 reduz).", tipo="arma", marcas=0},
  {nome="Armadilha de estilhaços (improvisada)", cat="I", esp="1", desc="6d6 perfuração em 3 m (Reflexos DT 15). Instalar: Crime ou Tática DT 15.", tipo="arma", marcas=0},
  {nome="Garrote de arame", cat="0", esp="1", desc="Só contra desprevenido ou agarrado: 1d6 por rodada e o alvo fica asfixiado. Leve. Silencioso.", tipo="item", marcas=0},
  {nome="Silenciador de garrafa", cat="0", esp="0", desc="−1 de Ruído por rodada. Some após uma cena.", tipo="item", marcas=0},
  {nome="Armadilha de latas", cat="0", esp="1", desc="Alarme: +2 de Ruído ao disparar. Percepção DT 15 para notar.", tipo="item", marcas=0},
  {nome="Estrepes (miguelito)", cat="0", esp="1", desc="Espalhados num trecho de 3 m: quem passa correndo sofre 1d4 e fica lento (Reflexos DT 12). Furam pneus: o veículo para em 1d4 rodadas.", tipo="item", marcas=0},
  {nome="Escudo de placa de rua", cat="0", esp="3", desc="+1 na Defesa (soma com a proteção). Pesado e barulhento: −5 em Furtividade.", tipo="item", marcas=0},
  {nome="Colete de sucata", cat="I", esp="2", desc="+3 na Defesa (não soma com outra proteção). −5 em Furtividade.", tipo="item", marcas=0},
},
  ["Proteções"] = {
  {nome="Proteção leve", cat="I", esp="2", desc="Defesa +5. Colete ou jaqueta reforçada. Cobre o tronco.", tipo="protecao", marcas=0},
  {nome="Proteção pesada", cat="II", esp="5", desc="Defesa +10. Colete, capacete e joelheiras. RD 2 contra balístico, corte, impacto e perfuração. −5 em perícias com carga.", tipo="protecao", marcas=0},
  {nome="Escudo", cat="I", esp="2", desc="Defesa +2. Empunhado em uma mão. Soma com a proteção.", tipo="protecao", marcas=0},
},
  ["Equipamentos gerais"] = {
  {nome="Kit de perícia", cat="0", esp="1", desc="Ferramentas de uma perícia. Sem ele: −5.", tipo="item", marcas=0},
  {nome="Utensílio / vestimenta", cat="I", esp="1", desc="+2 em uma perícia (sem Luta e Pontaria).", tipo="item", marcas=0},
  {nome="Corda, arpéu, pé de cabra", cat="0", esp="1", desc="Subir, forçar, prender.", tipo="item", marcas=0},
  {nome="Lanterna tática", cat="I", esp="1", desc="Luz forte em cone. Apontada no rosto de alguém em alcance curto (ação padrão): Reflexos DT 15 ou ofuscado por 1 rodada.", tipo="item", marcas=0},
  {nome="Binóculos", cat="0", esp="1", desc="Enxerga longe; +5 em Percepção à distância.", tipo="item", marcas=0},
  {nome="Máscara de gás", cat="0", esp="1", desc="Protege de fumaça, esporos e gases.", tipo="item", marcas=0},
  {nome="Traje hazmat", cat="I", esp="2", desc="Protege de contaminação (+5 em testes de exposição).", tipo="item", marcas=0},
  {nome="Mochila militar", cat="I", esp="0", desc="+2 espaços de carga.", tipo="item", marcas=0},
  {nome="Pistola sinalizadora", cat="0", esp="1", desc="Vista a 5 km: chama ajuda pelo rádio ou por uma facção, mas soma +5 de Alerta no local e +3 nos vizinhos. Dano: 2d6 de fogo, alcance curto.", tipo="item", marcas=0},
  {nome="Equip. de sobrevivência", cat="0", esp="2", desc="Barraca, fogareiro e filtro (acampamento precário).", tipo="item", marcas=0},
  {nome="Granada de fragmentação", cat="I", esp="1", desc="10d6 perfuração em 6 m (Reflexos reduz à metade).", tipo="item", marcas=0},
  {nome="Granada incendiária", cat="I", esp="1", desc="8d6 fogo em 6 m; alvos em chamas (Reflexos).", tipo="item", marcas=0},
  {nome="Granada de fumaça", cat="0", esp="1", desc="Camuflagem total por 2 rodadas em 6 m.", tipo="item", marcas=0},
  {nome="Walkie-talkie (par)", cat="0", esp="1", desc="Fala a 2 km na cidade, 5 km em campo aberto. Pilhas: 1 dia de uso.", tipo="item", marcas=0},
  {nome="Rádio receptor AM/FM", cat="0", esp="1", desc="Só ouve. Pega rádios de facção e boletins (veja Rádio e comunicação).", tipo="item", marcas=0},
  {nome="Rádio PX / amador", cat="II", esp="3", desc="Fala a 50 km. Precisa de energia (gerador ou bateria de carro).", tipo="item", marcas=0},
  {nome="Pilhas e baterias", cat="0", esp="1", desc="Um dia de uso de lanterna, rádio ou walkie-talkie.", tipo="item", marcas=0},
  {nome="Óculos de visão noturna", cat="II", esp="1", desc="Ignora penumbra e trata escuridão como penumbra, sem luz (sem Alerta). Luz forte ofusca: −1d20 por 1 rodada.", tipo="item", marcas=0},
  {nome="Kit de escalada", cat="I", esp="2", desc="Cordas, mosquetões e cadeirinha: +5 em Atletismo para escalar; descer 20 m em 1 rodada.", tipo="item", marcas=0},
  {nome="Kit de pesca e armadilhas", cat="0", esp="1", desc="Sobrevivência DT 15 por dia: 1d4 rações (rio, represa ou mata).", tipo="item", marcas=0},
  {nome="Pastilhas e filtro de água", cat="0", esp="1", desc="Torna água comum potável. Vinte usos.", tipo="item", marcas=0},
  {nome="Saco de dormir térmico", cat="0", esp="2", desc="Dispensa o teste de frio ao dormir (Perigos: frio e calor). Descanso precário conta como normal para Estresse.", tipo="item", marcas=0},
  {nome="Apito e alarme de pilha", cat="0", esp="1", desc="Distração: Alerta −3 aqui e +4 onde o alarme for deixado.", tipo="item", marcas=0},
  {nome="Abraçadeiras e algemas", cat="0", esp="1", desc="Prende um rendido (Atletismo DT 20 para soltar).", tipo="item", marcas=0},
  {nome="Kit de costura e remendo", cat="0", esp="1", desc="Conserta roupa e proteção leve (devolve 1 de RD perdida).", tipo="item", marcas=0},
  {nome="Granada química (gás)", cat="II", esp="1", desc="Nuvem de 6 m por 3 rodadas: Fortitude DT 15 ou 1d6 químico por rodada e enjoado. Máscara com filtro torna imune. O Cordão usa gás lacrimogêneo igual.", tipo="item", marcas=0},
  {nome="Cinto tático", cat="0", esp="0", desc="Um item a mais à mão (veja acima).", tipo="item", marcas=0},
},
  ["Tratamento"] = {
  {nome="Bandagem", cat="0", esp="1", desc="Estanca sangramento leve (DT 10) sem kit.", tipo="item", marcas=0},
  {nome="Torniquete / tala", cat="0", esp="1", desc="Para sangramento de membro; imobiliza fratura.", tipo="item", marcas=0},
  {nome="Kit de medicina", cat="0", esp="1", desc="Kit da perícia Medicina. Cirurgia com ele tem DT +5 (veja Kit cirúrgico).", tipo="item", marcas=0},
  {nome="Cicatrizante", cat="I", esp="1", desc="Cura 2d8 + 2 PV.", tipo="item", marcas=0},
  {nome="Supressor Viral", cat="I", esp="1", desc="Controle. O alvo não perde Saúde por 1 dia.", tipo="item", marcas=0},
  {nome="Antiviral", cat="II", esp="1", desc="Redução. Recupera 2d6 de Saúde. A 2ª dose no mesmo dia cura metade.", tipo="item", marcas=0},
  {nome="Antídoto NHX-73", cat="IV", esp="1", desc="Cura. Zera a perda de Saúde se aplicado em até 48 horas da exposição (ou enquanto o alvo estiver Sintomático). Em Transformação ou depois: sem efeito. Item único, raro e muito disputado.", tipo="item", marcas=0},
  {nome="Laboratório portátil", cat="II", esp="2", desc="Necessário para terapias e soros do Pesquisador.", tipo="item", marcas=0},
  {nome="Analgésico", cat="I", esp="1", desc="Encerra uma contusão ou trata dor nas costas, enxaqueca e gripe. Cinco doses.", tipo="item", marcas=0},
  {nome="Antibiótico", cat="I", esp="1", desc="Trata febre, infecção urinária e ferida infectada. Um tratamento.", tipo="item", marcas=0},
  {nome="Calmante", cat="I", esp="1", desc="Recupera 2d4 de Estresse (uma vez por dia) e trata insônia e ansiedade. Cinco doses.", tipo="item", marcas=0},
  {nome="Xarope", cat="0", esp="1", desc="Trata tosse persistente. Três doses.", tipo="item", marcas=0},
  {nome="Morfina", cat="II", esp="1", desc="Por uma cena, ignora os dados de penalidade de ferimentos, lesões e dor (veja Condições de ferimento). Depois: Fatigado. Vicia (Vício e abstinência).", tipo="item", marcas=0},
  {nome="Kit cirúrgico", cat="II", esp="1", desc="Permite cirurgia com DT normal. Sem ele, só com kit de medicina, a cirurgia tem DT +5. 5 usos.", tipo="item", marcas=0},
  {nome="Soro antiofídico", cat="II", esp="1", desc="Encerra veneno de cobra ou escorpião sem teste. O Instituto produz.", tipo="item", marcas=0},
},
  ["Munição"] = {
  {nome="Pacote de balas curtas", cat="0", esp="1", desc="Dura 2 cenas. 5 ct. Pistola, revólver, submetralhadora, carabina .22.", tipo="municao", marcas=2},
  {nome="Pacote de balas longas", cat="I", esp="1", desc="Dura 1 cena. 20 ct. Fuzis de caça, assalto e precisão; metralhadora.", tipo="municao", marcas=1},
  {nome="Pacote de cartuchos", cat="I", esp="1", desc="Dura 1 cena. 20 ct. Espingardas e escopeta serrada.", tipo="municao", marcas=1},
  {nome="Pacote de flechas e virotes", cat="0", esp="1", desc="Dura 1 cena. 5 ct. Arcos e bestas (podem ser recolhidas).", tipo="municao", marcas=1},
  {nome="Pacote de combustível", cat="I", esp="1", desc="Dura 1 cena. 20 ct. Lança-chamas.", tipo="municao", marcas=1},
  {nome="Foguete", cat="II", esp="1", desc="Dura 1 disparo. 80 ct. Bazuca.", tipo="municao", marcas=0},
  {nome="Pedras", cat="—", esp="0", desc="Dura sem fim. grátis. Estilingue.", tipo="municao", marcas=0},
  {nome="Pacote de estojos vazios", cat="0", esp="1", desc="Vale 1 ct num enclave; necessário para recarregar munição (Fabricar).", tipo="item", marcas=0},
},
  ["Comida e água"] = {
  {nome="Ração (comida para um dia)", cat="0", esp="1", desc="Um dia de comida. Sem comer: fator de estresse (Privação).", tipo="item", marcas=0},
  {nome="Água (um dia)", cat="0", esp="1", desc="Um dia de água limpa. Sem beber: fator de estresse (Privação) e desidratação.", tipo="item", marcas=0},
  {nome="Comida quente / enlatado bom", cat="0", esp="1", desc="Conta como item de conforto do dia (+1 de Estresse recuperado).", tipo="item", marcas=0},
  {nome="Item de conforto", cat="0", esp="1", desc="Cigarro, livro, violão, foto, jogo: +1 de Estresse recuperado por dia (um item).", tipo="item", marcas=0},
  {nome="Cigarros (maço, 7 doses)", cat="0", esp="1", desc="Vale 4 ct. Conforto; vicia (veja Vício e abstinência). Aceso à noite: +1 de Alerta.", tipo="item", marcas=0},
  {nome="Cachaça (garrafa, 5 doses)", cat="0", esp="1", desc="Vale 5 ct. Conforto; vicia. Dose a mais: −1d20 em Agi, Int e Percepção até dormir, +1d20 em Vontade contra medo.", tipo="item", marcas=0},
},
  ["Materiais e outros"] = {
  {nome="Pano (lençol, roupa, gaze)", cat="0", esp="1", desc="Material de oficina (1 ct). Melhor contar na seção Materiais.", tipo="item", marcas=0},
  {nome="Sucata (prego, cano, arame, lata)", cat="0", esp="1", desc="Material de oficina (1 ct). Melhor contar na seção Materiais.", tipo="item", marcas=0},
  {nome="Fita, cola ou abraçadeira", cat="0", esp="1", desc="Material de oficina (1 ct). Melhor contar na seção Materiais.", tipo="item", marcas=0},
  {nome="Álcool ou combustível (dose)", cat="0", esp="1", desc="Material de oficina (2 ct). Melhor contar na seção Materiais.", tipo="item", marcas=0},
  {nome="Químico (alvejante, salitre, fertilizante, açúcar)", cat="0", esp="1", desc="Material de oficina (2 ct). Melhor contar na seção Materiais.", tipo="item", marcas=0},
  {nome="Pólvora (dose)", cat="0", esp="1", desc="Material de oficina (3 ct). Melhor contar na seção Materiais.", tipo="item", marcas=0},
  {nome="Eletrônico (fio, placa, pilha velha, motorzinho)", cat="0", esp="1", desc="Material de oficina (3 ct). Melhor contar na seção Materiais.", tipo="item", marcas=0},
  {nome="Peça (madeira, metal e ferragem boas)", cat="0", esp="1", desc="Material de oficina (5 ct). Melhor contar na seção Materiais.", tipo="item", marcas=0},
},
}
ZM.catOrdem = {"Armas", "Armas improvisadas", "Proteções", "Equipamentos gerais", "Tratamento", "Munição", "Comida e água", "Materiais e outros"}
ZM.receitas = {
  {nome="Bandagem limpa", mat={pano=2}, texto="2 panos fervidos", pericias={"medicina", "sobrevivencia"}, dt=10, tempo="10 min", res="Igual à bandagem comprada (estanca sangramento leve).", item="Bandagem", qtd=1, estojos=false, marcas=0},
  {nome="Tala ou torniquete", mat={sucata=1, pano=1, fita=1}, texto="1 sucata, 1 pano, 1 fita", pericias={"medicina"}, dt=10, tempo="10 min", res="Igual ao torniquete / tala.", item="Torniquete / tala", qtd=1, estojos=false, marcas=0},
  {nome="Antisséptico caseiro", mat={alcool=1}, texto="1 álcool", pericias={"medicina"}, dt=10, tempo="10 min", res="Limpa uma ferida: +5 no teste contra Ferida infectada. Três usos.", item="Antisséptico caseiro (3 usos)", qtd=1, estojos=false, marcas=0},
  {nome="Soro caseiro", mat={quimico=1}, texto="1 químico (sal e açúcar) e água limpa", pericias={"medicina"}, dt=10, tempo="10 min", res="Trata gastroenterite e conta como um dia de água contra desidratação.", item="Soro caseiro", qtd=1, estojos=false, marcas=0},
  {nome="Xarope caseiro", mat={quimico=1}, texto="1 químico (mel, limão, ervas)", pericias={"medicina"}, dt=15, tempo="1 hora", res="Igual ao xarope, com duas doses.", item="Xarope caseiro (2 doses)", qtd=1, estojos=false, marcas=0},
  {nome="Chá de ervas", mat={}, texto="Nenhum (colher ervas)", pericias={"sobrevivencia"}, dt=15, tempo="1 hora", res="Item de conforto por um dia (+1 de Estresse recuperado).", item="Chá de ervas (conforto)", qtd=1, estojos=false, marcas=0},
  {nome="Máscara de pano e carvão", mat={pano=1, fita=1}, texto="1 pano, 1 fita", pericias={"sobrevivencia"}, dt=10, tempo="10 min", res="+5 em Fortitude contra fumaça, poeira e esporos. Não substitui a máscara de gás.", item="Máscara de pano e carvão", qtd=1, estojos=false, marcas=0},
  {nome="Coquetel molotov", mat={alcool=1, pano=1}, texto="Garrafa, 1 combustível, 1 pano", pericias={"profissao", "sobrevivencia"}, dt=10, tempo="10 min", res="Molotov da tabela de improvisados.", item="Coquetel molotov", qtd=1, estojos=false, marcas=0},
  {nome="Fumaça caseira", mat={quimico=1}, texto="Lata, 1 químico", pericias={"ciencias"}, dt=15, tempo="30 min", res="Camuflagem leve em 3 m por 2 rodadas (a comprada dá camuflagem total em 6 m).", item="Fumaça caseira", qtd=1, estojos=false, marcas=0},
  {nome="Isca de barulho", mat={eletronico=1}, texto="Lata, 1 eletrônico", pericias={"tecnologia"}, dt=15, tempo="30 min", res="Toca depois de 1 a 10 minutos: Alerta +4 onde fica, −2 onde o grupo está.", item="Isca de barulho", qtd=1, estojos=false, marcas=0},
  {nome="Granada de sucata", mat={sucata=2, polvora=2, fita=1}, texto="2 sucatas, 2 pólvoras, 1 fita", pericias={"ciencias", "profissao"}, dt=20, tempo="1 hora", res="Granada de sucata da tabela. Falha por 5: explode na bancada (3d6 em quem faz).", item="Granada de sucata", qtd=1, estojos=false, marcas=0},
  {nome="Bomba de cano", mat={sucata=2, polvora=3}, texto="2 sucatas, 3 pólvoras", pericias={"ciencias", "profissao"}, dt=20, tempo="1 hora", res="Bomba de cano da tabela. Mesmo risco da granada.", item="Bomba de cano", qtd=1, estojos=false, marcas=0},
  {nome="Estrepes (miguelito)", mat={sucata=2}, texto="2 sucatas", pericias={"profissao"}, dt=10, tempo="30 min", res="Estrepes da tabela de improvisados.", item="Estrepes (miguelito)", qtd=1, estojos=false, marcas=0},
  {nome="Flechas ou virotes (pacote)", mat={sucata=1, pano=1}, texto="1 sucata, 1 pano", pericias={"sobrevivencia", "profissao"}, dt=10, tempo="1 hora", res="Um pacote. Depois da luta, recolher (1 minuto) devolve o pacote em 1d20 par.", item="Pacote de flechas e virotes", qtd=1, estojos=false, marcas=1},
  {nome="Pólvora negra", mat={quimico=2}, texto="2 químicos", pericias={"ciencias"}, dt=15, tempo="1 hora", res="2 doses de pólvora. Falha por 5: 1d6 de fogo em quem faz.", item="@polvora", qtd=2, estojos=false, marcas=0},
  {nome="Balas curtas recarregadas", mat={polvora=1}, texto="Estojos vazios, 1 pólvora", pericias={"profissao"}, dt=15, tempo="1 hora", res="Um pacote. No 1 natural do ataque a arma trava (ação de movimento para destravar).", item="Pacote de balas curtas (recarregadas)", qtd=1, estojos=true, marcas=2},
  {nome="Balas longas ou cartuchos recarregados", mat={polvora=3, sucata=2}, texto="Estojos vazios, 3 pólvoras, 2 sucatas", pericias={"profissao"}, dt=20, tempo="2 horas", res="Um pacote, com o mesmo defeito das curtas recarregadas.", item="Pacote de balas longas ou cartuchos (recarregados)", qtd=1, estojos=true, marcas=1},
  {nome="Colete de sucata", mat={sucata=4, pano=2, fita=2}, texto="4 sucatas, 2 panos, 2 fitas", pericias={"profissao"}, dt=15, tempo="2 horas", res="Proteção improvisada: +3 na Defesa, 2 espaços. Barulhento: −5 em Furtividade.", item="Colete de sucata", qtd=1, estojos=false, marcas=0},
  {nome="Tocha", mat={pano=1, alcool=1}, texto="1 pano, 1 combustível", pericias={"sobrevivencia"}, dt=10, tempo="10 min", res="Luz em 6 m por 1 hora. Chama atenção como lanterna; também espanta animais.", item="Tocha", qtd=1, estojos=false, marcas=0},
  {nome="Filtro de garrafa", mat={pano=1}, texto="Garrafa, 1 pano", pericias={"sobrevivencia"}, dt=10, tempo="30 min", res="Torna água comum potável. Cinco usos (as pastilhas duram vinte).", item="Filtro de garrafa (5 usos)", qtd=1, estojos=false, marcas=0},
  {nome="Armadilha de latas", mat={sucata=1, fita=1}, texto="Latas, 1 sucata (arame), 1 fita", pericias={"crime", "sobrevivencia"}, dt=10, tempo="10 min", res="Armadilha de latas da tabela de improvisados.", item="Armadilha de latas", qtd=1, estojos=false, marcas=0},
}

-- =====================================================================
-- Utilidades
-- =====================================================================
local function num(v, def)
    local n = tonumber(v)
    if n == nil then return def or 0 end
    return n
end
ZM.num = num

local function vdd(v) return v == true or v == "true" end
ZM.vdd = vdd

local function mesaDe(sheet)
    if sheet == nil or Firecast == nil then return nil end
    return Firecast.getMesaDe(sheet)
end

function ZM.enviar(sheet, msg)
    local mesa = mesaDe(sheet)
    if mesa == nil or mesa.activeChat == nil then return end
    local chat = mesa.activeChat
    if chat.enviarMensagem ~= nil then chat:enviarMensagem(msg) else chat:escrever(msg) end
end

function ZM.raiz(node)
    if node == nil then return nil end
    if NDB ~= nil and NDB.getRoot ~= nil then
        local r = NDB.getRoot(node)
        if r ~= nil then return r end
    end
    return node
end

local function nomePers(sheet)
    local n = sheet.nome
    if n == nil or n == "" then n = "Sobrevivente" end
    return n
end
ZM.nomePers = nomePers

local function dadosDe(rolagem)
    local r = {}
    if rolagem == nil or rolagem.ops == nil then return r end
    for i = 1, #rolagem.ops, 1 do
        local op = rolagem.ops[i]
        if op.tipo == "dado" and op.resultados ~= nil then
            for j = 1, #op.resultados, 1 do r[#r + 1] = math.floor(op.resultados[j]) end
        end
    end
    return r
end
ZM.dadosDe = dadosDe

local function joinNums(t)
    local s = ""
    for i = 1, #t, 1 do
        if i > 1 then s = s .. ", " end
        s = s .. t[i]
    end
    return s
end

local function rolar(sheet, expr, titulo, callback)
    local mesa = mesaDe(sheet)
    if mesa == nil or mesa.activeChat == nil then return end
    local rolagem = Firecast.interpretarRolagem(expr)
    mesa.activeChat:rolarDados(rolagem, titulo, callback)
end
ZM.rolar = rolar

local function lista(node)
    if node == nil or NDB == nil then return {} end
    return NDB.getChildNodes(node) or {}
end
ZM.lista = lista

local function achar(t, campo, valor)
    for _, x in ipairs(t) do if x[campo] == valor then return x end end
    return nil
end
ZM.achar = achar

-- =====================================================================
-- Classes e progressão
-- =====================================================================
ZM.classes = {
    Combatente   = {pv = 20, pvAv = 2, pe = 2, sa = 12},
    Especialista = {pv = 16, pvAv = -1, pe = 3, sa = 16},   -- -1: +2 nos múltiplos de 10%, +1 nos outros
    Pesquisador  = {pv = 12, pvAv = 1, pe = 4, sa = 20},
    Mundano      = {pv = 8, pvAv = 0, pe = 1, sa = 8, mundano = true},
}
ZM.textoClasse = {
    Combatente = "PV 20 + Vig (+2 por NSA) · PE 2 + Pre (+2 + Pre) · Saúde 12 (+1). Perícias: Luta ou Pontaria, Fortitude ou Reflexos, mais 1 + Int. Armas simples e táticas, proteções leves. 5%: Ataque Especial (2 PE, +5; 3/4/5 PE e +10/+15/+20 em 25/55/85%). Trilha em 10%; poder de classe em 15, 30, 45, 60, 75 e 90%.",
    Especialista = "PV 16 + Vig (+2 nos múltiplos de 10%, +1 nos outros) · PE 3 + Pre (+3 + Pre) · Saúde 16 (+1). Perícias: 7 + Int à escolha. Armas simples, proteções leves. 5%: Eclético (2 PE) e Perito (2 PE, +1d6; +1d8/+1d10/+1d12 em 25/55/85%). Engenhosidade em 40% e 75%. Trilha em 10%.",
    Mundano = "Regra opcional (nível 0). PV 8 + Vig · PE 1 + Pre (limite 1 por turno) · Saúde 8. Treinado em 1 + Int perícias; armas simples. Empenho: ao fazer um teste, gaste 1 PE para +2. O Mundano não sobe de NSA: quando a história pedir, ele escolhe Combatente, Especialista ou Pesquisador e começa em 5%.",
    Pesquisador = "PV 12 + Vig (+1 por NSA) · PE 4 + Pre (+4 + Pre) · Saúde 20 (+1). Perícias: Ciências e Medicina, mais 3 + Int. Armas simples, proteções leves. 5%: Especialização (+2) e Protocolos de Campo (3 de 1º grau; 2º, 3º e 4º grau em 25/55/85%). DT dos protocolos: 10 + limite de PE + Int. Trilha em 10%.",
}

local function atr(sheet, a) return num(sheet["atr_" .. a], 1) end
ZM.atr = atr

function ZM.nivel(sheet)
    local nsa = num(string.match(tostring(sheet.nsa or "5"), "(%d+)"), 5)
    if nsa < 5 then nsa = 5 end
    if nsa > 100 then nsa = 100 end
    return math.floor(nsa / 5), nsa
end

-- =====================================================================
-- Condições: dados (d20) a menos por tipo de teste
-- =====================================================================
local function cond(sheet, k) return vdd(sheet[k]) end
ZM.cond = cond

ZM.kuruEstagios = {"—", "Incubação", "1. Tremores", "2. Riso", "3. Insano"}
local function kuruN(sheet)
    local k = sheet.kuru or "—"
    for i, v in ipairs(ZM.kuruEstagios) do if v == k then return i - 2 end end
    return -1
end
ZM.kuruN = kuruN   -- -1 sem, 0 incubação, 1 tremores, 2 riso, 3 insano

function ZM.penalidade(sheet, a, p, ataque, corpo)
    local pen, notas = 0, {}
    local function add(n, txt) pen = pen + n; notas[#notas + 1] = txt end
    if cond(sheet, "c_abalado") then add(1, "Abalado") end
    if cond(sheet, "c_apavorado") and p ~= nil then add(2, "Apavorado") end
    if cond(sheet, "f_choque") then add(1, "Choque") end
    local fisico = (a == "agi" or a == "for" or a == "vig")
    local mental = (a == "int" or a == "pre")
    local fraco = cond(sheet, "c_fraco") or cond(sheet, "c_fatigado")
    local debil = cond(sheet, "c_debilitado") or cond(sheet, "c_exausto")
    if fisico and debil then add(2, "Debilitado")
    elseif fisico and fraco then add(1, "Fraco") end
    if mental and cond(sheet, "c_esmorecido") then add(2, "Esmorecido")
    elseif mental and cond(sheet, "c_frustrado") then add(1, "Frustrado") end
    if ataque and (cond(sheet, "c_agarrado") or cond(sheet, "c_enredado")) then add(1, "Agarrado/Enredado") end
    if ataque and corpo and cond(sheet, "c_caido") then add(2, "Caído") end
    if (ataque or p == "percepcao") and cond(sheet, "c_ofuscado") then add(1, "Ofuscado") end
    if p == "percepcao" and cond(sheet, "c_fascinado") then add(2, "Fascinado") end
    if p == "iniciativa" and cond(sheet, "c_surdo") then add(2, "Surdo") end
    if p == "reflexos" and cond(sheet, "c_desprevenido") then add(1, "Desprevenido") end
    if (a == "agi" or a == "for") and cond(sheet, "c_cego") then add(2, "Cego") end
    if cond(sheet, "c_insano") and (p == "diplomacia" or p == "intuicao" or p == "vontade") then add(1, "Insano") end
    local kn = kuruN(sheet)
    if kn >= 1 and (p == "pontaria" or p == "crime" or p == "medicina" or (ataque and not corpo)) then add(1, "Kuru: tremores") end
    local est = sheet.sa_estagio or ""
    if est == "Em Transformação" then add(1, "Em Transformação") end
    if p == "vontade" and (est == "Abatido" or est == "Frágil") then add(1, est) end
    if p == "percepcao" and est == "Frágil" then add(1, "Frágil") end
    local man = num(sheet.pen_manual, 0)
    if man > 0 then add(man, "penalidade extra") end
    return pen, notas
end

-- texto com todas as penalidades valendo
function ZM.resumoPenalidades(sheet)
    local t = {}
    local function chk(desc, a, p, atk, corpo)
        local n, notas = ZM.penalidade(sheet, a, p, atk, corpo)
        local man = num(sheet.pen_manual, 0)
        if n > 0 then t[#t + 1] = desc .. ": −" .. n .. "d20 (" .. table.concat(notas, ", ") .. ")" end
    end
    chk("Testes de Agilidade e Força", "agi", nil, false)
    chk("Testes de Vigor", "vig", nil, false)
    chk("Testes de Intelecto e Presença", "int", nil, false)
    chk("Perícias (Presença)", "pre", "diplomacia", false)
    chk("Vontade", "pre", "vontade", false)
    chk("Percepção", "pre", "percepcao", false)
    chk("Iniciativa", "agi", "iniciativa", false)
    chk("Reflexos", "agi", "reflexos", false)
    chk("Ataque corpo a corpo", "for", "luta", true, true)
    chk("Ataque à distância", "agi", "pontaria", true, false)
    local extra = {}
    if sheet.carga_status ~= nil and sheet.carga_status ~= "" then extra[#extra + 1] = "Sobrecarregado: −5 em perícias com carga, Defesa −5, deslocamento −3 m." end
    if sheet.protecao == "Pesada (+10, RD 2)" then extra[#extra + 1] = "Proteção pesada: −5 em perícias com carga." end
    if sheet.protecao == "Colete de sucata (+3)" or sheet.escudo == "Escudo de placa (+1)" then extra[#extra + 1] = "Barulhento: −5 em Furtividade." end
    if kuruN(sheet) >= 2 then extra[#extra + 1] = "Kuru (Riso): −5 em Furtividade; Vontade DT 15 no início de cena tensa." end
    if cond(sheet, "c_lento") or cond(sheet, "c_exausto") then extra[#extra + 1] = "Deslocamento pela metade." end
    if cond(sheet, "c_enjoado") then extra[#extra + 1] = "Enjoado: só uma ação por rodada." end
    for _, e in ipairs(extra) do t[#t + 1] = e end
    if #t == 0 then return "Nenhuma penalidade." end
    return table.concat(t, "\n")
end

-- =====================================================================
-- Recalcular tudo
-- =====================================================================
ZM.treinos = {["0"] = "—", ["5"] = "Treinado", ["10"] = "Veterano", ["15"] = "Expert"}

local function somaRD(sheet)
    local t = {}
    local nomes = {{"rd_b", "B"}, {"rd_c", "C"}, {"rd_i", "I"}, {"rd_p", "P"}, {"rd_fogo", "Fogo"}}
    for _, n in ipairs(nomes) do
        local v = num(sheet[n[1]], 0)
        if v > 0 then t[#t + 1] = n[2] .. " " .. v end
    end
    if #t == 0 then return "—" end
    return table.concat(t, " · ")
end

function ZM.recalc(sheet)
    if sheet == nil then return end
    local nivel, nsa = ZM.nivel(sheet)
    local cl = ZM.classes[sheet.classe or ""] or ZM.classes.Combatente
    if cl.mundano then nivel, nsa = 1, 5 end
    local vig, pre, agi, forc = atr(sheet, "vig"), atr(sheet, "pre"), atr(sheet, "agi"), atr(sheet, "for")

    -- PV
    local pv = cl.pv + vig
    for n = 10, nsa, 5 do
        if cl.pvAv == -1 then
            if n % 10 == 0 then pv = pv + 2 else pv = pv + 1 end
        else
            pv = pv + cl.pvAv
        end
    end
    for _, m in ipairs({20, 40, 60, 80, 100}) do if nsa >= m then pv = pv + vig end end
    pv = pv + num(sheet.pv_bonus, 0)
    sheet.pv_max = pv
    if sheet.pv_atual == nil or sheet.pv_atual == "" then sheet.pv_atual = pv end

    -- PE e limite
    sheet.pe_max = (cl.pe + pre) * nivel + num(sheet.pe_bonus, 0)
    if sheet.pe_atual == nil or sheet.pe_atual == "" then sheet.pe_atual = sheet.pe_max end
    sheet.pe_lim = nivel
    sheet.classe_texto = ZM.textoClasse[sheet.classe or ""] or "Escolha a classe."

    -- Saúde
    local samax = cl.sa + (nivel - 1) + num(sheet.sa_bonus, 0) - num(sheet.sa_sequela, 0)
    if samax < 1 then samax = 1 end
    local samaxBase = cl.sa + (nivel - 1) + num(sheet.sa_bonus, 0)
    sheet.sa_max = samax
    local cont, estr = num(sheet.sa_contagio, 0), num(sheet.sa_estresse, 0)
    local atual = samax - cont - estr
    if atual < 0 then atual = 0 end
    sheet.sa_atual = atual
    local pct = atual / samax
    local est, idx
    if atual <= 0 then
        if cont > 0 then est = "Em Transformação"; idx = 5 else est = "Colapso"; idx = 6 end
    elseif pct > 0.75 then est = "Saudável"; idx = 1
    elseif pct > 0.50 then est = "Desgastado"; idx = 2
    elseif pct > 0.25 then est = "Abatido"; idx = 3
    else est = "Frágil"; idx = 4 end
    sheet.sa_estagio = est
    for i = 1, 6, 1 do
        if i == idx then sheet["sa_mk_" .. i] = "►" else sheet["sa_mk_" .. i] = "" end
    end
    if idx <= 4 then sheet.sa_efeito = ZM.estagios[idx].efeito else sheet.sa_efeito = ZM.finais[idx - 4].efeito end
    if cont > 0 then sheet.sa_contagiado = "CONTAGIADO (" .. cont .. " de contágio)" else sheet.sa_contagiado = "" end
    -- marca do máximo perdido
    local fr = samax / samaxBase
    local mi = 1
    if samax <= 0 then mi = 5 elseif fr < 0.25 then mi = 4 elseif fr < 0.5 then mi = 3 elseif fr < 0.75 then mi = 2 end
    sheet.sa_marca = ZM.marcas[mi].nome .. ": " .. ZM.marcas[mi].efeito

    -- Kuru
    local kn = kuruN(sheet)
    if kn < 0 then
        if vdd(sheet.kuru_portador) then sheet.kuru_efeito = "Portador: sem sintomas. Comer carne humana de novo leva direto ao estágio Riso."
        else sheet.kuru_efeito = "Sem Kuru. Comer carne humana: Fortitude DT 20 (25 se for cérebro ou carne crua); também é um fator de estresse de Horror." end
    elseif kn == 0 then
        sheet.kuru_efeito = "Incubação: sem sintomas por enquanto (" .. num(sheet.kuru_dias, 0) .. " dias). O mestre pode rolar em segredo."
    else
        sheet.kuru_efeito = ZM.kuru[kn].nome .. ": " .. ZM.kuru[kn].efeito
        if vdd(sheet.kuru_cuidado) then sheet.kuru_efeito = sheet.kuru_efeito .. "\nEm tratamento: não avança." end
    end
    if kn >= 3 then sheet.c_insano = true end

    -- Carga
    local cap = forc * 5
    if forc <= 0 then cap = 2 end
    local extraMochila = 0
    for _, it in ipairs(lista(sheet.inventario)) do
        if it.nome == "Mochila militar" then extraMochila = 2 end
    end
    cap = cap + num(sheet.carga_bonus, 0) + extraMochila
    sheet.carga_max = cap
    local usada = ZM.somaCarga(sheet)
    sheet.carga_usada = usada
    sheet.carga_texto = usada .. " / " .. cap
    local sobre = usada > cap
    if sobre then sheet.carga_status = "SOBRECARREGADO: −5 em perícias com carga, Defesa −5, deslocamento −3 m" else sheet.carga_status = "" end

    -- Defesa e deslocamento
    local def = 10 + agi + num(sheet.def_protecao, 0) + num(sheet.def_outros, 0)
    local notasDef = {}
    if sobre then def = def - 5; notasDef[#notasDef + 1] = "sobrecarga −5" end
    if cond(sheet, "c_desprevenido") or cond(sheet, "c_atordoado") or cond(sheet, "c_surpreendido") or cond(sheet, "c_agarrado") then
        def = def - 5; notasDef[#notasDef + 1] = "desprevenido −5" end
    if cond(sheet, "c_vulneravel") or cond(sheet, "c_fatigado") or cond(sheet, "c_exausto") then def = def - 2; notasDef[#notasDef + 1] = "vulnerável −2" end
    if cond(sheet, "c_indefeso") or cond(sheet, "c_inconsciente") or cond(sheet, "c_paralisado") or cond(sheet, "c_desmaiado") then
        def = def - 10; notasDef[#notasDef + 1] = "indefeso −10" end
    sheet.defesa = def
    if #notasDef > 0 then sheet.def_notas = "Defesa: " .. table.concat(notasDef, ", ") else sheet.def_notas = "" end
    local desl = num(sheet.desl_base, 9)
    if sobre then desl = desl - 3 end
    if cond(sheet, "c_lento") or cond(sheet, "c_cego") or cond(sheet, "c_exausto") then desl = desl / 2 end
    if cond(sheet, "c_imovel") or cond(sheet, "c_paralisado") or cond(sheet, "c_agarrado") then desl = 0 end
    if vdd(sheet.f_fratura) and (sheet.reg_perna_e == "Grave" or sheet.reg_perna_d == "Grave" or sheet.reg_perna_e == "Crítica" or sheet.reg_perna_d == "Crítica") then desl = desl / 2 end
    sheet.deslocamento = tostring(desl) .. " m"
    sheet.rd_texto = somaRD(sheet)
    sheet.prot_nome = (sheet.protecao or "Nenhuma")
    if sheet.escudo ~= nil and sheet.escudo ~= "" and sheet.escudo ~= "Nenhum" then sheet.prot_nome = sheet.prot_nome .. " + " .. sheet.escudo end

    -- Perícias
    local pesada = sheet.protecao == "Pesada (+10, RD 2)"
    local barulho = sheet.protecao == "Colete de sucata (+3)" or sheet.escudo == "Escudo de placa (+1)"
    for _, p in ipairs(ZM.pericias) do
        local tr = tostring(sheet["tr_" .. p.key] or "0")
        if ZM.treinos[tr] == nil then tr = "0" end
        sheet["trl_" .. p.key] = ZM.treinos[tr]
        local bonus = num(tr, 0) + num(sheet["ou_" .. p.key], 0)
        local temC = string.find(p.obs, "C", 1, true) ~= nil
        if sobre and temC then bonus = bonus - 5 end
        if pesada and temC then bonus = bonus - 5 end
        if barulho and p.key == "furtividade" then bonus = bonus - 5 end
        if kn >= 2 and p.key == "furtividade" then bonus = bonus - 5 end
        sheet["pt_" .. p.key] = (bonus >= 0) and ("+" .. bonus) or tostring(bonus)
        sheet["pb_" .. p.key] = bonus
        local nd = atr(sheet, p.atr)
        local pen = ZM.penalidade(sheet, p.atr, p.key, false)
        local dados = nd - pen
        local txt
        if dados <= 0 then txt = "2d20↓" else txt = dados .. "d20" end
        if string.find(p.obs, "T", 1, true) ~= nil and tr == "0" then txt = txt .. "*" end
        sheet["pr_" .. p.key] = txt
    end

    -- Machucado automático
    local pvat = num(sheet.pv_atual, pv)
    sheet.c_machucado = (pvat <= pv / 2)

    -- Resumo das condições
    local l = {}
    for _, c in ipairs(ZM.condicoes) do if cond(sheet, c.key) then l[#l + 1] = c.nome end end
    for _, c in ipairs(ZM.condferimento) do if cond(sheet, c.key) then l[#l + 1] = c.nome end end
    if sheet.doenca_atual ~= nil and sheet.doenca_atual ~= "" then l[#l + 1] = "Doente (" .. sheet.doenca_atual .. ")" end
    if kn >= 1 then l[#l + 1] = "Kuru " .. ZM.kuruEstagios[kn + 2] end
    for _, r in ipairs({{"reg_cabeca", "cabeça"}, {"reg_peito", "peito"}, {"reg_abdomen", "abdômen"}, {"reg_braco_e", "braço esq."}, {"reg_braco_d", "braço dir."},
                        {"reg_perna_e", "perna esq."}, {"reg_perna_d", "perna dir."}, {"reg_extremidades", "mãos/pés"}}) do
        local v = sheet[r[1]]
        if v ~= nil and v ~= "" and v ~= "—" then l[#l + 1] = v .. " (" .. r[2] .. ")" end
    end
    if #l == 0 then sheet.cond_resumo = "Nenhuma condição." else sheet.cond_resumo = table.concat(l, "  ·  ") end
    sheet.pen_resumo = ZM.resumoPenalidades(sheet)

    -- Origem
    local o = ZM.origem(sheet.origem)
    if o ~= nil then sheet.origem_poder = o.poder .. "  (Perícias: " .. o.pericias .. ")" else sheet.origem_poder = "Escolha a origem." end

    -- Cartuchos e materiais
    local ct = math.floor(num(sheet.ct, 0))
    if ct > 0 then
        local e = math.floor(ct / 25); local r = ct - e * 25
        local c = math.floor(r / 5); local b = r - c * 5
        sheet.ct_txt = "= " .. e .. " estojo" .. (e == 1 and "" or "s") .. ", " .. c .. " cápsula" .. (c == 1 and "" or "s") .. " e " .. b .. " bala" .. (b == 1 and "" or "s")
    else
        sheet.ct_txt = "Sem cartuchos."
    end
    local tot = 0
    for _, m in ipairs(ZM.materiais) do tot = tot + num(sheet["mat_" .. m.key], 0) * m.valor end
    sheet.mat_total = "Total em material: " .. tot .. " ct"

    ZM.recalcRep(sheet)
end

-- =====================================================================
-- Carga
-- =====================================================================
function ZM.somaCarga(sheet)
    local total = 0
    for _, it in ipairs(lista(sheet.inventario)) do
        total = total + num(it.espacos, 0) * num(it.qtd, 1)
    end
    for _, a in ipairs(lista(sheet.armas)) do
        if not vdd(a.na_mochila) then total = total + num(a.esp, 0) end
    end
    total = total + num(sheet.carga_extra, 0)
    return total
end

-- =====================================================================
-- Testes
-- =====================================================================
function ZM.teste(sheet, nd, bonus, titulo, dt, depois)
    local pior = false
    if nd <= 0 then nd = 2; pior = true end
    rolar(sheet, nd .. "d20", titulo, function(rolagem)
        local d = dadosDe(rolagem)
        local esc = d[1] or 0
        for i = 2, #d, 1 do
            if pior then if d[i] < esc then esc = d[i] end
            else if d[i] > esc then esc = d[i] end end
        end
        local total = esc + bonus
        local msg = "[" .. nomePers(sheet) .. "] " .. titulo .. ": " .. (pior and "pior" or "maior") .. " de (" .. joinNums(d) .. ") = " .. esc
        if bonus >= 0 then msg = msg .. " + " .. bonus else msg = msg .. " − " .. (-bonus) end
        msg = msg .. " = " .. total
        local passou = nil
        if dt ~= nil then
            passou = (total >= dt)
            if passou then msg = msg .. "  (DT " .. dt .. ": PASSOU)" else msg = msg .. "  (DT " .. dt .. ": FALHOU por " .. (dt - total) .. ")" end
        end
        if esc == 20 then msg = msg .. "  — 20 natural!" end
        if esc == 1 then msg = msg .. "  — 1 natural." end
        ZM.enviar(sheet, msg)
        if depois ~= nil then depois(total, esc, passou) end
    end)
end

function ZM.dadosPericia(sheet, key, ataque, corpo)
    for _, p in ipairs(ZM.pericias) do
        if p.key == key then
            local pen, notas = ZM.penalidade(sheet, p.atr, p.key, ataque, corpo)
            return atr(sheet, p.atr) - pen, num(sheet["pb_" .. key], 0), p, notas
        end
    end
    return 1, 0, nil, {}
end

function ZM.rolarPericia(sheet, key, dt, depois, extraBonus, rotulo)
    ZM.recalc(sheet)
    local nd, bonus, p, notas = ZM.dadosPericia(sheet, key)
    bonus = bonus + (extraBonus or 0)
    local titulo = rotulo or (p and p.nome or key)
    if p ~= nil and string.find(p.obs, "T", 1, true) ~= nil and tostring(sheet["tr_" .. key] or "0") == "0" then titulo = titulo .. " (só treinada!)" end
    if #notas > 0 then titulo = titulo .. " (−d20: " .. table.concat(notas, ", ") .. ")" end
    if dt == nil and num(sheet.dt_alvo, 0) > 0 then dt = num(sheet.dt_alvo, 0) end
    ZM.teste(sheet, nd, bonus, titulo, dt, depois)
end

function ZM.rolarAtributo(sheet, a)
    local nomes = {agi = "Agilidade", ["for"] = "Força", int = "Intelecto", pre = "Presença", vig = "Vigor"}
    local pen, notas = ZM.penalidade(sheet, a, nil, false)
    local t = nomes[a] or a
    if #notas > 0 then t = t .. " (−d20: " .. table.concat(notas, ", ") .. ")" end
    local dt = nil
    if num(sheet.dt_alvo, 0) > 0 then dt = num(sheet.dt_alvo, 0) end
    ZM.teste(sheet, atr(sheet, a) - pen, 0, t, dt)
end

function ZM.ciclarTreino(sheet, key)
    local ordem = {["0"] = "5", ["5"] = "10", ["10"] = "15", ["15"] = "0"}
    local tr = tostring(sheet["tr_" .. key] or "0")
    sheet["tr_" .. key] = ordem[tr] or "5"
    ZM.recalc(sheet)
end

-- =====================================================================
-- Armas e ataques
-- =====================================================================
function ZM.arma(nome) return achar(ZM.armas, "nome", nome) end

function ZM.listaArmas()
    local t = {}
    for _, a in ipairs(ZM.armas) do t[#t + 1] = a.nome end
    t[#t + 1] = "Outra (manual)"
    return t
end

function ZM.infoArma(item)
    local per = (item.pericia == "luta") and "Luta" or "Pontaria"
    local t = per .. " · tipo " .. (item.tipo or "?") .. " · Alerta +" .. num(item.alerta, 0)
    if vdd(item.espalha) then t = t .. " · espalha (região aleatória)" end
    return t
end

function ZM.preencherArma(item)
    local a = ZM.arma(item.modelo)
    if a == nil then item.info = ZM.infoArma(item); return end
    if item.nome == nil or item.nome == "" or item.nome == item.modelo_antigo then item.nome = a.nome end
    item.modelo_antigo = a.nome
    item.dano = a.dano
    item.critico = a.crit
    item.alcance = a.alcance
    item.tipo = a.tipo
    item.esp = num(a.esp, 0)
    item.alerta = a.alerta
    item.pericia = a.pericia
    item.espalha = a.espalha
    item.nota = a.nota
    item.info = ZM.infoArma(item)
    local root = ZM.raiz(item)
    if not vdd(item.na_mochila) and root ~= nil and root ~= item then
        item.na_mochila = true
        ZM.novoItem(nil, root, a.nome, a.cat, a.esp, 1, "Arma (aparece também em Armas e ataques).", 0)
    end
    ZM.recalc(root)
end

local function parseCrit(c)
    c = c or "x2"
    local margem = tonumber(string.match(c, "^(%d+)")) or 20
    local mult = tonumber(string.match(c, "x(%d+)")) or 2
    return margem, mult
end
ZM.parseCrit = parseCrit

local function escolherDano(d, duas)
    d = d or "1d6"
    local a, b = string.match(d, "^([^/]+)/(.+)$")
    if a ~= nil then if duas then return b else return a end end
    return d
end

local function multDados(expr, k)
    local n, f = string.match(expr, "^(%d+)d(%d+)$")
    if n == nil then return expr end
    return (tonumber(n) * k) .. "d" .. f
end

ZM.regioes = {"Cabeça", "Peito", "Peito", "Peito", "Abdômen", "Braço", "Braço", "Perna", "Perna", "Extremidades"}
ZM.miras = {"1d10 (sem escolher)", "Peito", "Abdômen", "Braço", "Perna", "Cabeça (−1d20)", "Mãos e pés (−1d20)", "Cabeça + Mirar", "Mãos e pés + Mirar"}
ZM.mira = {
    ["1d10 (sem escolher)"] = {pen = 0, reg = nil},
    ["Peito"] = {pen = 0, reg = "Peito"}, ["Abdômen"] = {pen = 0, reg = "Abdômen"},
    ["Braço"] = {pen = 0, reg = "Braço"}, ["Perna"] = {pen = 0, reg = "Perna"},
    ["Cabeça (−1d20)"] = {pen = 1, reg = "Cabeça"}, ["Mãos e pés (−1d20)"] = {pen = 1, reg = "Extremidades"},
    ["Cabeça + Mirar"] = {pen = 0, reg = "Cabeça", mirar = true}, ["Mãos e pés + Mirar"] = {pen = 0, reg = "Extremidades", mirar = true},
}

function ZM.atacar(item)
    local sheet = ZM.raiz(item)
    ZM.recalc(sheet)
    local per = item.pericia or "luta"
    local corpo = (per == "luta")
    local nd, bonus, p, notas = ZM.dadosPericia(sheet, per, true, corpo)
    bonus = bonus + num(item.bonus_ataque, 0)
    local mira = ZM.mira[item.mira or ""] or ZM.mira["1d10 (sem escolher)"]
    local reg = mira.reg
    local extra = ""
    if vdd(item.espalha) then
        reg = nil
        if mira.reg ~= nil then extra = extra .. " [espalha: região aleatória]" end
    else
        if mira.pen > 0 then nd = nd - mira.pen; extra = extra .. " [mirando: −1d20]" end
        if mira.mirar then extra = extra .. " [Mirar: ação de movimento]" end
    end
    if #notas > 0 then extra = extra .. " (−d20: " .. table.concat(notas, ", ") .. ")" end
    local margem = parseCrit(item.critico)
    local titulo = "Ataque: " .. (item.nome or item.modelo or "arma") .. extra
    local dt = nil
    if num(sheet.def_alvo, 0) > 0 then dt = num(sheet.def_alvo, 0) end
    local al = num(item.alerta, 0)
    if al > 0 then ZM.alerta(sheet, al, nil, true) end
    ZM.teste(sheet, nd, bonus, titulo, dt, function(total, nat, passou)
        local crit = nat >= margem
        item.ultimo_critico = crit
        local msg = ""
        if crit then msg = "CRÍTICO (margem " .. margem .. ")! " end
        if reg == nil then
            rolar(sheet, "1d10", "Região do acerto", function(r)
                local v = dadosDe(r)[1] or 2
                item.ultima_regiao = ZM.regioes[v]
                ZM.enviar(sheet, msg .. "Região: " .. ZM.regioes[v] .. " (1d10 = " .. v .. "). Alerta +" .. al .. ".")
            end)
        else
            item.ultima_regiao = reg
            ZM.enviar(sheet, msg .. "Região escolhida: " .. reg .. ". Alerta +" .. al .. ".")
        end
    end)
end

function ZM.danoArma(item)
    local sheet = ZM.raiz(item)
    local base = escolherDano(item.dano, vdd(item.duas_maos))
    local crit = vdd(item.ultimo_critico)
    local _, mult = parseCrit(item.critico)
    local reg = item.ultima_regiao or ""
    local k, notas = 1, ""
    if crit then k = k * mult; notas = notas .. " crítico x" .. mult end
    if reg == "Cabeça" then k = k * 2; notas = notas .. " cabeça (dados x2)" end
    local expr = multDados(base, k)
    local bonus = num(item.bonus_dano, 0)
    if item.pericia == "luta" then bonus = bonus + atr(sheet, "for"); notas = notas .. " +Força" end
    if bonus > 0 then expr = expr .. "+" .. bonus elseif bonus < 0 then expr = expr .. bonus end
    rolar(sheet, expr, "Dano: " .. (item.nome or item.modelo or "arma") .. notas, function(r)
        local total = r.resultado or 0
        if reg == "Extremidades" then ZM.enviar(sheet, "Mãos e pés: metade do dano = " .. math.floor(total / 2) .. ".") end
        item.ultimo_critico = false
    end)
end

-- =====================================================================
-- Proteção
-- =====================================================================
ZM.protecoes = {
    ["Nenhuma"] = {def = 0, rd = 0, nota = "Sem proteção."},
    ["Leve (+5)"] = {def = 5, rd = 0, nota = "Colete ou jaqueta reforçada. Cobre o tronco. 2 espaços."},
    ["Pesada (+10, RD 2)"] = {def = 10, rd = 2, nota = "Colete, capacete e joelheiras. RD 2 contra balístico, corte, impacto e perfuração. −5 em perícias com carga. 5 espaços."},
    ["Colete de sucata (+3)"] = {def = 3, rd = 0, nota = "Proteção improvisada: não soma com outra proteção. −5 em Furtividade. 2 espaços."},
}
ZM.escudos = {["Nenhum"] = 0, ["Escudo (+2)"] = 2, ["Escudo de placa (+1)"] = 1}

function ZM.aplicarProtecao(sheet)
    local p = ZM.protecoes[sheet.protecao or "Nenhuma"] or ZM.protecoes["Nenhuma"]
    local e = ZM.escudos[sheet.escudo or "Nenhum"] or 0
    sheet.def_protecao = p.def + e
    sheet.rd_b = p.rd; sheet.rd_c = p.rd; sheet.rd_i = p.rd; sheet.rd_p = p.rd
    local n = p.nota
    if e > 0 then n = n .. " Escudo: +" .. e .. " na Defesa (empunhado em uma mão)." end
    sheet.prot_notas = n
    ZM.recalc(sheet)
end

-- =====================================================================
-- Ferimentos localizados
-- =====================================================================
function ZM.indiceRegiao(reg)
    local m = {["Cabeça"] = 1, ["Peito"] = 2, ["Abdômen"] = 3, ["Braço"] = 4, ["Perna"] = 5, ["Extremidades"] = 6}
    return m[reg]
end

function ZM.ferimentoGrave(sheet)
    local reg = sheet.fer_regiao or "Sem escolher (1d10)"
    if reg == "Braço esq." or reg == "Braço dir." then reg = "Braço" end
    if reg == "Perna esq." or reg == "Perna dir." then reg = "Perna" end
    if reg == "Mãos e pés" then reg = "Extremidades" end
    local mod = 0
    if vdd(sheet.fer_calibre) then mod = mod + 1 end
    if vdd(sheet.fer_protecao) then mod = mod - 1 end
    local function tabela(r)
        local idx = ZM.indiceRegiao(r) or 2
        rolar(sheet, "1d6", "Ferimento grave: " .. r, function(rr)
            local v = (dadosDe(rr)[1] or 1) + mod
            if v < 1 then v = 1 end
            if v > 6 then v = 6 end
            local linha = ZM.grave[idx]
            local txt
            if v <= 2 then txt = linha.r12 elseif v <= 4 then txt = linha.r34 elseif v == 5 then txt = linha.r5 else txt = linha.r6 end
            local grav = {"Leve", "Leve", "Média", "Média", "Grave", "Crítica"}
            sheet.fer_ultimo = r .. " (" .. v .. ", " .. grav[v] .. "): " .. txt
            if ZM.gastarProtecao ~= nil then ZM.gastarProtecao(sheet, r) end
            ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] FERIMENTO GRAVE — " .. r .. ", resultado " .. v .. " (" .. grav[v] .. "): " .. txt ..
                "  Fortitude DT " .. ((mod > 0) and 20 or 15) .. " transforma em contusão.")
        end)
    end
    if reg == "Sem escolher (1d10)" then
        rolar(sheet, "1d10", "Região", function(r)
            local v = dadosDe(r)[1] or 2
            tabela(ZM.regioes[v])
        end)
    else
        tabela(reg)
    end
end

function ZM.testeFerimento(sheet)
    local dt = 15
    if vdd(sheet.fer_calibre) then dt = 20 end
    ZM.rolarPericia(sheet, "fortitude", dt, function(total, nat, passou)
        if passou then ZM.enviar(sheet, "Resistiu: o ferimento grave vira CONTUSÃO (−1d20 com a região até descansar).") end
    end)
end

function ZM.danoRecebido(sheet)
    ZM.recalc(sheet)
    local dano = num(sheet.dano_recebido, 0)
    if dano <= 0 then return end
    local pvmax = num(sheet.pv_max, 1)
    local pv = num(sheet.pv_atual, pvmax) - dano
    if pv < 0 then pv = 0 end
    sheet.pv_atual = pv
    local msg = "[" .. nomePers(sheet) .. "] sofre " .. dano .. " de dano (PV " .. pv .. "/" .. pvmax .. ")."
    if dano >= pvmax / 3 then msg = msg .. " Dano de 1/3 dos PV ou mais: FERIMENTO GRAVE (aba Combate)." end
    ZM.enviar(sheet, msg)
    if dano >= pvmax / 2 then
        local dt = 15 + 2 * math.floor(dano / 10)
        ZM.rolarPericia(sheet, "fortitude", dt, function(total, nat, passou)
            if not passou then
                sheet.c_desmaiado = true
                ZM.enviar(sheet, "DANO MASSIVO: " .. nomePers(sheet) .. " está DESMAIADO por 1d2 turnos (indefeso).")
            end
            ZM.recalc(sheet)
        end, 0, "Fortitude contra dano massivo")
    end
    if pv <= 0 then sheet.c_morrendo = true end
    sheet.dano_recebido = ""
    ZM.recalc(sheet)
end

-- =====================================================================
-- Saúde: contágio, estresse, doenças, recuperação
-- =====================================================================
function ZM.exposicao(sheet)
    local f = achar(ZM.contagio, "nome", sheet.sa_fonte) or ZM.contagio[1]
    local _, nsa = ZM.nivel(sheet)
    local dt = f.dt + math.floor(nsa / 20) + num(sheet.sa_dt_extra, 0)
    if string.find(sheet.sa_marca or "", "Marcado", 1, true) == 1 or string.find(sheet.sa_marca or "", "Contaminado", 1, true) == 1 or string.find(sheet.sa_marca or "", "Latente", 1, true) == 1 then dt = dt + 2 end
    ZM.rolarPericia(sheet, "fortitude", dt, function(total, nat, passou)
        if passou then
            ZM.enviar(sheet, "Exposição (" .. f.nome .. "): resistiu.")
        else
            rolar(sheet, f.perda, "Perda de Saúde (contágio)", function(r)
                local v = r.resultado or 0
                sheet.sa_contagio = num(sheet.sa_contagio, 0) + v
                ZM.recalc(sheet)
                ZM.enviar(sheet, "Contágio +" .. v .. ". Saúde " .. sheet.sa_atual .. "/" .. sheet.sa_max .. " (" .. sheet.sa_estagio .. ").")
            end)
        end
    end, 0, "Fortitude contra contágio")
end

function ZM.testeEstresse(sheet, nomeFator)
    local f = achar(ZM.estresse, "nome", nomeFator or sheet.sa_fator) or ZM.estresse[1]
    ZM.rolarPericia(sheet, "vontade", f.dt, function(total, nat, passou)
        if passou then
            ZM.enviar(sheet, "Estresse (" .. f.nome .. "): aguentou.")
        else
            rolar(sheet, f.perda, "Perda de Saúde (estresse)", function(r)
                local v = r.resultado or 0
                sheet.sa_estresse = num(sheet.sa_estresse, 0) + v
                ZM.recalc(sheet)
                ZM.enviar(sheet, "Estresse +" .. v .. ". Saúde " .. sheet.sa_atual .. "/" .. sheet.sa_max .. " (" .. sheet.sa_estagio .. ").")
            end)
        end
    end, 0, "Vontade contra estresse (" .. f.nome .. ")")
end

function ZM.doenca(nome)
    local d = achar(ZM.doencas, "nome", nome)
    if d ~= nil then return d.efeito .. " Remédio: " .. d.remedio .. "." end
    d = achar(ZM.doencasEsp, "nome", nome)
    if d ~= nil then return d.efeito .. " Tratamento: " .. d.trat .. "." end
    return ""
end

function ZM.escolherDoenca(sheet)
    if sheet.doenca_atual == nil or sheet.doenca_atual == "" then
        sheet.doenca_efeito = ""; sheet.doenca_dias = ""
    else
        sheet.doenca_efeito = ZM.doenca(sheet.doenca_atual) .. " Cada dia doente: −1 de Saúde (Estresse)."
    end
    ZM.recalc(sheet)
end

function ZM.testeDoenca(sheet)
    ZM.recalc(sheet)
    local dts = {["Desgastado"] = 10, ["Abatido"] = 13, ["Frágil"] = 16}
    local dt = dts[sheet.sa_estagio or ""]
    if dt ~= nil and vdd(sheet.sujo) then dt = dt + 2 end
    if dt == nil then
        ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] está " .. (sheet.sa_estagio or "?") .. ": sem teste de doença hoje.")
        return
    end
    if sheet.doenca_atual ~= nil and sheet.doenca_atual ~= "" then
        ZM.enviar(sheet, "Já está doente (" .. sheet.doenca_atual .. "). Uma doença por vez.")
        return
    end
    ZM.rolarPericia(sheet, "fortitude", dt, function(total, nat, passou)
        if passou then return end
        rolar(sheet, "1d12", "Doença comum", function(r)
            local v = dadosDe(r)[1] or 1
            local d = ZM.doencas[v]
            local dias = "1d4"
            if v == 12 then dias = "1d4+2" end
            rolar(sheet, dias, "Duração (dias)", function(rd)
                sheet.doenca_atual = d.nome
                sheet.doenca_dias = rd.resultado
                sheet.doenca_efeito = d.efeito .. " Remédio: " .. d.remedio .. ". Cada dia doente: −1 de Saúde (Estresse)."
                ZM.recalc(sheet)
                ZM.enviar(sheet, "Doença: " .. d.nome .. " por " .. (rd.resultado or 1) .. " dias. " .. d.efeito)
            end)
        end)
    end, 0, "Fortitude contra doença")
end

function ZM.passarDiaDoente(sheet)
    if sheet.doenca_atual == nil or sheet.doenca_atual == "" then return end
    sheet.sa_estresse = num(sheet.sa_estresse, 0) + 1
    local d = num(sheet.doenca_dias, 1) - 1
    if d <= 0 then
        ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] se recuperou de " .. sheet.doenca_atual .. ".")
        sheet.doenca_atual = ""; sheet.doenca_dias = ""; sheet.doenca_efeito = ""
    else
        sheet.doenca_dias = d
    end
    ZM.recalc(sheet)
end

function ZM.curarDoenca(sheet)
    sheet.doenca_atual = ""; sheet.doenca_dias = ""; sheet.doenca_efeito = ""
    ZM.recalc(sheet)
end

function ZM.recuperar(sheet, coluna, expr, titulo)
    rolar(sheet, expr, titulo, function(r)
        local v = r.resultado or 0
        local campo = "sa_" .. coluna
        local atual = num(sheet[campo], 0) - v
        if atual < 0 then atual = 0 end
        sheet[campo] = atual
        ZM.recalc(sheet)
        ZM.enviar(sheet, titulo .. ": recupera " .. v .. " (" .. coluna .. "). Saúde " .. sheet.sa_atual .. "/" .. sheet.sa_max .. ".")
    end)
end

function ZM.recuperarFixo(sheet, coluna, v, titulo)
    local campo = "sa_" .. coluna
    sheet[campo] = math.max(0, num(sheet[campo], 0) - v)
    ZM.recalc(sheet)
    ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] " .. titulo .. ": recupera " .. v .. " (" .. coluna .. ").")
end

function ZM.recuperarManual(sheet)
    local v = num(sheet.sa_trat, 0)
    if v <= 0 then return end
    ZM.recuperarFixo(sheet, "contagio", v, "Tratamento")
    sheet.sa_trat = ""
end

function ZM.descansar(sheet, tipo)
    ZM.recalc(sheet)
    local lim = num(sheet.pe_lim, 1)
    local k = {precario = 0.5, normal = 1, confortavel = 2}
    local q = math.floor(lim * (k[tipo] or 1))
    if q < 1 then q = 1 end
    local pv = math.min(num(sheet.pv_atual, 0) + q, num(sheet.pv_max, 0))
    local pe = math.min(num(sheet.pe_atual, 0) + q, num(sheet.pe_max, 0))
    sheet.pv_atual = pv
    sheet.pe_atual = pe
    local nomes = {precario = "precário", normal = "normal", confortavel = "confortável"}
    ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] descansa (" .. (nomes[tipo] or tipo) .. "): +" .. q .. " PV e +" .. q .. " PE.")
    if sheet.doenca_atual ~= "Insônia" and kuruN(sheet) < 2 then
        if tipo == "precario" then
            rolar(sheet, "1d2", "Estresse sem abrigo (2 = recupera 1)", function(r)
                if (r.resultado or 1) >= 2 then sheet.sa_estresse = math.max(0, num(sheet.sa_estresse, 0) - 1) end
                ZM.recalc(sheet)
            end)
        else
            ZM.recuperar(sheet, "estresse", "1d4", "Noite em abrigo")
        end
    end
    sheet.f_contusao = false; sheet.f_choque = false; sheet.c_fatigado = false
    for _, r in ipairs({"reg_cabeca", "reg_peito", "reg_abdomen", "reg_braco_e", "reg_braco_d", "reg_perna_e", "reg_perna_d", "reg_extremidades"}) do
        if sheet[r] == "Contusão" then sheet[r] = "—" end
    end
    ZM.recalc(sheet)
end

-- =====================================================================
-- Kuru
-- =====================================================================
local function setKuru(sheet, n)
    if n > 3 then n = 3 end
    sheet.kuru = ZM.kuruEstagios[n + 2]
end

function ZM.comerCarne(sheet, dt)
    local kn = kuruN(sheet)
    if kn >= 0 then
        setKuru(sheet, math.max(kn + 1, 1))
        rolar(sheet, "1d4+2", "Dias até o próximo estágio", function(r) sheet.kuru_dias = r.resultado; ZM.recalc(sheet) end)
        ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] comeu carne humana de novo: o Kuru sobe para " .. sheet.kuru .. ".")
        ZM.recalc(sheet)
        return
    end
    if vdd(sheet.kuru_portador) then
        setKuru(sheet, 2)
        rolar(sheet, "1d4+2", "Dias até o próximo estágio", function(r) sheet.kuru_dias = r.resultado; ZM.recalc(sheet) end)
        ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] é portador de Kuru e comeu carne humana: direto para o Riso.")
        ZM.recalc(sheet)
        return
    end
    ZM.rolarPericia(sheet, "fortitude", dt, function(total, nat, passou)
        if passou then
            ZM.enviar(sheet, "Não pegou Kuru desta vez. Comer gente ainda é Horror: role Vontade DT 15 (aba Saúde, Estresse).")
        else
            sheet.kuru = "Incubação"
            rolar(sheet, "1d4+2", "Incubação do Kuru (dias, em segredo)", function(r) sheet.kuru_dias = r.resultado; ZM.recalc(sheet) end)
            ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] contraiu Kuru. Comer gente também é Horror: Vontade DT 15.")
        end
        ZM.recalc(sheet)
    end, 0, "Fortitude contra Kuru")
end

function ZM.diaKuru(sheet)
    local kn = kuruN(sheet)
    if kn < 0 then return end
    if kn >= 2 then sheet.sa_estresse = num(sheet.sa_estresse, 0) + 1 end
    if vdd(sheet.kuru_cuidado) and kn >= 1 then
        ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] segue em tratamento: o Kuru não avança hoje.")
        ZM.recalc(sheet)
        return
    end
    local d = num(sheet.kuru_dias, 1) - 1
    if d <= 0 and kn < 3 then
        setKuru(sheet, kn + 1)
        ZM.enviar(sheet, "[" .. nomePers(sheet) .. "]: o Kuru avança para " .. sheet.kuru .. ".")
        rolar(sheet, "1d4+2", "Dias até o próximo estágio", function(r) sheet.kuru_dias = r.resultado; ZM.recalc(sheet) end)
    else
        sheet.kuru_dias = math.max(d, 0)
    end
    ZM.recalc(sheet)
end

function ZM.recuarKuru(sheet)
    local kn = kuruN(sheet)
    if kn < 0 then return end
    if kn <= 1 then
        sheet.kuru = "—"; sheet.kuru_portador = true; sheet.kuru_dias = ""
    else
        setKuru(sheet, kn - 1)
    end
    if kuruN(sheet) < 3 then sheet.c_insano = false end
    ZM.enviar(sheet, "[" .. nomePers(sheet) .. "]: o Kuru recua para " .. (sheet.kuru == "—" and "portador (sem sintomas)" or sheet.kuru) .. ".")
    ZM.recalc(sheet)
end

-- =====================================================================
-- Condições
-- =====================================================================
function ZM.limparCondicoes(sheet)
    for _, c in ipairs(ZM.condicoes) do sheet[c.key] = false end
    ZM.recalc(sheet)
end

-- =====================================================================
-- Reputação, abrigo, Alerta, veículo, animal
-- =====================================================================
ZM.faccoes = {"cordao", "vizinhanca", "corvos", "instituto"}
function ZM.nivelRep(p)
    if p >= 18 then return "Irmão"
    elseif p >= 12 then return "Aliado"
    elseif p >= 7 then return "Amigo"
    elseif p >= 3 then return "Conhecido"
    elseif p >= -1 then return "Desconhecido"
    elseif p >= -4 then return "Desconfiado"
    elseif p >= -9 then return "Hostil"
    else return "Inimigo" end
end

function ZM.rep(sheet, f, d)
    sheet["rep_" .. f] = num(sheet["rep_" .. f], 0) + d
    ZM.recalc(sheet)
end

function ZM.recalcRep(sheet)
    local ordem = {Conhecido = 1, Amigo = 2, Aliado = 3, ["Irmão"] = 4}
    for _, f in ipairs(ZM.faccoes) do
        local nv = ZM.nivelRep(num(sheet["rep_" .. f], 0))
        sheet["rep_nivel_" .. f] = nv
        local o = ordem[nv]
        if o == nil then
            local r = achar(ZM.repNiveis, "nome", nv)
            sheet["rep_benef_" .. f] = r and r.postura or ""
        else
            local t = {}
            for i = o, 1, -1 do
                local b = ZM.repBenef[f][i]
                if b ~= nil then t[#t + 1] = b.nivel .. ": " .. b.benef end
            end
            sheet["rep_benef_" .. f] = table.concat(t, "\n")
        end
    end
    -- defesa do abrigo pelas melhorias prontas
    local da = 0
    for _, m in ipairs(lista(sheet.melhorias)) do
        if vdd(m.pronta) then
            local v = tonumber(string.match(m.efeito or "", "DA %+(%d+)"))
            if v ~= nil then da = da + v end
        end
    end
    sheet.ab_da = da + num(sheet.ab_da_extra, 0)
    local pt = achar(ZM.portes, "nome", sheet.ab_porte)
    if pt ~= nil then sheet.ab_porte_txt = pt.ex .. ". Até " .. pt.max .. " melhorias. Descanso inicial: " .. pt.desc .. ". Montar: " .. pt.montar
    else sheet.ab_porte_txt = "" end
    -- faixas do Alerta
    local ajuste = {["Médio"] = 0, ["Alto"] = -1, ["Muito alto"] = -2, ["Subsolo / ermo"] = 1, ["Abrigo fortificado"] = 2}
    local a = ajuste[sheet.al_zona or "Médio"] or 0
    sheet.al_faixas = "Faixas: " .. (4 + a) .. " Errantes · " .. (8 + a) .. " pequena horda · " .. (12 + a) .. " horda grande · " .. (16 + a) .. " Brutamontes e Chefe · " .. (20 + a) .. " Gigante (humanos em " .. (6 + a) .. ")"
end

function ZM.alerta(sheet, delta, motivo, silencioso)
    local antes = num(sheet.al_valor, 0)
    local v = antes + delta
    if v < 0 then v = 0 end
    sheet.al_valor = v
    local ajuste = {["Médio"] = 0, ["Alto"] = -1, ["Muito alto"] = -2, ["Subsolo / ermo"] = 1, ["Abrigo fortificado"] = 2}
    local a = ajuste[sheet.al_zona or "Médio"] or 0
    local faixas = {{4 + a, "1d4 Errantes em 1d4 rodadas"}, {6 + a, "patrulha humana (se houver gente)"}, {8 + a, "pequena horda: 2d6 com 1 Corredor"},
                    {12 + a, "horda grande, Corredores e Gritador"}, {16 + a, "Brutamontes, Inchados e um Chefe"}, {20 + a, "Gigante, Ceifador ou Urso (risco alto+)"}}
    for _, f in ipairs(faixas) do
        if antes < f[1] and v >= f[1] then ZM.enviar(sheet, "ALERTA " .. v .. " (faixa " .. f[1] .. "): " .. f[2] .. ".") end
    end
end

function ZM.ataqueAbrigo(sheet)
    local tipos = {["Escaramuça"] = "2d4", ["Ataque"] = "4d4", ["Cerco"] = "6d4", ["Horda"] = "8d4"}
    local t = sheet.ab_ataque or "Escaramuça"
    ZM.recalc(sheet)
    rolar(sheet, tipos[t] or "2d4", "Força do ataque (" .. t .. ")", function(r)
        local forca = r.resultado or 0
        rolar(sheet, "2d6", "Defesa do abrigo (DA + guarnição + 2d6)", function(r2)
            local def = num(sheet.ab_da, 0) + num(sheet.ab_guarnicao, 0) + num(sheet.pop_vigia, 0) + (r2.resultado or 0)
            local msg = "Ataque ao abrigo: força " .. forca .. " contra defesa " .. def .. ". "
            if def >= forca then msg = msg .. "O abrigo AGUENTOU." else msg = msg .. "INVADIDO por " .. (forca - def) .. ": veja as consequências no livro (Abrigo, Capítulo 9)." end
            ZM.enviar(sheet, msg)
        end)
    end)
end

function ZM.previaMelhoria(sheet)
    local m = achar(ZM.melhorias, "nome", sheet.mel_escolha)
    if m == nil then sheet.mel_previa = ""; return end
    sheet.mel_previa = m.grupo .. " · " .. m.pecas .. " peças, " .. m.dias .. " dia(s). " .. m.efeito
end

function ZM.adicionarMelhoria(form, sheet)
    local m = achar(ZM.melhorias, "nome", sheet.mel_escolha)
    if m == nil then return end
    local n = form.rclMelh:append()
    if n ~= nil then
        n.nome = m.nome; n.pecas = m.pecas; n.dias = m.dias; n.efeito = m.efeito; n.pronta = false
    end
    ZM.recalc(sheet)
end

-- =====================================================================
-- Origem, classe e NSA
-- =====================================================================
function ZM.origem(nome) return achar(ZM.origens, "nome", nome) end

function ZM.aplicarOrigem(sheet)
    local o = ZM.origem(sheet.origem)
    if o == nil then ZM.recalc(sheet); return end
    for _, p in ipairs(ZM.pericias) do
        if string.find(o.pericias, p.nome, 1, true) then
            local tr = tostring(sheet["tr_" .. p.key] or "0")
            if tr == "0" then sheet["tr_" .. p.key] = "5" end
        end
    end
    ZM.recalc(sheet)
end

function ZM.ganhosNSA(nsa)
    local g = {
        [5] = "Habilidade inicial da classe", [10] = "Trilha (1º poder)", [15] = "Poder de classe", [20] = "+1 atributo",
        [25] = "Melhoria da habilidade de classe", [30] = "Poder de classe", [35] = "Grau de treinamento (veterano)",
        [40] = "Trilha (2º poder)", [45] = "Poder de classe", [50] = "+1 atributo; Versatilidade", [55] = "Melhoria da habilidade de classe",
        [60] = "Poder de classe", [65] = "Trilha (3º poder)", [70] = "Grau de treinamento (expert)", [75] = "Poder de classe",
        [80] = "+1 atributo", [85] = "Melhoria final da habilidade de classe", [90] = "Poder de classe", [95] = "+1 atributo", [100] = "Trilha (4º poder)"}
    return g[nsa] or ""
end

function ZM.subirNSA(sheet)
    local _, nsa = ZM.nivel(sheet)
    if nsa >= 100 then return end
    ZM.recalc(sheet)
    local antigoPV, antigoPE = num(sheet.pv_max, 0), num(sheet.pe_max, 0)
    sheet.nsa = (nsa + 5) .. "%"
    ZM.recalc(sheet)
    local dpv, dpe = num(sheet.pv_max, 0) - antigoPV, num(sheet.pe_max, 0) - antigoPE
    sheet.pv_atual = num(sheet.pv_atual, 0) + dpv
    sheet.pe_atual = num(sheet.pe_atual, 0) + dpe
    ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] sobe para NSA " .. (nsa + 5) .. "%: +" .. dpv .. " PV, +" .. dpe .. " PE, +1 Saúde máxima, limite de PE " .. sheet.pe_lim ..
        ". Ganho: " .. ZM.ganhosNSA(nsa + 5) .. ".")
end

-- =====================================================================
-- Habilidades
-- =====================================================================
function ZM.habilidadesDaFonte(fonte)
    local t = {}
    for _, h in ipairs(ZM.habilidades) do if h.fonte == fonte then t[#t + 1] = h.nome end end
    return t
end

function ZM.listarHabilidades(form, sheet)
    if form ~= nil and form.cbHabEscolha ~= nil then form.cbHabEscolha.items = ZM.habilidadesDaFonte(sheet.hab_fonte) end
end

function ZM.acharHabilidade(fonte, nome)
    for _, h in ipairs(ZM.habilidades) do if h.fonte == fonte and h.nome == nome then return h end end
    return nil
end

function ZM.previaHabilidade(sheet)
    local h = ZM.acharHabilidade(sheet.hab_fonte, sheet.hab_escolha)
    if h == nil then sheet.hab_previa = ""; return end
    local cab = h.fonte
    if h.nsa ~= "" then cab = cab .. " · " .. h.nsa end
    if h.custo ~= "" then cab = cab .. " · " .. h.custo end
    sheet.hab_previa = cab .. "\n" .. h.texto
end

local function novaHab(form, h)
    local n = form.rclHab:append()
    if n ~= nil then
        n.nome = h.nome; n.fonte = h.fonte; n.custo = h.custo; n.nsa = h.nsa; n.texto = h.texto
        n.tag = h.fonte .. ((h.nsa ~= "") and (" · " .. h.nsa) or "")
        n.escolhe = h.escolhe
    end
    return n
end

function ZM.adicionarHabilidade(form, sheet)
    local h = ZM.acharHabilidade(sheet.hab_fonte, sheet.hab_escolha)
    if h == nil then return end
    for _, x in ipairs(lista(sheet.habilidades)) do
        if x.nome == h.nome and x.fonte == h.fonte then return end
    end
    novaHab(form, h)
end

function ZM.habilidadesIniciais(form, sheet)
    local ja = {}
    for _, x in ipairs(lista(sheet.habilidades)) do ja[(x.fonte or "") .. "|" .. (x.nome or "")] = true end
    local cl = sheet.classe or ""
    for _, h in ipairs(ZM.habilidades) do
        local inicial = (h.fonte == "Habilidade de classe" and h.classe == cl)
        local o = ZM.origem(sheet.origem)
        if o ~= nil and h.fonte == "Origem: " .. o.nome then inicial = true end
        if inicial and not ja[h.fonte .. "|" .. h.nome] then novaHab(form, h) end
    end
end

function ZM.usarHabilidade(item)
    local sheet = ZM.raiz(item)
    local custo = num(string.match(item.custo or "", "^%s*(%d+)"), 0)
    local msg = "[" .. nomePers(sheet) .. "] usa " .. (item.nome or "habilidade")
    if custo > 0 then
        local pe = num(sheet.pe_atual, 0)
        if pe < custo then
            ZM.enviar(sheet, msg .. ": PE insuficientes (" .. pe .. "/" .. custo .. ").")
            return
        end
        sheet.pe_atual = pe - custo
        msg = msg .. " (−" .. custo .. " PE, sobram " .. (pe - custo) .. ")"
    end
    local esc = ""
    if item.escolha ~= nil and item.escolha ~= "" then esc = " [Escolha: " .. item.escolha .. "]" end
    ZM.enviar(sheet, msg .. esc .. ": " .. (item.texto or ""))
end

-- =====================================================================
-- Inventário, cartuchos e fabricação
-- =====================================================================
function ZM.listarItens(form, sheet)
    if form == nil or form.cbInvEscolha == nil then return end
    local t = {}
    for _, it in ipairs(ZM.catalogo[sheet.inv_cat or ""] or {}) do t[#t + 1] = it.nome end
    form.cbInvEscolha.items = t
end

function ZM.itemCatalogo(cat, nome)
    for _, it in ipairs(ZM.catalogo[cat or ""] or {}) do if it.nome == nome then return it end end
    return nil
end

function ZM.previaItem(sheet)
    local it = ZM.itemCatalogo(sheet.inv_cat, sheet.inv_escolha)
    if it == nil then sheet.inv_previa = ""; return end
    local onde = ""
    if it.tipo == "arma" then onde = " → vai para Armas e ataques (aba Ficha)." end
    if it.tipo == "protecao" then onde = " → também veste a proteção (aba Combate)." end
    sheet.inv_previa = "Cat. " .. it.cat .. " · " .. it.esp .. " espaço(s) · " .. it.desc .. onde
end

local function novoItem(form, sheet, nome, cat, esp, qtd, desc, marcas)
    -- junta com um item igual que já exista
    for _, x in ipairs(lista(sheet.inventario)) do
        if x.nome == nome and num(marcas, 0) == 0 then x.qtd = num(x.qtd, 1) + qtd; return x end
    end
    local n = nil
    if form ~= nil and form.rclInv ~= nil then
        n = form.rclInv:append()
    elseif NDB ~= nil and NDB.createChildNode ~= nil then
        local ok, r = pcall(function()
            local l = sheet.inventario
            if l == nil then l = NDB.createChildNode(sheet, "inventario") end
            return NDB.createChildNode(l, "item")
        end)
        if ok then n = r end
    end
    if n ~= nil then
        n.nome = nome; n.cat = cat; n.espacos = num(esp, 0); n.qtd = qtd; n.nota = desc or ""
        n.marcas = num(marcas, 0)
        if num(marcas, 0) == 2 then n.usos = "2 cenas" elseif num(marcas, 0) == 1 then n.usos = "1 cena" else n.usos = "" end
    end
    return n
end
ZM.novoItem = novoItem

function ZM.adicionarItem(form, sheet)
    local it = ZM.itemCatalogo(sheet.inv_cat, sheet.inv_escolha)
    if it == nil then return end
    local q = math.max(1, num(sheet.inv_qtd, 1))
    if it.tipo == "arma" then
        for i = 1, q, 1 do
            local n = form.rclArmas:append()
            if n ~= nil then n.modelo = it.nome; n.nome = it.nome; n.na_mochila = true; ZM.preencherArma(n) end
        end
        novoItem(form, sheet, it.nome, it.cat, it.esp, q, it.desc, 0)
    else
        novoItem(form, sheet, it.nome, it.cat, it.esp, q, it.desc, it.marcas)
        if it.tipo == "protecao" then
            local map = {["Proteção leve"] = "Leve (+5)", ["Proteção pesada"] = "Pesada (+10, RD 2)"}
            if map[it.nome] ~= nil then sheet.protecao = map[it.nome] end
            if it.nome == "Escudo" then sheet.escudo = "Escudo (+2)" end
            ZM.aplicarProtecao(sheet)
        end
        if it.nome == "Colete de sucata" then sheet.protecao = "Colete de sucata (+3)"; ZM.aplicarProtecao(sheet) end
        if it.nome == "Escudo de placa de rua" then sheet.escudo = "Escudo de placa (+1)"; ZM.aplicarProtecao(sheet) end
    end
    ZM.recalc(sheet)
end

function ZM.lancarCt(sheet)
    local v = num(sheet.ct_mov, 0)
    if v == 0 then return end
    sheet.ct = num(sheet.ct, 0) + v
    ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] " .. ((v > 0) and "ganha " or "gasta ") .. math.abs(v) .. " ct. Saldo: " .. sheet.ct .. " ct.")
    sheet.ct_mov = ""
    ZM.recalc(sheet)
end

function ZM.receita(nome) return achar(ZM.receitas, "nome", nome) end

local NOMEMAT = {pano = "pano", sucata = "sucata", fita = "fita", alcool = "álcool/combustível", quimico = "químico", polvora = "pólvora", eletronico = "eletrônico", peca = "peça"}

function ZM.previaReceita(sheet)
    local r = ZM.receita(sheet.rec_escolha)
    if r == nil then sheet.rec_previa = ""; return end
    local pers = {}
    for _, p in ipairs(r.pericias) do local pp = achar(ZM.pericias, "key", p); pers[#pers + 1] = pp and pp.nome or p end
    local falta = {}
    for k, q in pairs(r.mat) do
        local tem = num(sheet["mat_" .. k], 0)
        if tem < q then falta[#falta + 1] = (q - tem) .. " " .. (NOMEMAT[k] or k) end
    end
    local t = "Materiais: " .. r.texto .. ".  Teste: " .. table.concat(pers, " ou ") .. " DT " .. r.dt .. ".  Tempo: " .. r.tempo .. ".\nResultado: " .. r.res
    if #falta > 0 then t = t .. "\nFALTA: " .. table.concat(falta, ", ") .. "." end
    sheet.rec_previa = t
end

function ZM.fabricar(form, sheet)
    local r = ZM.receita(sheet.rec_escolha)
    if r == nil then return end
    for k, q in pairs(r.mat) do
        if num(sheet["mat_" .. k], 0) < q then
            ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] não tem material para " .. r.nome .. " (falta " .. (NOMEMAT[k] or k) .. ").")
            ZM.previaReceita(sheet)
            return
        end
    end
    -- melhor perícia entre as permitidas
    ZM.recalc(sheet)
    local melhor, mval = r.pericias[1], -999
    for _, p in ipairs(r.pericias) do
        local nd, b, pp = ZM.dadosPericia(sheet, p)
        local v = nd * 5 + b
        if pp ~= nil and string.find(pp.obs, "T", 1, true) ~= nil and tostring(sheet["tr_" .. p] or "0") == "0" then v = v - 100 end
        if v > mval then melhor, mval = p, v end
    end
    local bonus = 0
    if vdd(sheet.rec_oficina) then bonus = bonus + 2 end
    if vdd(sheet.rec_ajuda) then bonus = bonus + 2 end
    if vdd(sheet.rec_semkit) then bonus = bonus - 5 end
    ZM.rolarPericia(sheet, melhor, r.dt, function(total, nat, passou)
        local margem = total - r.dt
        if passou then
            for k, q in pairs(r.mat) do sheet["mat_" .. k] = num(sheet["mat_" .. k], 0) - q end
            local qtd = r.qtd
            local bem = margem >= 10
            if string.sub(r.item, 1, 1) == "@" then
                local k = string.sub(r.item, 2)
                if bem then qtd = qtd + 1 end
                sheet["mat_" .. k] = num(sheet["mat_" .. k], 0) + qtd
            else
                if bem and r.marcas == 0 then qtd = qtd + 1 end
                novoItem(form, sheet, r.item, "0", "1", qtd, r.res .. (bem and " (bem-feito)" or ""), r.marcas)
            end
            if r.estojos then
                for _, x in ipairs(lista(sheet.inventario)) do
                    if x.nome == "Pacote de estojos vazios" and num(x.qtd, 0) > 0 then x.qtd = num(x.qtd, 0) - 1; break end
                end
            end
            ZM.enviar(sheet, "Fabricou: " .. r.nome .. (bem and " — BEM-FEITO (uma dose ou um uso a mais; arma improvisada não quebra no primeiro 1)." or "."))
        else
            local perde = {}
            for k, q in pairs(r.mat) do
                local p = q
                if margem > -5 then p = math.ceil(q / 2) end
                sheet["mat_" .. k] = num(sheet["mat_" .. k], 0) - p
                perde[#perde + 1] = p .. " " .. (NOMEMAT[k] or k)
            end
            if #perde > 0 then ZM.enviar(sheet, "Falhou: perdeu " .. table.concat(perde, ", ") .. ".") end
        end
        ZM.previaReceita(sheet)
        ZM.recalc(sheet)
    end, bonus, "Fabricar " .. r.nome)
end

function ZM.novaArma(form, sheet)
    local n = form.rclArmas:append()
    if n ~= nil then n.mira = "1d10 (sem escolher)"; n.info = "Escolha o modelo abaixo do nome." end
end

function ZM.apagar(node)
    if node == nil then return end
    local root = ZM.raiz(node)
    if Dialogs ~= nil and Dialogs.confirmOkCancel ~= nil then
        Dialogs.confirmOkCancel("Apagar este item?", function(ok)
            if ok then NDB.deleteNode(node); if root ~= node then ZM.recalc(root) end end
        end)
    else
        NDB.deleteNode(node)
    end
end


-- =====================================================================
-- Trilhas, veículos e animais (listas)
-- =====================================================================
function ZM.trilhasDaClasse(classe)
    local t, visto = {}, {}
    for _, h in ipairs(ZM.habilidades) do
        if h.classe == classe and string.sub(h.fonte, 1, 8) == "Trilha: " then
            local nome = string.sub(h.fonte, 9)
            if not visto[nome] then visto[nome] = true; t[#t + 1] = nome end
        end
    end
    return t
end

function ZM.listarTrilhas(form, sheet)
    if form ~= nil and form.cbTrilha ~= nil then form.cbTrilha.items = ZM.trilhasDaClasse(sheet.classe or "") end
end

function ZM.trocouClasse(form, sheet)
    local ok = false
    for _, t in ipairs(ZM.trilhasDaClasse(sheet.classe or "")) do if t == sheet.trilha then ok = true end end
    if not ok then sheet.trilha = "" end
    ZM.listarTrilhas(form, sheet)
    ZM.recalc(sheet)
end

function ZM.aplicarVeiculo(item)
    local v = achar(ZM.veiculos, "nome", item.modelo)
    if v == nil then return end
    item.pv = v.pv; item.rd = v.rd; item.defesa = v.defesa; item.vel = v.vel
    item.ocup = v.ocup; item.carga = v.carga
    item.notas = "Cat. " .. v.cat .. ". " .. v.notas
    item.pv_atual = v.pv
    if item.nome == nil or item.nome == "" then item.nome = v.nome end
end

function ZM.previaMod(item)
    local m = achar(ZM.mods, "nome", item.mod_escolha)
    if m == nil then item.mod_previa = ""; return end
    item.mod_previa = "Cat. " .. m.cat .. ". " .. m.efeito
end

function ZM.adicionarMod(item)
    local m = achar(ZM.mods, "nome", item.mod_escolha)
    if m == nil then return end
    local atual = item.mods or ""
    if atual ~= "" then atual = atual .. "; " end
    item.mods = atual .. m.nome .. " (" .. m.efeito .. ")"
end

function ZM.aplicarAnimal(item)
    local a = achar(ZM.animais, "nome", item.tipo)
    if a == nil then return end
    item.stats = a.pv .. " / " .. a.defesa
    item.texto = "Ataque: " .. a.ataque .. "   ·   Função: " .. a.funcao
    item.pv_atual = a.pv
end


-- =====================================================================
-- Atualização 1.2 da ficha
-- =====================================================================
if Dialogs == nil then pcall(require, "dialogs.lua") end

-- ---------------------------------------------------------------------
-- Seletor (substitui o comboBox: a roda do mouse não troca nada)
-- ---------------------------------------------------------------------
function ZM.escolher(form, node, campo, titulo, opcoes, depois)
    if node == nil or type(opcoes) ~= "table" or #opcoes == 0 then return end
    local atual = tostring(node[campo] or "")
    local idx = nil
    for i, v in ipairs(opcoes) do if v == atual then idx = i end end
    local function aplicar(v)
        node[campo] = v
        if depois ~= nil then
            local ok, err = pcall(depois)
            if not ok and showMessage ~= nil then showMessage("Zona Morta: " .. tostring(err)) end
        end
    end
    if Dialogs ~= nil and Dialogs.choose ~= nil then
        Dialogs.choose(titulo or "", opcoes, function(ok, i, v)
            if ok and v ~= nil then aplicar(v) end
        end, idx)
    elseif ZM.escolhaTeste ~= nil then
        aplicar(ZM.escolhaTeste)
    end
end

function ZM.nomesCatalogo(cat)
    local t = {}
    for _, it in ipairs(ZM.catalogo[cat or ""] or {}) do t[#t + 1] = it.nome end
    return t
end

local function temItem(sheet, nome)
    if nome == nil or nome == "" then return false end
    for _, it in ipairs(lista(sheet.inventario)) do
        if it.nome == nome and num(it.qtd, 1) > 0 then return true end
    end
    return false
end
ZM.temItem = temItem

-- cria um filho numa lista (recordList) sem precisar do formulário
local function novoFilho(form, rcl, sheet, campo)
    local n = nil
    if form ~= nil and form[rcl] ~= nil then
        n = form[rcl]:append()
    elseif NDB ~= nil and NDB.createChildNode ~= nil then
        local ok, r = pcall(function()
            local l = sheet[campo]
            if l == nil then l = NDB.createChildNode(sheet, campo) end
            return NDB.createChildNode(l, "item")
        end)
        if ok then n = r end
    end
    return n
end
ZM.novoFilho = novoFilho

-- ---------------------------------------------------------------------
-- Proteção: acompanha o item do inventário
-- ---------------------------------------------------------------------
ZM.protecoes["Leve (+5)"].cobre = {["Peito"] = true, ["Abdômen"] = true}
ZM.protecoes["Pesada (+10, RD 2)"].cobre = {["Cabeça"] = true, ["Peito"] = true, ["Abdômen"] = true, ["Perna"] = true}
ZM.protecoes["Colete de sucata (+3)"].cobre = {["Peito"] = true, ["Abdômen"] = true}
ZM.protItem = {["Proteção leve"] = "Leve (+5)", ["Proteção pesada"] = "Pesada (+10, RD 2)", ["Colete de sucata"] = "Colete de sucata (+3)"}
ZM.escItem = {["Escudo"] = "Escudo (+2)", ["Escudo de placa de rua"] = "Escudo de placa (+1)"}

local function calcProtecao(sheet)
    local p = ZM.protecoes[sheet.protecao or "Nenhuma"] or ZM.protecoes["Nenhuma"]
    local e = ZM.escudos[sheet.escudo or "Nenhum"] or 0
    local gasta = num(sheet.rd_gasta, 0)
    local rd = p.rd - gasta
    if rd < 0 then rd = 0 end
    sheet.def_protecao = p.def + e
    sheet.rd_b = rd; sheet.rd_c = rd; sheet.rd_i = rd; sheet.rd_p = rd
    local n = p.nota
    if p.rd > 0 and gasta > 0 then n = n .. " RD gasta: −" .. gasta .. " (remende com kit de costura ou Manutenção)." end
    if e > 0 then n = n .. " Escudo: +" .. e .. " na Defesa (empunhado em uma mão)." end
    sheet.prot_notas = n
end
ZM.calcProtecao = calcProtecao

function ZM.aplicarProtecao(sheet)
    if sheet == nil then return end
    -- escolheu à mão: deixa de seguir o item
    if ZM.protItem[sheet.prot_item or ""] ~= sheet.protecao then sheet.prot_item = "" end
    if ZM.escItem[sheet.esc_item or ""] ~= sheet.escudo then sheet.esc_item = "" end
    calcProtecao(sheet)
    ZM.recalc(sheet)
end

function ZM.remendar(sheet)
    sheet.rd_gasta = 0
    calcProtecao(sheet)
    ZM.recalc(sheet)
    ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] remenda a proteção: RD de volta ao normal.")
end

-- tira a proteção quando o item some do inventário
local function sincronizarProtecao(sheet)
    local mudou = false
    if (sheet.prot_item or "") ~= "" and not temItem(sheet, sheet.prot_item) then
        sheet.prot_item = ""; sheet.protecao = "Nenhuma"; sheet.rd_gasta = 0; mudou = true
    end
    if (sheet.esc_item or "") ~= "" and not temItem(sheet, sheet.esc_item) then
        sheet.esc_item = ""; sheet.escudo = "Nenhum"; mudou = true
    end
    if mudou then calcProtecao(sheet) end
end

-- ---------------------------------------------------------------------
-- Recalcular: extras da 1.2
-- ---------------------------------------------------------------------
local recalcBase = ZM.recalc
local recalcando = false
function ZM.recalc(sheet)
    if sheet == nil then return end
    if recalcando then return end
    recalcando = true
    local ok, err = pcall(function()
        sincronizarProtecao(sheet)
        recalcBase(sheet)
        -- PV máximos perdidos por fome
        local fome = num(sheet.pv_fome, 0)
        if fome > 0 then
            sheet.pv_max = num(sheet.pv_max, 0) - fome
            if num(sheet.pv_atual, 0) > sheet.pv_max then sheet.pv_atual = sheet.pv_max end
        end
        -- itens à mão
        local amao, lim = 0, 2
        for _, it in ipairs(lista(sheet.inventario)) do
            if vdd(it.amao) then amao = amao + 1 end
            if it.nome == "Cinto tático" then lim = 3 end
        end
        sheet.amao_texto = "À mão: " .. amao .. " / " .. lim
        if amao > lim then sheet.amao_texto = sheet.amao_texto .. "  (acima do limite!)" end
        -- sujo e vício
        if not vdd(sheet.sujo) and num(sheet.dias_sem_banho, 0) >= 3 then sheet.sujo = true end
        local corpo = {}
        if vdd(sheet.sujo) then corpo[#corpo + 1] = "Sujo: DT das doenças comuns +2, ferida infectada DT 18, −2 em Diplomacia com quem vive em abrigo limpo." end
        if (sheet.vicio or "Nenhum") ~= "Nenhum" and (sheet.vicio or "") ~= "" then
            local d = num(sheet.dias_sem_dose, 0)
            local t = "Dependente (" .. sheet.vicio .. ")"
            if d == 1 then t = t .. ": 1º dia sem a dose, frustrado."
            elseif d >= 2 and d <= 4 then t = t .. ": " .. d .. "º dia sem a dose, 1d4 de Estresse por dia e fraco."
            elseif d >= 5 then t = t .. ": " .. d .. "º dia sem a dose, Vontade DT " .. math.max(5, 15 - 2 * (d - 5)) .. " para largar."
            else t = t .. ": com a dose do dia." end
            corpo[#corpo + 1] = t
        end
        local fs = {}
        if num(sheet.dias_sem_comer, 0) > 0 then fs[#fs + 1] = num(sheet.dias_sem_comer, 0) .. " dia(s) sem comer" end
        if num(sheet.dias_sem_agua, 0) > 0 then fs[#fs + 1] = num(sheet.dias_sem_agua, 0) .. " dia(s) sem água" end
        if num(sheet.noites_sem_dormir, 0) > 0 then fs[#fs + 1] = num(sheet.noites_sem_dormir, 0) .. " noite(s) sem dormir" end
        if #fs > 0 then corpo[#corpo + 1] = table.concat(fs, ", ") .. "." end
        if fome > 0 then corpo[#corpo + 1] = "Fome: −" .. fome .. " PV máximos (comer devolve 1d4 por dia)." end
        if #corpo == 0 then sheet.corpo_resumo = "Corpo em dia." else sheet.corpo_resumo = table.concat(corpo, "\n") end
        -- Fim do dia: a linha de penalidades
        if vdd(sheet.sujo) or ((sheet.vicio or "Nenhum") ~= "Nenhum" and num(sheet.dias_sem_dose, 0) > 0) then
            local pr = sheet.pen_resumo or ""
            if pr == "Nenhuma penalidade." then pr = "" end
            if pr ~= "" then pr = pr .. "\n" end
            sheet.pen_resumo = pr .. table.concat(corpo, "\n")
        end
        -- população do abrigo
        ZM.recalcPopulacao(sheet)
    end)
    recalcando = false
    if not ok then error(err) end
end

-- ---------------------------------------------------------------------
-- Origem: marca as perícias da nova e tira as da anterior
-- ---------------------------------------------------------------------
function ZM.aplicarOrigem(sheet, form)
    if sheet == nil then return end
    for key in string.gmatch(sheet.origem_treinos or "", "[^,]+") do
        if tostring(sheet["tr_" .. key] or "0") == "5" then sheet["tr_" .. key] = "0" end
    end
    sheet.origem_treinos = ""
    local o = ZM.origem(sheet.origem)
    if o ~= nil then
        local feitos = {}
        for _, p in ipairs(ZM.pericias) do
            if string.find(o.pericias, p.nome, 1, true) then
                local tr = tostring(sheet["tr_" .. p.key] or "0")
                if tr == "0" or tr == "" then
                    sheet["tr_" .. p.key] = "5"
                    feitos[#feitos + 1] = p.key
                end
            end
        end
        sheet.origem_treinos = table.concat(feitos, ",")
        -- troca o poder da origem na lista de habilidades
        for _, h in ipairs(lista(sheet.habilidades)) do
            if string.sub(h.fonte or "", 1, 8) == "Origem: " and h.fonte ~= "Origem: " .. o.nome and NDB ~= nil then
                pcall(NDB.deleteNode, h)
            end
        end
        local h = ZM.acharHabilidade("Origem: " .. o.nome, o.poder_nome)
        if h ~= nil then
            local ja = false
            for _, x in ipairs(lista(sheet.habilidades)) do if x.fonte == h.fonte and x.nome == h.nome then ja = true end end
            if not ja then ZM.novaHabNo(form, sheet, h) end
        end
    end
    ZM.recalc(sheet)
end

-- ---------------------------------------------------------------------
-- Habilidades pelo NSA
-- ---------------------------------------------------------------------
function ZM.novaHabNo(form, sheet, h)
    local n = novoFilho(form, "rclHab", sheet, "habilidades")
    if n ~= nil then
        n.nome = h.nome; n.fonte = h.fonte; n.custo = h.custo; n.nsa = h.nsa; n.texto = h.texto
        n.tag = h.fonte .. ((h.nsa ~= "") and (" · " .. h.nsa) or "")
        n.escolhe = h.escolhe
    end
    return n
end

local function nsaDe(txt)
    return tonumber(string.match(txt or "", "(%d+)%%")) or 0
end

function ZM.habilidadesPorNSA(form, sheet)
    ZM.recalc(sheet)
    local _, nsa = ZM.nivel(sheet)
    local cl = sheet.classe or ""
    local ja = {}
    for _, x in ipairs(lista(sheet.habilidades)) do ja[(x.fonte or "") .. "|" .. (x.nome or "")] = true end
    local novas = {}
    local o = ZM.origem(sheet.origem)
    for _, h in ipairs(ZM.habilidades) do
        local entra = false
        if h.fonte == "Habilidade de classe" and h.classe == cl then
            entra = true
            if h.nome == "Engenhosidade" and nsa < 40 then entra = false end
            if (h.nome == "Habilidade de Trilha" or h.nome == "Habilidade de Trilha e Poderes") and nsa < 10 then entra = false end
            if h.nome == "Poder de Combatente" and nsa < 15 then entra = false end
        end
        if o ~= nil and h.fonte == "Origem: " .. o.nome then entra = true end
        if (sheet.trilha or "") ~= "" and h.fonte == "Trilha: " .. sheet.trilha and h.classe == cl and nsaDe(h.nsa) <= nsa then entra = true end
        if entra and not ja[h.fonte .. "|" .. h.nome] then
            ZM.novaHabNo(form, sheet, h)
            ja[h.fonte .. "|" .. h.nome] = true
            novas[#novas + 1] = h.nome
        end
    end
    -- escolhas que faltam
    local esc = {}
    local function conta(prefixo)
        local n = 0
        for _, x in ipairs(lista(sheet.habilidades)) do if string.sub(x.fonte or "", 1, #prefixo) == prefixo then n = n + 1 end end
        return n
    end
    if cl ~= "" and cl ~= "Mundano" then
        local marcos = 0
        for _, m in ipairs({15, 30, 45, 60, 75, 90}) do if nsa >= m then marcos = marcos + 1 end end
        local tem = conta("Poder de " .. cl) + conta("Poder Geral")
        if marcos > tem then esc[#esc + 1] = (marcos - tem) .. " poder(es) de " .. cl .. " ou geral" end
        if (sheet.trilha or "") == "" and nsa >= 10 then esc[#esc + 1] = "a trilha (aba Ficha)" end
        if cl == "Pesquisador" then
            local prot = 3
            if nsa >= 25 then prot = prot + 1 end
            if nsa >= 55 then prot = prot + 1 end
            if nsa >= 85 then prot = prot + 1 end
            local tem2 = conta("Protocolo: ")
            if prot > tem2 then esc[#esc + 1] = (prot - tem2) .. " protocolo(s)" end
        end
    end
    local msg = "[" .. nomePers(sheet) .. "] habilidades pelo NSA " .. nsa .. "%: "
    if #novas > 0 then msg = msg .. table.concat(novas, ", ") .. "." else msg = msg .. "nada novo." end
    if #esc > 0 then msg = msg .. " Ainda falta escolher: " .. table.concat(esc, "; ") .. "." end
    sheet.hab_previa = msg
end

-- só as fontes que a classe pode escolher
function ZM.fontesDaClasse(sheet)
    local cl = sheet.classe or ""
    local t = {}
    for _, f in ipairs(ZM.habFontes) do
        local ok = false
        if f == "Poder Geral" or f == "Habilidade de classe" then ok = true end
        if f == "Poder de " .. cl then ok = true end
        if string.sub(f, 1, 8) == "Trilha: " then
            for _, tr in ipairs(ZM.trilhasDaClasse(cl)) do if f == "Trilha: " .. tr then ok = true end end
        end
        if cl == "Pesquisador" and string.sub(f, 1, 11) == "Protocolo: " then ok = true end
        if string.sub(f, 1, 8) == "Origem: " and sheet.origem ~= nil and f == "Origem: " .. sheet.origem then ok = true end
        if cl == "" then ok = true end
        if ok then t[#t + 1] = f end
    end
    return t
end

local habDaFonteBase = ZM.habilidadesDaFonte
function ZM.habilidadesDaFonte(fonte, sheet)
    local t = {}
    for _, h in ipairs(ZM.habilidades) do
        if h.fonte == fonte then
            if sheet == nil or h.classe == "" or h.classe == (sheet.classe or h.classe) or (sheet.classe or "") == "" then t[#t + 1] = h.nome end
        end
    end
    return t
end

-- ---------------------------------------------------------------------
-- Armas: empunhadura, ágil, alcance em metros, arma suja
-- ---------------------------------------------------------------------
ZM.metros = {["Curto"] = "9 m", ["Médio"] = "18 m", ["Longo"] = "36 m", ["Extremo"] = "90 m"}
ZM.empNomes = {L = "leve", ["1M"] = "uma mão", ["2M"] = "duas mãos", ["1M (2M)"] = "uma ou duas mãos"}

function ZM.infoArma(item)
    local per = (item.pericia == "luta") and "Luta" or "Pontaria"
    local t = per .. " · tipo " .. (item.tipo or "?")
    local emp = item.emp or ""
    if emp ~= "" then
        local base = string.gsub(emp, "%s*·%s*Ág", "")
        t = t .. " · " .. (ZM.empNomes[base] or base)
        if string.find(emp, "Ág", 1, true) then t = t .. ", ágil (AGI no ataque e no dano)" end
    end
    local m = ZM.metros[item.alcance or ""]
    if m ~= nil then t = t .. " · " .. item.alcance .. " " .. m end
    t = t .. " · Alerta +" .. num(item.alerta, 0)
    if vdd(item.espalha) then t = t .. " · espalha" end
    if num(item.pen, 0) > 0 then t = t .. " · −1d20 (improvisada)" end
    if vdd(item.suja) then t = t .. " · SUJA (emperra no 1)" end
    return t
end

local preencherBase = ZM.preencherArma
function ZM.preencherArma(item)
    local a = ZM.arma(item.modelo)
    if a ~= nil then
        item.emp = a.emp or ""
        item.pen = num(a.pen, 0)
        if a.emp == "2M" then item.duas_maos = true end
    end
    preencherBase(item)
    item.info = ZM.infoArma(item)
end

function ZM.agil(item) return string.find(item.emp or "", "Ág", 1, true) ~= nil end

function ZM.atacar(item)
    local sheet = ZM.raiz(item)
    ZM.recalc(sheet)
    local per = item.pericia or "luta"
    local corpo = (per == "luta")
    local nd, bonus, p, notas = ZM.dadosPericia(sheet, per, true, corpo)
    bonus = bonus + num(item.bonus_ataque, 0)
    local extra = ""
    if corpo and ZM.agil(item) and atr(sheet, "agi") > atr(sheet, "for") then
        nd = nd - atr(sheet, "for") + atr(sheet, "agi")
        extra = extra .. " [ágil: AGI]"
    end
    if num(item.pen, 0) > 0 then nd = nd - num(item.pen, 0); extra = extra .. " [improvisada: −1d20]" end
    local mira = ZM.mira[item.mira or ""] or ZM.mira["1d10 (sem escolher)"]
    local reg = mira.reg
    if vdd(item.espalha) then
        reg = nil
        if mira.reg ~= nil then extra = extra .. " [espalha: região aleatória]" end
    else
        if mira.pen > 0 then nd = nd - mira.pen; extra = extra .. " [mirando: −1d20]" end
        if mira.mirar then extra = extra .. " [Mirar: ação de movimento]" end
    end
    if #notas > 0 then extra = extra .. " (−d20: " .. table.concat(notas, ", ") .. ")" end
    local margem = parseCrit(item.critico)
    local titulo = "Ataque: " .. (item.nome or item.modelo or "arma") .. extra
    local dt = nil
    if num(sheet.def_alvo, 0) > 0 then dt = num(sheet.def_alvo, 0) end
    local al = num(item.alerta, 0)
    local fogo = (per == "pontaria") and (string.find(item.tipo or "", "B", 1, true) ~= nil)
    ZM.teste(sheet, nd, bonus, titulo, dt, function(total, nat, passou)
        if vdd(item.suja) and fogo and nat == 1 then
            ZM.enviar(sheet, "A arma EMPERROU: o tiro não sai. Desemperrar: ação de movimento e Tecnologia DT 10. A Manutenção do acampamento limpa a arma.")
            return
        end
        if num(item.pen, 0) > 0 and nat == 1 then ZM.enviar(sheet, "1 natural: a arma improvisada QUEBROU.") end
        if al > 0 then ZM.alerta(sheet, al, nil, true) end
        local crit = nat >= margem
        item.ultimo_critico = crit
        local msg = ""
        if crit then msg = "CRÍTICO (margem " .. margem .. ")! " end
        if reg == nil then
            rolar(sheet, "1d10", "Região do acerto", function(r)
                local v = dadosDe(r)[1] or 2
                item.ultima_regiao = ZM.regioes[v]
                ZM.enviar(sheet, msg .. "Região: " .. ZM.regioes[v] .. " (1d10 = " .. v .. "). Alerta +" .. al .. ".")
            end)
        else
            item.ultima_regiao = reg
            ZM.enviar(sheet, msg .. "Região escolhida: " .. reg .. ". Alerta +" .. al .. ".")
        end
    end)
end

function ZM.danoArma(item)
    local sheet = ZM.raiz(item)
    local base = escolherDano(item.dano, vdd(item.duas_maos))
    local crit = vdd(item.ultimo_critico)
    local _, mult = parseCrit(item.critico)
    local reg = item.ultima_regiao or ""
    local k, notas = 1, ""
    if crit then k = k * mult; notas = notas .. " crítico x" .. mult end
    if reg == "Cabeça" then k = k * 2; notas = notas .. " cabeça (dados x2)" end
    local expr = multDados(base, k)
    local bonus = num(item.bonus_dano, 0)
    if item.pericia == "luta" then
        if ZM.agil(item) and atr(sheet, "agi") > atr(sheet, "for") then
            bonus = bonus + atr(sheet, "agi"); notas = notas .. " +Agilidade"
        else
            bonus = bonus + atr(sheet, "for"); notas = notas .. " +Força"
        end
    end
    if bonus > 0 then expr = expr .. "+" .. bonus elseif bonus < 0 then expr = expr .. bonus end
    rolar(sheet, expr, "Dano: " .. (item.nome or item.modelo or "arma") .. notas, function(r)
        local total = r.resultado or 0
        if reg == "Extremidades" then ZM.enviar(sheet, "Mãos e pés: metade do dano = " .. math.floor(total / 2) .. ".") end
        if string.find(item.modelo or "", "Desarmado", 1, true) then ZM.enviar(sheet, "Desarmado: dano não letal.") end
        item.ultimo_critico = false
    end)
end

function ZM.supressao(item)
    local sheet = ZM.raiz(item)
    local per = item.pericia or "pontaria"
    if per ~= "pontaria" then ZM.enviar(sheet, "Fogo de supressão só com arma de fogo."); return end
    local dt = 15
    local nome = string.lower(item.modelo or item.nome or "")
    if string.find(nome, "fuzil", 1, true) or string.find(nome, "submetralhadora", 1, true) or string.find(nome, "metralhadora", 1, true) or
       string.find(nome, "espingarda", 1, true) or string.find(nome, "escopeta", 1, true) then dt = 20 end
    ZM.alerta(sheet, num(item.alerta, 0), nil, true)
    ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] faz FOGO DE SUPRESSÃO com " .. (item.nome or "a arma") ..
        " (ação padrão): raio de 3 m em alcance. Até o próximo turno, quem estiver ali ou passar por ali faz Vontade DT " .. dt ..
        ". Falhou: não age contra você nem sai da cobertura; passou: age com −1d20. Gasta munição como uma cena de tiro.")
end

-- ---------------------------------------------------------------------
-- Ferimento grave: proteção gasta
-- ---------------------------------------------------------------------

function ZM.gastarProtecao(sheet, regiao)
    local p = ZM.protecoes[sheet.protecao or "Nenhuma"]
    if p == nil or p.rd <= 0 or p.cobre == nil or not p.cobre[regiao] then return end
    sheet.rd_gasta = num(sheet.rd_gasta, 0) + 1
    calcProtecao(sheet)
    ZM.enviar(sheet, "Proteção gasta: −1 de RD (agora " .. sheet.rd_b .. ") até ser remendada.")
end

-- ---------------------------------------------------------------------
-- Efeitos por turno: fogo, sangramento, veneno, sufocando, morrendo
-- ---------------------------------------------------------------------
local function perderPV(sheet, v, motivo)
    v = math.max(0, math.floor(v))
    local pvmax = num(sheet.pv_max, 1)
    local pv = num(sheet.pv_atual, pvmax) - v
    if pv < 0 then pv = 0 end
    sheet.pv_atual = pv
    local msg = motivo .. ": −" .. v .. " PV (" .. pv .. "/" .. pvmax .. ")."
    if pv <= 0 and not vdd(sheet.c_morrendo) then sheet.c_morrendo = true; msg = msg .. " Caiu a 0 PV: MORRENDO." end
    ZM.enviar(sheet, msg)
    ZM.recalc(sheet)
end
ZM.perderPV = perderPV

function ZM.inicioTurno(sheet)
    ZM.recalc(sheet)
    local nada = true
    if vdd(sheet.c_em_chamas) then
        nada = false
        local t = num(sheet.turnos_chamas, 0) + 1
        sheet.turnos_chamas = t
        rolar(sheet, "1d6", "Em chamas (fogo)", function(r)
            local v = (r.resultado or 0) - num(sheet.rd_fogo, 0)
            perderPV(sheet, v, "Em chamas (turno " .. t .. ")")
            if t >= 3 and not vdd(sheet.f_queimadura_leve) then
                sheet.f_queimadura_leve = true
                ZM.enviar(sheet, "Três turnos seguidos em chamas: QUEIMADURA LEVE no tronco.")
            end
        end)
    end
    if vdd(sheet.f_sangramento_severo) or (vdd(sheet.c_sangrando) and sheet.sangue_tipo == "Severo") then
        nada = false
        rolar(sheet, "1d6", "Sangramento severo", function(r) perderPV(sheet, r.resultado or 0, "Sangramento severo") end)
    elseif vdd(sheet.f_sangramento_leve) or vdd(sheet.c_sangrando) then
        nada = false
        local t = num(sheet.sangue_rodadas, 0) + 1
        sheet.sangue_rodadas = t
        perderPV(sheet, 1, "Sangramento leve (rodada " .. t .. ")")
        if t >= 10 then ZM.enviar(sheet, "10 rodadas: se não fez esforço, o sangramento leve PARA sozinho (desmarque).") end
    end
    if vdd(sheet.c_envenenado) and num(sheet.veneno_rodadas, 0) > 0 and (sheet.veneno_dano or "") ~= "" then
        nada = false
        local resta = num(sheet.veneno_rodadas, 0) - 1
        sheet.veneno_rodadas = resta
        rolar(sheet, sheet.veneno_dano, "Veneno (químico)", function(r)
            perderPV(sheet, r.resultado or 0, "Veneno")
            if resta <= 0 then
                ZM.enviar(sheet, "O dano do veneno acabou." .. ((sheet.veneno_depois or "") ~= "" and (" " .. sheet.veneno_depois) or ""))
                sheet.c_envenenado = false; sheet.veneno_dano = ""
                ZM.recalc(sheet)
            end
        end)
    end
    if vdd(sheet.f_sufocando) then
        nada = false
        ZM.rolarPericia(sheet, "fortitude", 15, function(total, nat, passou)
            if not passou then
                rolar(sheet, "1d4", "Sufocando", function(r)
                    sheet.c_fatigado = true
                    perderPV(sheet, r.resultado or 0, "Sufocando (fatigado)")
                end)
            end
        end, 0, "Fortitude (sufocando)")
    end
    if vdd(sheet.c_morrendo) then
        nada = false
        local t = num(sheet.morrendo_turnos, 0) + 1
        sheet.morrendo_turnos = t
        if t >= 3 then ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] passou 3 turnos MORRENDO na cena: MORRE.")
        else ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] está morrendo: turno " .. t .. " de 3. Estabilizar: Medicina DT " .. (20 + 5 * num(sheet.estabilizacoes, 0)) .. " (ação padrão).") end
    end
    if vdd(sheet.c_asfixiado) then
        nada = false
        ZM.enviar(sheet, "Asfixiado: prende a respiração por " .. math.max(1, atr(sheet, "vig")) .. " rodada(s); depois Fortitude por rodada (DT 5, +5 por teste). Falhou: inconsciente e −1d6 PV por rodada.")
    end
    if nada then ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] início do turno: nenhum efeito por turno.") end
end

function ZM.estabilizar(sheet)
    local dt = 20 + 5 * num(sheet.estabilizacoes, 0)
    if vdd(sheet.f_choque) then dt = dt + 5 end
    ZM.rolarPericia(sheet, "medicina", dt, function(total, nat, passou)
        sheet.estabilizacoes = num(sheet.estabilizacoes, 0) + 1
        if passou then
            sheet.c_morrendo = false; sheet.morrendo_turnos = 0
            sheet.c_inconsciente = true
            ZM.enviar(sheet, "Estabilizado: inconsciente, mas fora de perigo imediato.")
        end
        ZM.recalc(sheet)
    end, 0, "Medicina: estabilizar (DT " .. dt .. ")")
end

function ZM.fimDaCena(sheet)
    sheet.estabilizacoes = 0; sheet.morrendo_turnos = 0; sheet.turnos_chamas = 0
    sheet.fumaca_testes = 0; sheet.fumaca_falhas = 0
    for _, k in ipairs({"c_abalado", "c_apavorado", "c_esmorecido", "c_frustrado", "c_surpreendido"}) do sheet[k] = false end
    ZM.recalc(sheet)
    ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] fim da cena: abalado, apavorado, frustrado, esmorecido e surpreendido acabam.")
end

-- ---------------------------------------------------------------------
-- Venenos
-- ---------------------------------------------------------------------
function ZM.previaVeneno(sheet)
    local v = achar(ZM.venenos, "nome", sheet.veneno_escolha)
    if v == nil then sheet.veneno_previa = ""; return end
    local dt = tonumber(v.dt)
    if dt == nil then dt = 15 + 3 end
    sheet.veneno_dt = dt
    sheet.veneno_previa = v.contato .. " · DT " .. v.dt .. " · " .. v.efeito
end

function ZM.resistirVeneno(sheet)
    local v = achar(ZM.venenos, "nome", sheet.veneno_escolha)
    if v == nil then return end
    local dt = num(sheet.veneno_dt, tonumber(v.dt) or 15)
    ZM.rolarPericia(sheet, "fortitude", dt, function(total, nat, passou)
        if passou then
            local msg = "Resistiu ao veneno (" .. v.nome .. ")."
            if string.find(v.efeito, "passou:", 1, true) then msg = msg .. " " .. string.match(v.efeito, "%((passou:[^)]*)%)") end
            ZM.enviar(sheet, msg)
            return
        end
        sheet.c_envenenado = true
        sheet.veneno_nome = v.nome
        local dano, rod = string.match(v.efeito, "(%d+d%d+) químico por rodada, por (%d+) rodadas")
        local dano2, rod2 = string.match(v.efeito, "(%d+d%d+) químico por rodada, por (%d+d%d+) rodadas")
        local depois = string.match(v.efeito, "depois ([^.]+)") or ""
        sheet.veneno_depois = (depois ~= "") and ("Depois: " .. depois .. ".") or ""
        if dano ~= nil then
            sheet.veneno_dano = dano; sheet.veneno_rodadas = tonumber(rod)
        elseif dano2 ~= nil then
            sheet.veneno_dano = dano2
            rolar(sheet, rod2, "Rodadas de veneno", function(r) sheet.veneno_rodadas = r.resultado or 1 end)
        else
            sheet.veneno_dano = ""; sheet.veneno_rodadas = 0
        end
        if string.find(v.efeito, "sangramento leve", 1, true) then sheet.f_sangramento_leve = true end
        if string.find(v.efeito, "nojado", 1, true) then sheet.c_enjoado = true end
        ZM.recalc(sheet)
        ZM.enviar(sheet, "ENVENENADO (" .. v.nome .. "): " .. v.efeito .. " O dano por rodada entra no botão Início do turno.")
    end, 0, "Fortitude contra veneno (" .. v.nome .. ")")
end

function ZM.tratarVeneno(sheet)
    local dt = num(sheet.veneno_dt, 15)
    ZM.rolarPericia(sheet, "medicina", dt, function(total, nat, passou)
        if passou then
            sheet.c_envenenado = false; sheet.veneno_dano = ""; sheet.veneno_rodadas = 0
            ZM.recalc(sheet)
            ZM.enviar(sheet, "Veneno tratado: o dano por rodada e a condição acabam.")
        end
    end, 0, "Medicina: tratar veneno (com kit, ação completa)")
end

-- ---------------------------------------------------------------------
-- Fogo, fumaça e queda
-- ---------------------------------------------------------------------
function ZM.expostoFogo(sheet)
    local f = achar(ZM.fogo, "nome", sheet.fogo_escolha) or ZM.fogo[1]
    local dano = string.match(f.dano, "(%d+d%d+)") or "1d6"
    local dt = tonumber(string.match(f.ref, "DT (%d+)")) or 15
    rolar(sheet, dano, "Fogo: " .. f.nome, function(r)
        local v = (r.resultado or 0) - num(sheet.rd_fogo, 0)
        perderPV(sheet, v, "Fogo (" .. f.nome .. ")")
        ZM.rolarPericia(sheet, "reflexos", dt, function(total, nat, passou)
            if not passou then
                sheet.c_em_chamas = true; sheet.turnos_chamas = 0
                ZM.recalc(sheet)
                ZM.enviar(sheet, "EM CHAMAS: 1d6 de fogo no início de cada turno (botão Início do turno). Rolar no chão (ação padrão) apaga.")
            end
        end, 0, "Reflexos contra o fogo")
        if string.find(f.dano, "fumaça", 1, true) then ZM.enviar(sheet, "Fumaça densa no local: use o botão Fumaça a cada turno.") end
    end)
end

function ZM.apagarFogo(sheet)
    sheet.c_em_chamas = false; sheet.turnos_chamas = 0
    ZM.recalc(sheet)
    ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] apaga o fogo (rolar no chão, água, cobertor ou imersão).")
end

function ZM.fumaca(sheet)
    if vdd(sheet.mascara_filtro) then ZM.enviar(sheet, "Máscara com filtro: imune à fumaça."); return end
    local n = num(sheet.fumaca_testes, 0)
    local dt = 10 + n
    ZM.rolarPericia(sheet, "fortitude", dt, function(total, nat, passou)
        sheet.fumaca_testes = n + 1
        if passou then
            sheet.fumaca_falhas = 0
        else
            local f = num(sheet.fumaca_falhas, 0) + 1
            sheet.fumaca_falhas = f
            ZM.enviar(sheet, "Fumaça: perde o turno tossindo e engasgando.")
            if f >= 2 then
                rolar(sheet, "1d6", "Fumaça (duas falhas seguidas)", function(r) perderPV(sheet, r.resultado or 0, "Fumaça") end)
            end
        end
    end, 0, "Fortitude na fumaça densa")
end

function ZM.sairFumaca(sheet)
    sheet.fumaca_testes = 0; sheet.fumaca_falhas = 0
    ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] sai da fumaça.")
end

function ZM.queda(sheet)
    local m = num(sheet.queda_m, 0)
    local n = math.floor(m / 1.5)
    if n > 40 then n = 40 end
    if vdd(sheet.queda_agua) then n = n - 4 end
    if n <= 0 then ZM.enviar(sheet, "Queda de " .. m .. " m: sem dano."); return end
    local function cair(red)
        local k = n - red
        if k <= 0 then ZM.enviar(sheet, "Amorteceu a queda toda: sem dano."); sheet.c_caido = true; ZM.recalc(sheet); return end
        rolar(sheet, k .. "d6", "Queda de " .. m .. " m (impacto)", function(r)
            local v = r.resultado or 0
            sheet.c_caido = true
            sheet.fer_regiao = "Perna"
            sheet.dano_recebido = v
            ZM.danoRecebido(sheet)
            if v >= num(sheet.pv_max, 1) / 3 then ZM.enviar(sheet, "Ferimento grave de queda: nas PERNAS (de cabeça, se foi empurrado de costas ou falhou por 10 na Acrobacia).") end
        end)
    end
    if vdd(sheet.c_inconsciente) or vdd(sheet.c_desmaiado) then cair(0); return end
    ZM.rolarPericia(sheet, "acrobacia", 15, function(total, nat, passou)
        local red = 0
        if passou then red = 1 + math.floor((total - 15) / 5) end
        if red > 0 then ZM.enviar(sheet, "Amorteceu: −" .. red .. "d6.") end
        cair(red)
    end, 0, "Acrobacia: amortecer a queda")
end

-- ---------------------------------------------------------------------
-- Fim do dia: fome, sede, sono, vício e higiene
-- ---------------------------------------------------------------------
function ZM.fimDoDia(sheet)
    ZM.recalc(sheet)
    local nome = nomePers(sheet)
    local msgs = {}
    local privacoes = 0
    -- comida
    if vdd(sheet.hoje_comeu) then
        if num(sheet.pv_fome, 0) > 0 then
            rolar(sheet, "1d4", "Comendo: PV máximos de volta", function(r)
                sheet.pv_fome = math.max(0, num(sheet.pv_fome, 0) - (r.resultado or 0)); ZM.recalc(sheet)
            end)
        end
        if num(sheet.dias_sem_comer, 0) >= 2 then sheet.c_fatigado = false end
        sheet.dias_sem_comer = 0
    else
        local d = num(sheet.dias_sem_comer, 0) + 1
        sheet.dias_sem_comer = d
        privacoes = privacoes + 1
        if d == 1 then msgs[#msgs + 1] = "1 dia sem comer: irritação; o acampamento perde Alimentar-se."
        elseif d == 2 then sheet.c_fatigado = true; msgs[#msgs + 1] = "2 dias sem comer: fatigado até a próxima refeição."
        else
            sheet.c_exausto = true
            msgs[#msgs + 1] = d .. " dias sem comer: exausto."
            ZM.rolarPericia(sheet, "fortitude", 15, function(total, nat, passou)
                if not passou then rolar(sheet, "1d4", "Fome: PV máximos perdidos", function(r)
                    sheet.pv_fome = num(sheet.pv_fome, 0) + (r.resultado or 0); ZM.recalc(sheet)
                    ZM.enviar(sheet, "Fome: −" .. (r.resultado or 0) .. " PV máximos.")
                end) end
            end, 0, "Fortitude contra a fome")
        end
    end
    -- água
    if vdd(sheet.hoje_bebeu) then
        sheet.dias_sem_agua = 0
    else
        local d = num(sheet.dias_sem_agua, 0) + 1
        sheet.dias_sem_agua = d
        privacoes = privacoes + 1
        if d == 1 then sheet.c_fatigado = true; msgs[#msgs + 1] = "1 dia sem água: fatigado."
        elseif d == 2 then sheet.c_exausto = true; msgs[#msgs + 1] = "2 dias sem água: exausto."
        elseif d == 3 then
            sheet.c_exausto = true; msgs[#msgs + 1] = "3 dias sem água: exausto e não recupera PV."
            ZM.rolarPericia(sheet, "fortitude", 15, function(total, nat, passou)
                if not passou then rolar(sheet, "1d6", "Desidratação", function(r) perderPV(sheet, r.resultado or 0, "Desidratação") end) end
            end, 0, "Fortitude contra a sede")
        else
            sheet.c_morrendo = true; msgs[#msgs + 1] = d .. " dias sem água: MORRENDO (Fortitude DT 20 por dia)."
            ZM.rolarPericia(sheet, "fortitude", 20, nil, 0, "Fortitude contra a sede (morrendo)")
        end
    end
    -- sono
    if vdd(sheet.hoje_dormiu) then
        if num(sheet.noites_sem_dormir, 0) > 0 then msgs[#msgs + 1] = "Dormiu a noite inteira: o cansaço do sono acaba." end
        sheet.noites_sem_dormir = 0
    else
        local n = num(sheet.noites_sem_dormir, 0) + 1
        sheet.noites_sem_dormir = n
        privacoes = privacoes + 1
        ZM.rolarPericia(sheet, "fortitude", 15 + 2 * (n - 1), function(total, nat, passou)
            if passou then return end
            if vdd(sheet.c_exausto) then
                sheet.c_inconsciente = true
                ZM.enviar(sheet, nome .. " cai INCONSCIENTE de sono por 1d4 horas.")
            elseif vdd(sheet.c_fatigado) then
                sheet.c_exausto = true; ZM.enviar(sheet, nome .. " fica EXAUSTO de sono.")
            else
                sheet.c_fatigado = true; ZM.enviar(sheet, nome .. " fica FATIGADO de sono.")
            end
            ZM.recalc(sheet)
        end, 0, "Fortitude: noite sem dormir")
    end
    -- privação (Estresse): um teste por fator em falta
    for i = 1, privacoes, 1 do ZM.testeEstresse(sheet, "Privação") end
    -- vício
    local vicio = sheet.vicio or "Nenhum"
    if vicio ~= "Nenhum" and vicio ~= "" then
        if vdd(sheet.hoje_dose) then
            sheet.dias_sem_dose = 0
            ZM.recuperarFixo(sheet, "estresse", 1, "Dose do dia (" .. vicio .. ")")
        else
            local d = num(sheet.dias_sem_dose, 0) + 1
            sheet.dias_sem_dose = d
            if d == 1 then
                sheet.c_frustrado = true; msgs[#msgs + 1] = "Sem " .. string.lower(vicio) .. " (1º dia): frustrado."
            elseif d <= 4 then
                sheet.c_fraco = true
                if vicio == "Álcool" or vicio == "Morfina" then sheet.c_enjoado = true end
                msgs[#msgs + 1] = "Abstinência (" .. d .. "º dia): fraco" .. ((vicio == "Álcool" or vicio == "Morfina") and " e enjoado" or "") .. "."
                ZM.testeEstresse(sheet, "Privação")
            else
                local dt = math.max(5, 15 - 2 * (d - 5))
                ZM.rolarPericia(sheet, "vontade", dt, function(total, nat, passou)
                    if passou then
                        sheet.vicio = "Nenhum"; sheet.dias_sem_dose = 0; sheet.c_fraco = false; sheet.c_enjoado = false
                        ZM.recalc(sheet)
                        ZM.enviar(sheet, nome .. " LARGOU o vício.")
                    end
                end, 0, "Vontade: largar o vício")
            end
        end
    end
    -- higiene
    if vdd(sheet.hoje_banho) then
        sheet.dias_sem_banho = 0; sheet.sujo = false
    else
        sheet.dias_sem_banho = num(sheet.dias_sem_banho, 0) + 1
        if num(sheet.dias_sem_banho, 0) == 3 then msgs[#msgs + 1] = "Três dias sem se lavar: SUJO." end
    end
    sheet.hoje_comeu = false; sheet.hoje_bebeu = false; sheet.hoje_dormiu = false; sheet.hoje_dose = false; sheet.hoje_banho = false
    ZM.recalc(sheet)
    if #msgs == 0 then msgs[1] = "Dia tranquilo para o corpo." end
    ZM.enviar(sheet, "[" .. nome .. "] fim do dia: " .. table.concat(msgs, " "))
end

-- ---------------------------------------------------------------------
-- População do abrigo
-- ---------------------------------------------------------------------
ZM.moralEtapas = {"Firme", "Tenso", "Rachado", "Em fuga"}
local function melhoriaPronta(sheet, nome)
    local n = 0
    for _, m in ipairs(lista(sheet.melhorias)) do
        if vdd(m.pronta) and string.find(m.nome or "", nome, 1, true) == 1 then n = n + 1 end
    end
    return n
end
ZM.melhoriaPronta = melhoriaPronta

function ZM.recalcPopulacao(sheet)
    local dorm = melhoriaPronta(sheet, "Dormitório")
    local cap = (dorm > 0) and (4 * dorm) or 2
    local mor = num(sheet.pop_moradores, 0)
    local trab = 0
    for _, k in ipairs({"pop_horta", "pop_vigia", "pop_oficina", "pop_coleta", "pop_cozinha", "pop_cuidar"}) do trab = trab + num(sheet[k], 0) end
    local horta = melhoriaPronta(sheet, "Horta") > 0
    local moral = sheet.pop_moral or "Firme"
    if moral == "" then moral = "Firme" end
    local prod = num(sheet.pop_horta, 0) * (horta and 14 or 8)
    if horta then prod = prod + 2 end
    if moral == "Tenso" or moral == "Rachado" or moral == "Em fuga" then prod = math.floor(prod / 2) end
    local cons = mor * 7
    local t = "Capacidade: " .. cap .. " moradores (" .. ((dorm > 0) and (dorm .. " Dormitório(s)") or "sem Dormitório") .. "). Trabalhando: " .. trab .. " de " .. mor .. "."
    if mor > cap then t = t .. " ACIMA DA CAPACIDADE." end
    if trab > mor then t = t .. " Mais trabalhos que moradores!" end
    t = t .. "\nPor semana: produz " .. prod .. " rações" .. (horta and " (com a Horta)" or "") .. ", consome " .. cons .. " (saldo " .. ((prod - cons >= 0) and "+" or "") .. (prod - cons) .. ")."
    local efeitos = {Firme = "Firme: tudo rende normal.", Tenso = "Tenso: metade dos trabalhos rende.",
                     Rachado = "Rachado: metade rende e um conflito por semana (Diplomacia DT 15 resolve).", ["Em fuga"] = "Em fuga: metade rende e 1d4 moradores saem por semana."}
    t = t .. "\n" .. (efeitos[moral] or "")
    if num(sheet.pop_vigia, 0) > 0 then t = t .. " Vigias: +" .. num(sheet.pop_vigia, 0) .. " na Guarnição." end
    sheet.pop_resumo = t
end

function ZM.semanaAbrigo(sheet)
    ZM.recalc(sheet)
    local moral = sheet.pop_moral or "Firme"
    if moral == "" then moral = "Firme" end
    local idx = 1
    for i, m in ipairs(ZM.moralEtapas) do if m == moral then idx = i end end
    local horta = melhoriaPronta(sheet, "Horta") > 0
    local mor = num(sheet.pop_moradores, 0)
    local prod = num(sheet.pop_horta, 0) * (horta and 14 or 8)
    if horta then prod = prod + 2 end
    if idx >= 2 then prod = math.floor(prod / 2) end
    local cons = mor * 7
    local estoque = num(sheet.pop_racoes, 0) + prod - cons
    local msgs = {"Produziu " .. prod .. " rações, consumiu " .. cons .. "."}
    local piora, melhora = 0, false
    if estoque < 0 then
        msgs[#msgs + 1] = "FALTOU COMIDA (" .. (-estoque) .. " rações): os moradores param de trabalhar depois de 2 dias e vão embora em uma semana."
        estoque = 0; piora = piora + 1
    elseif estoque >= mor * 7 and not vdd(sheet.pop_morte) then
        melhora = true
    end
    if vdd(sheet.pop_morte) then piora = piora + 1; msgs[#msgs + 1] = "Morreu um morador." end
    if vdd(sheet.pop_invadido) then piora = piora + 1; msgs[#msgs + 1] = "Um ataque passou da Guarnição." end
    local novo = idx + piora
    if piora == 0 and melhora then novo = idx - 1 end
    if novo < 1 then novo = 1 end
    if novo > 4 then novo = 4 end
    sheet.pop_moral = ZM.moralEtapas[novo]
    sheet.pop_racoes = estoque
    if novo ~= idx then msgs[#msgs + 1] = "Moral: " .. moral .. " → " .. ZM.moralEtapas[novo] .. "." end
    if num(sheet.pop_coleta, 0) > 0 then
        rolar(sheet, num(sheet.pop_coleta, 0) .. "d4", "Coleta no anel 1 (achados comuns)", function(r)
            ZM.enviar(sheet, "Coleta: " .. (r.resultado or 0) .. " achados comuns (até o anel esgotar).")
        end)
    end
    if num(sheet.pop_oficina, 0) > 0 then msgs[#msgs + 1] = "Oficina: " .. num(sheet.pop_oficina, 0) .. " peça(s) de construção ou conserto(s)." end
    if ZM.moralEtapas[novo] == "Rachado" then msgs[#msgs + 1] = "Rachado: um conflito nesta semana (furto, briga, alguém quer ir embora; Diplomacia DT 15)." end
    if ZM.moralEtapas[novo] == "Em fuga" then
        rolar(sheet, "1d4", "Moradores que fogem", function(r)
            sheet.pop_moradores = math.max(0, num(sheet.pop_moradores, 0) - (r.resultado or 0))
            ZM.recalc(sheet)
            ZM.enviar(sheet, (r.resultado or 0) .. " morador(es) foram embora.")
        end)
    end
    sheet.pop_morte = false; sheet.pop_invadido = false
    ZM.recalc(sheet)
    ZM.enviar(sheet, "[Abrigo] fim da semana: " .. table.concat(msgs, " ") .. " Estoque: " .. estoque .. " rações.")
end


-- ---------------------------------------------------------------------
-- Inventário: itens que vestem proteção
-- ---------------------------------------------------------------------
function ZM.adicionarItem(form, sheet)
    local it = ZM.itemCatalogo(sheet.inv_cat, sheet.inv_escolha)
    if it == nil then return end
    local q = math.max(1, num(sheet.inv_qtd, 1))
    if it.tipo == "arma" then
        for i = 1, q, 1 do
            local n = form.rclArmas:append()
            if n ~= nil then n.modelo = it.nome; n.nome = it.nome; n.na_mochila = true; ZM.preencherArma(n) end
        end
        ZM.novoItem(form, sheet, it.nome, it.cat, it.esp, q, it.desc, 0)
    else
        ZM.novoItem(form, sheet, it.nome, it.cat, it.esp, q, it.desc, it.marcas)
        if ZM.protItem[it.nome] ~= nil then
            sheet.protecao = ZM.protItem[it.nome]; sheet.prot_item = it.nome; sheet.rd_gasta = 0
            calcProtecao(sheet)
            ZM.enviar(sheet, "[" .. nomePers(sheet) .. "] veste: " .. it.nome .. ". Apagar o item do inventário tira a proteção.")
        end
        if ZM.escItem[it.nome] ~= nil then
            sheet.escudo = ZM.escItem[it.nome]; sheet.esc_item = it.nome
            calcProtecao(sheet)
        end
    end
    ZM.recalc(sheet)
end

-- as listas agora são montadas na hora do clique (ZM.escolher)
function ZM.listarHabilidades(form, sheet) end
function ZM.listarItens(form, sheet) end
function ZM.listarTrilhas(form, sheet) end

-- escolher retrato sem deixar a imagem receber a roda do mouse
function ZM.escolherImagem(sheet, campo)
    if sheet == nil then return end
    if Dialogs ~= nil and Dialogs.selectImageURL ~= nil then
        Dialogs.selectImageURL(sheet[campo] or "", function(url) sheet[campo] = url end)
    end
end


return ZM
