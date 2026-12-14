# Fase 3 — Interface (HUD/Modais), Abertura, Cutscene Final e QA

> **Status:** Planejada (ainda não iniciada). Deve ser executada após a conclusão e validação da Fase 2.

---

## Objetivo da Fase 3
Elevar a qualidade da interface (HUD da Oficina, placa da bancada e janelas modais) ao nível dos prints de referência (`v1`, `v2`, `v3`), melhorar o feedback visual de compras e números flutuantes, aprimorar a sequência de abertura e a cutscene final no Museu, e fechar com uma bateria completa de QA no Studio.

---

## 1. HUD da Oficina e Popups de Hit (`src/Client.client.luau`, `src/WorldFactory.luau`)

1. **Placa frontal da bancada (`ProgressBoard` em `WorldFactory.luau` e `DiamondService.luau`):**
   - Adicionar ícone circular azul de brilho à esquerda (como em `v1_0180.jpg` e `overview_3_1.jpg`).
   - Exibir de forma limpa: nome do estágio atual, porcentagem com precisão legível, contagem `atual / 250B` e indicador do multiplicador atual (`x...`).
2. **HUD lateral na Oficina (`Client.client.luau`):**
   - Melhorar os botões de **Impulsos** à esquerda para exibir claramente nome, duração restante quando ativo e custo em gemas (`💎 20`), alinhados abaixo do botão `🛒 Loja`.
   - Dar acabamento visual ao bloco de ferramenta equipada + nível, dinheiro (`💵 $...`) e brilho (`✨ ...`) com melhor contraste e leitura.
3. **Números flutuantes (`pop()` em `Client.client.luau`):**
   - Estilizar os popups por categoria:
     - Limpeza normal: `+valor ✨` em fonte maior e legível.
     - Crítico (`✨ BRILHO SORTUDO x2`): destaque dourado/ciano.
     - `🎰 JACKPOT x10`: tamanho ampliado e cor chamativa.
   - Evitar acúmulo excessivo de partículas/instâncias simultâneas em `Workspace` quando várias máquinas disparam juntas (limite/agrupamento leve de popups).

---

## 2. Modais (`Loja`, `Ferramentas`, `Compra`) (`src/Client.client.luau`)

1. **Diálogo de compra no mapa (`buyDialog`):**
   - Enviar ou consultar o saldo atual do jogador para desabilitar visualmente o botão `"Comprar"` (cor cinza/vermelha e aviso `"Dinheiro insuficiente"`) quando `state.Cash < data.Cost`, em vez de deixá-lo verde clicável.
2. **Modal `Minhas ferramentas` (`Ferramentas`):**
   - Exibir o **nível atual** (`Nv. 1..5`) e a **potência atual** de cada ferramenta desbloqueada.
   - Incluir `d.ToolLevel` e `d.OwnedTools` na `menuSignature` para que a janela atualize automaticamente se uma melhoria for comprada.
3. **Modal `Loja`:**
   - Organizar os cards de impulsos (e acesso às caixas de visuais) com layout mais próximo da referência (`v1_0390.jpg`): ícones maiores, gradientes por categoria, tempo restante em destaque e feedback imediato de saldo.

---

## 3. Abertura e Cutscene Final do Museu (`src/DiamondOpening.luau`, `src/DiamondService.luau`, `src/Client.client.luau`)

1. **Abertura (`DiamondOpening.luau` / `DiamondService.luau`):**
   - Evitar travamento visual na tela `"💎 Preparando a abertura…"` se o avatar demorar a carregar: manter botão `Pular ⏩` acessível desde o início da preparação.
   - Avaliar pular automaticamente a introdução longa quando o jogador estiver **retomando** uma partida já em andamento (`resumed == true`), tocando apenas em partidas novas (ou mantendo opção rápida de pular).
2. **Cutscene Final e Exposição no Museu (`Client.client.luau`, `DiamondService.luau`):**
   - Melhorar a sequência ao atingir **250B ✨** (`S.Deliver` + `cutscene`):
     - Câmera mostrando o diamante impecável brilhando na bancada;
     - Cena com o caminhão/equipe do Museu na frente da casa (`MuseumTruck`);
     - Transição para o **Museu dos Diamantes** com o diamante exposto no pedestal e foco na placa personalizada `"Polido por <nomes da equipe>"` (como em `overview_3_2.jpg`).
   - Enriquecer o modal final `"💎 DIAMANTE IMPECÁVEL!"` com resumo completo da partida (tempo total, total de limpezas manuais, máquinas compradas, recompensa em gemas e botão `"🏠 Voltar ao lobby"`).

---

## 4. Otimização do Place e QA Final (`src/InstallWorld.luau`, `qa_runtime.luau`)

1. **Revisão do peso do mundo na Oficina:**
   - Verificar se há partes desnecessárias no place da Oficina e garantir que `Lobby` (usado nos placares e para testes locais em Studio) não atrapalhe a performance nem a câmera da Oficina.
2. **Bateria de QA automatizada + Playtest:**
   - Rodar verificações equivalentes a `qa_runtime.luau` (preservando o perfil original do Studio), validando:
     - Conversão `Brilho-Mática` (construção grátis, reserva de brilho, coleta manual após contagem, todos os 4 níveis de taxa e 4 de velocidade);
     - Desbloqueio das 5 áreas (Casa, Garagem, Oficina, Laboratório, Porão);
     - Compra e equipagem das 6 ferramentas e das 32 máquinas únicas;
     - Visualização desktop e responsividade no Device Simulator (ex.: iPhone 17 Pro em paisagem);
     - Conclusão em 250B, cutscene final e exposição no Museu.
   - Atualizar `InstallDiamondGame.luau` via `python package_game.py` e salvar o place no Studio.
