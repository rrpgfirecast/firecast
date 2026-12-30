# Ficha Herois do Eclipse

Ficha personalizada para o RRPG Firecast, feita para o sistema Herois do Eclipse. O layout é modular e responsivo, com inventário próprio, perícias personalizadas e paleta de cores configurável.

## Recursos

- Aba **Informações** com dados pessoais, barras da mesa e reputação/fama.
- Aba **Status** com atributos e perícias roláveis.
- Aba **Inventário** para itens, armas e equipamentos.
- **Perícias personalizadas**, criadas dentro da própria ficha.
- **Barras da mesa** (Vida, Mana, Vigor e Sanidade) exibidas e editáveis pela ficha.
- Rolagens enviadas para o **chat ativo da mesa**, incluindo chats privados (PVT).
- **Paleta de cores personalizável**, aplicada também ao inventário e às janelas.
- Aba **Multi-Abas**.

## Capturas

![Aba Informações](prints/informacoes.png)

![Aba Status](prints/status.png)

![Inventário](prints/inventario.png)

## Requisitos

- RRPG Firecast.
- SDK 3.7b para desenvolvimento do plugin.

## Como usar

1. Abra a ficha do personagem pela mesa.
2. Preencha os dados na aba **Ficha**.
3. No **Inventário**, use **+ Adicionar item** para criar um item.
4. Clique em **Abrir** em um item para editar nome, grau, imagem, propriedades e habilidades.
5. Use o botão **CORES** para escolher a paleta da ficha.
6. Na seção de perícias, use **+ Adicionar perícia** para criar perícias fora da lista fixa.

## Estrutura do projeto

- `herois.eclipse.lfm` — formulário principal e abas.
- `FichaUnificada.lfm` — aba Ficha.
- `Inventario.lfm` / `InventarioItem.lfm` — aba e cards do inventário.
- `PericiaCustom.lfm` — linha de perícia personalizada.
- `HeroisFicha.lua` — fachada usada pelo LFM.
- `HeroisFichaCores.lua` — paleta de cores da ficha principal.
- `HeroisFichaRolagens.lua` — rolagens de atributos e perícias.
- `HeroisFichaBarras.lua` — barras da mesa.
- `HeroisFichaPericias.lua` — popup de perícias personalizadas.
- `HeroisFichaUtil.lua` — utilidades compartilhadas.
- `HeroisInventario.lua` / `HeroisTema.lua` — apoio ao inventário e ao tema.
- `sdk/` — SDK usado pelo plugin.

## Desenvolvimento

Compilar o plugin:

```sh
rdk -c
```

Compilar com verificação completa:

```sh
rdk -l
```

O artefato gerado fica em `output/Ficha HeroisdoEclipse.rpk`.

## Versionamento

Versão atual do módulo: **2.0**.

Principais versões:

- **2.0** — Ficha unificada modular, aba de inventário, perícias personalizadas, barras editáveis e paleta de cores aplicada às janelas.

## Créditos

Créditos ao VinnyAmbesek pela ficha multi-aba e por ter upado Mutantes e Malfeitores para ter como base.

Lobodosgames pela ajuda a entender a lógica e a programação da ficha.

Overlordnathaniel e Supercao pela ajuda no front-end da ficha.
