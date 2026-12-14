# Fase 2 — Diamante, Ferramentas, Animações e Otimização

> **Status:** Parcialmente iniciada em código (`DiamondGenerator.luau`, `ToolModels.luau` e `ConverterModels.luau` já atualizados no disco e no Studio). Ainda pendente de conclusão em `MachineModels.luau`, `Client.client.luau`, reempacotamento (`package_game.py`), reconstrução do modelo no Studio e validação em Playtest.

---

## Objetivo da Fase 2
Deixar o elemento central do jogo (**o diamante e sua crosta**) visualmente fiel aos estágios de limpeza, detalhar as ferramentas em 1ª pessoa com giro real da ponteira, corrigir todas as animações paradas ou tortas das máquinas e otimizar o loop de renderização (`RenderStepped`).

---

## 1. Geração e Estágios Visuais do Diamante (`src/DiamondGenerator.luau` + `src/Client.client.luau`)

### O que estava errado
- O diamante tinha apenas 32 `DirtFacet`s planos sobre 32 `CrystalFacet`s.
- O cliente calculava a remoção de sujeira usando `math.log10(1 + progress) / math.log10(1 + Goal)`. Com `log10`, apenas **100 de brilho** já removia ~17% das facetas e **1M** (0,0004% da meta de 250B) removia mais da metade da crosta.

### Como funciona na Fase 2
1. **Novo modelo procedural (`DiamondGenerator.luau` — já aplicado):**
   - Mantém os 32 `CrystalFacet`s (`Glass`, `Reflectance = 0.16`) e 32 `DirtFacet`s (`Slate`), mas adiciona:
     - **64 pedaços rochosos 3D (`DirtChunk`):** blocos irregulares (`Material.Slate`, cores terrosas variadas com `Random.new(42)`), marcados com atributos `Facet` (`1..32`) e `Dirt = true`, dando aparência de rocha bruta nos estágios iniciais e compatíveis com a limpeza automática no museu.
     - **Núcleo luminoso (`DiamondCore`):** esfera interna `Neon` ciano com `AuraLight` (`PointLight`) e `AuraSparkle` (`ParticleEmitter`) que começam desligados (`Brightness = 0`, `Rate = 0`) e acendem nos estágios finais.
2. **Progresso visual atrelado aos 7 estágios (`Client.client.luau` — pendente):**
   - Substituir o cálculo de `log10` por interpolação linear dentro de cada faixa de `C.StageThresholds` (`0`, `10K`, `1M`, `1B`, `5B`, `125B`, `250B`):
     - Estágio 1 (`0 → 10K`): `0% → 16%` da crosta removida.
     - Estágio 2 (`10K → 1M`): `16% → 34%`.
     - Estágio 3 (`1M → 1B`): `34% → 56%`.
     - Estágio 4 (`1B → 5B`): `56% → 78%`.
     - Estágio 5 (`5B → 125B`): `78% → 94%` (começa a acender `AuraLight` e `AuraSparkle`).
     - Estágio 6 (`125B → 250B`): `94% → 99%`.
     - Estágio 7 (`250B`): `100%` limpo, sem `Dirt`, brilho máximo e partículas cintilantes ativas.

---

## 2. Modelos e Giro das Ferramentas (`src/ToolModels.luau` — já aplicado)

1. **Ponteiras giratórias (`SpinPad` + `SpinCenter`):**
   - **Tier 3 (Almofada mecânica)** e **Tier 4 (Polidora rotativa):** `BuffingFace`, `RubberBacking`, `Bristle`, `WoolPad`, `BlackRotor` e `WoolFiber` marcados com `SpinPad = true` e centro de giro `SpinCenter` definido no modelo para girar o disco sem girar o cabo.
2. **Tier 5 (Ferramenta de precisão avançada):**
   - Adicionado anel luminoso superior no pescoço da esfera e tela `Readout` redesenhada no estilo da referência: fundo azul-petróleo, cabeçalho `"PRECISÃO"`, valor `"99.9%"` e 4 barras crescentes na base.
   - `PolishingOrb` e anel marcados com `SpinPad = true`.
3. **Tier 6 (Polidor de pulso):**
   - Substituído o bloco simples por empunhadura inclinada (`PulseGrip`), bateria (`PulseBattery`), corpo com anéis, 6 células neon, bocal (`EmitterShroud`), lente e orbe frontal (`PulseOrb`) giratórios e visor `"PULSO ⚡"`.

---

## 3. Animações de Ventiladores, Trilho, Pêndulos e Eixos (`src/ConverterModels.luau`, `src/MachineModels.luau`)

1. **Ventiladores (`ConverterModels.luau` já aplicado; `MachineModels.luau` pendente):**
   - As pás (`FanBlade`) da `SpeedUpgrade2` (`Soprador turbo`) e da `Machine4` (`Ventilador de resfriamento`) recebem `Fan = true`, `HubOrigin` (CFrame exato do centro da hélice) e `HubOffset` (`HubOrigin:ToObjectSpace(blade.CFrame)`).
   - No cliente, girar via `hubOrigin * CFrame.Angles(0, 0, -now * 8) * hubOffset` faz todas as 8 pás orbitarem juntas ao redor do eixo central, em qualquer rotação da máquina.
2. **Pêndulos de relógio (`ConverterModels.luau` já aplicado; `MachineModels.luau` pendente):**
   - `SpeedUpgrade4` (`Motor crono`) e `Machine28` (`Erosor cronológico`) marcam `Pendulum` / `PendulumBob` com `Pendulum = true`, `HubOrigin` e `HubOffset`, para oscilar suavemente com `math.sin(now * 2.4) * 0.22`.
3. **Trilho aéreo (`Machine3` — `Escova automática`) e eixos de rotação (`MachineModels.luau` pendente):**
   - `Carriage`, `Piston` e `Spinner` recebem `RailSlide = true` para deslizar ida e volta ao longo do `OverheadRail` sobre o diamante.
   - `FloatingCube` (`Machine27` — `Alterador de realidade`) recebe `SpinAxis = "XY"` para girar em 3D, enquanto os cilindros (`rotator`, `buffer`, `rail`, `drum`, `engine`, `sander`, `robot`) usam o eixo local correto (`X`).

---

## 4. Otimização de `RenderStepped` e Movimento em 1ª Pessoa (`src/Client.client.luau` — pendente)

1. **Eliminar buscas repetidas na árvore:**
   - **No `viewModel`:** Em `rebuildTool()`, guardar em tabela cacheada todas as `BasePart`s do modelo e, separadamente, as partes `SpinPad` com seu `BaseLocalCF` relativo ao `SpinCenter`. No `RenderStepped`, não chamar mais `viewModel:GetDescendants()` a cada frame.
   - **Nos `Plots`:** Substituir o scan com `GetDescendants()` a cada `0.6s` por um cache por plot atualizado apenas quando muda o `Plot`, o número de `Diamond` descendentes ou o estado `Owned` das máquinas.
2. **Animação fluida da ferramenta na mão:**
   - Usar suavização exponencial (`scrubWeight`) entre repouso e limpeza ativa (`held`), inclinação de contato ao esfregar e rotação contínua nas partes `SpinPad` quando o botão está pressionado.
3. **Execução das animações das máquinas:**
   - Aplicar em um único loop leve as rotações de `Spin`, `Fan`, `Pendulum` e o deslizamento `RailSlide`.

---

## 5. Sincronização e Validação da Fase 2 (pendente)

1. Concluir edições em `MachineModels.luau` e `Client.client.luau` (disco + Studio).
2. Rodar `python package_game.py` para atualizar `InstallDiamondGame.luau`.
3. Reconstruir `Plot1` no Studio para gerar o novo diamante com crosta 3D e os novos atributos das máquinas.
4. Executar **Playtest** no Studio para verificar:
   - Ausência de erros no `Output`;
   - Ventiladores, pêndulos, cubo flutuante e escova do trilho animando corretamente;
   - Ferramenta em 1ª pessoa girando o disco ao segurar o clique e sem queda de FPS;
   - Remoção gradual da crosta do diamante proporcional aos estágios.
