# Fase 1 — Correções Críticas, Estrutura 3D e Layout da Oficina

> **Status:** Concluída, sincronizada no Studio (`placeId: 77331888343664`, versão salva `13`), reempacotada em `InstallDiamondGame.luau` e validada com Playtest + capturas de tela.

---

## Objetivo da Fase 1
Corrigir todos os bugs bloqueantes de execução e teste no Studio, limpar resíduos de desenvolvimento e reorganizar a arquitetura 3D da **Oficina do Diamante** para eliminar bloqueios de passagem, colisões entre máquinas/móveis, áreas sem iluminação e textos ilegíveis.

---

## 1. Correções de Servidor e Fluxo de Teste (`src/DiamondService.luau`)

1. **Liberar Playtest direto na Oficina no Studio:**
   - **Problema anterior:** `S.Join` exigia `TeleportData` vindo do Lobby quando `Travel.IsWorkshop` era `true`. Ao clicar em **Play** direto no place da Oficina no Studio, o jogador era redirecionado/expulso (`Kick`).
   - **Solução aplicada:** Adicionada verificação `local studioWorkshop = Travel.IsWorkshop and Run:IsStudio()`. Quando `true` e sem `ticket`, `S.Join` carrega o perfil e inicia automaticamente `S.EnterWorkshop({Host=p, Members={p}, Chapter=1})`. Em `S.ReturnToLobby`, no Studio (`Run:IsStudio()`) chama `S.ToLobby(player)` localmente em vez de falhar em `TeleportAsync`.
2. **Teleporte do Museu corrigido:**
   - **Problema anterior:** No Studio, o caso `kind == "museum"` teleportava para `CFrame.new(-220, 3, 3187)` (vazio fora do mapa).
   - **Solução aplicada:** Corrigido para `CFrame.new(-220, 3, 187)`, alinhado com o `Museum` construído em `(-220, 0, 210)`.
3. **Progresso justo das máquinas em equipe (`S.Tick` e `S.AddProgress`):**
   - **Problema anterior:** No loop `for p in r.Members`, cada máquina somava `item.Power * mods.Auto` inteiro em `r.Progress` para *cada jogador* da equipe, multiplicando o progresso global pelo número de jogadores.
   - **Solução aplicada:** `S.AddProgress` agora recebe `progressScale` (`1 / memberCount`), mantendo o ganho individual de brilho (`d.Shine`) por jogador sem inflar o progresso global da pedra.
4. **Proteção de `Lobby` e prompt dinâmico da Conversora:**
   - `S.Tick` verifica `workspace.DiamondWorld:FindFirstChild("Lobby")` antes de atualizar os placares.
   - `S.SyncWorld` atualiza `ConverterAssembly.Interaction.ProximityPrompt.ActionText` para `"Construir grátis"` antes da construção e `"Inserir / coletar"` após construir.

---

## 2. Limpeza de Cena e Sincronia (`src/InstallWorld.luau`, `src/Client.client.luau`, Studio)

- **`Baseplate.Texture`:** Em `InstallWorld.luau`, além de deixar o `Baseplate` invisível e sem colisão, todos os filhos `Texture` e `Decal` são destruídos para eliminar o chão quadriculado cinza infinito em volta da casa.
- **Remoção de resíduos no Studio:** Removido `Workspace.Part` (script de teste `"Hello world!"`) e os módulos órfãos `PurchaseCatalog` e `WorkshopMotion` de `ReplicatedStorage.DiamondGame`.
- **Sincronia de cliente:** Sincronizada a checagem de `UIS.MouseBehavior = Enum.MouseBehavior.Default` no `RenderStepped` de `Client.client.luau` e ajustada a mira da câmera da cutscene final para o novo posicionamento do caminhão do museu.

---

## 3. Layout 3D, Conversora, Máquinas e Porão (`src/WorldFactory.luau`, `src/ConverterModels.luau`, `src/MachineModels.luau`)

1. **Desobstrução do Laboratório e nova posição da `Brilho-Mática`:**
   - A porta do Laboratório (`Gate4`, largura `18`) foi deslocada para `X = -22, Z = -35` (com `BackWall` dividido em `X = -35.5` e `X = +13.5`).
   - Toda a fileira da conversora (`Converter.BuildRow`) foi movida para `X = 16, Z = -31.5` (e `Plot.Converter` para `V(16, 4, -29)`), encostada na parede direita dos fundos sem bloquear a entrada do Laboratório.
   - Adicionados **tubos coloridos** atrás da conversora: tubulação azul (`SpeedPipeHeader` + `FeedPipe`) conectando os 4 upgrades de velocidade à esquerda, e tubulação laranja (`RatePipeHeader` + `FeedPipe`) conectando os 4 upgrades de rendimento à direita.
2. **Porão iluminado e escada fechada:**
   - Adicionadas 6 luminárias de teto (`BasementLight` Neon + `PointLight` com `Range = 46`, `Brightness = 1.25`) no teto do Porão e 2 luzes (`StairLight`) ao longo da escada.
   - Adicionados parede externa (`StairOuterWall`) e guarda-corpo (`StairRail`) fechando a lateral da descida do Laboratório para o Porão.
3. **Fachada, porta da frente, jardim e caminhão:**
   - Fechados os vãos laterais abertos em volta da `FrontDoor` com `FrontDoorJamb` (`X = ±9, Z = 35`), dando suporte real ao `MuseumPoster` (`V(-9, 7, 34.4)`).
   - Alinhadas as alturas de `FrontWallUpper` / `FrontLintel` (`Y = 15.5`, altura `2`) com os `GableWall` (`Y = 23`, altura `13.7`) para eliminar o degrau acima da porta.
   - Expandido `FrontGarden` para `420 x 260` studs e reposicionado `MuseumTruck` para `V(-21, 2, 52)` com ajuste de `PixelsPerStud = 26` na lateral.
4. **Máquinas reposicionadas, rotacionadas e com cabos no chão:**
   - `Painel de calibração` (Lab) montado na parede esquerda (`V(-38.4, 0, -68)`, `90°`), saindo de dentro do balcão central; `LabCabinet`s recuados para `Z = -92.5`; `Supercomputador` em `V(16, 0, -84)`.
   - `Parede de ferramentas` (Garagem) encostada na parede dos fundos (`V(62, 0, -33.2)`).
   - `Unidade de filtragem de ar` (`V(-82.5, 0, 14)`, `90°`), `Estação de afiação` (`V(-41.5, 0, 14)`, `-90°`) e `Coletor de poeira do ciclone` (`V(-61, 0, 26)`, `180°`) alinhados na Oficina.
   - `Ar condicionado` (Casa) encostado na parede frontal (`V(27, 0, 33.4)`, `180°`).
   - Postes da `Escova automática` (`Machine3`) estendidos até `Y = 13` para encostar no trilho `OverheadRail`.
   - Cabos escuros no piso (`FloorCable`) ligando a bancada central às máquinas principais e à conversora.
   - Placas `Plaque` (conversora) e `Nameplate` (máquinas) aumentadas e com `UIStroke` mais fino para leitura nítida.
