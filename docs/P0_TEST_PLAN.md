# Plano de teste do P0

**Status:** não executado neste ambiente. O agente não abriu o Roblox Studio,
não rodou o jogo e não acessou DataStore de produção.

## Pré-requisitos

- Place do lobby e da oficina com os atributos `LobbyPlaceId` e
  `WorkshopPlaceId` configurados.
- **Enable Studio Access to API Services** ativado para os testes de save.
- Pelo menos dois clientes disponíveis no Studio (Test → Players).
- `docs/REPRODUCIBILITY.md` seguido até o installer.

## 1. Instalação limpa

- [ ] Rodar `python package_game.py`.
- [ ] Colar `InstallDiamondGame.luau` na Command Bar de um place vazio.
- [ ] Verificar no Output: `DIAMANTE instalado. Pressione Play para jogar.`
- [ ] Confirmar que `MuseumStore` existe em `ServerScriptService`.
- [ ] Pressionar Play e confirmar que o lobby, o HUD e o prompt do Atrium
      carregam sem erros.

## 2. Save normal

- [ ] Entrar, limpar o primeiro diamante, converter e coletar.
- [ ] Sair e voltar.
- [ ] Confirmar que o dinheiro, o brilho e o progresso foram preservados.
- [ ] Confirmar que `DiamondCleaner_Studio_v1` tem o registro `User_<id>`.

## 3. Falha e recuperação do save

- [ ] Com o jogo rodando, desativar o acesso a API Services ou simular falha
      de DataStore.
- [ ] Sair do jogo.
- [ ] Confirmar no Output a mensagem `Diamond profile save failed` e que o
      perfil continua em `S.Closing`.
- [ ] Reativar a API e verificar se a retentativa salva o perfil.
- [ ] Testar o caminho de backup: corromper ou apagar o registro principal
      (em ambiente de teste), manter `DiamondCleaner_Studio_v1_backup` e
      entrar. O jogador deve receber o aviso de recuperação.
- [ ] Testar queda do servidor: parar o servidor no meio do run e reabrir
      após ~150 s. O heartbeat deve permitir a retomada; se abrir antes, o
      carregamento pode aguardar ou recusar a entrada até o lock expirar.
- [ ] Testar reentrada rápida: sair com o save de saída falhando e entrar de
      novo no mesmo servidor. O save pendente deve ser concluído antes do
      carregamento; o jogador não pode perder a última sessão.

## 4. Museu persistente

- [ ] Entrar pelo lobby, concluir o run na oficina e chegar ao final no museu.
- [ ] Confirmar que `MuseumStore.Save` gravou `DiamondMuseum_v1_Studio` e
      `DiamondMuseumTop_v1_Studio`.
- [ ] Voltar ao lobby.
- [ ] Confirmar que o museu do lobby mostra o diamante, o nome e o tempo.
- [ ] Concluir um segundo run com tempo pior e confirmar que o melhor tempo
      anterior permanece.
- [ ] Concluir um run com tempo melhor e confirmar que o ranking atualiza.
- [ ] Reiniciar o servidor do lobby e confirmar que o top 4 volta do
      DataStore.

## 5. Teleporte e múltiplos clientes

- [ ] Testar 1 cliente: lobby → oficina → concluir → voltar ao lobby.
- [ ] Testar 2 clientes na mesma party: entram juntos, veem o mesmo plot e
      compartilham as compras.
- [ ] Testar 4 clientes: a fila do Atrium enche, o servidor reservado abre e
      todos entram.
- [ ] Testar um cliente saindo no meio: o run continua para os demais.
- [ ] Testar um cliente entrando atrasado na party: deve entrar no run
      existente ou receber a mensagem de indisponibilidade.
- [ ] Testar `Voltar ao lobby` com 1 e 4 jogadores.

## 6. Playthrough sem aceleração

- [ ] Medir o tempo até a primeira conversão.
- [ ] Medir o tempo até a sala 5.
- [ ] Medir o tempo até o final no museu.
- [ ] Registrar o caixa por hora e onde o jogador para.
- [ ] Repetir com 1 jogador e com 4 jogadores para comparar o ritmo.

## 7. Mobile e input

- [ ] Abrir no simulador de iPhone em paisagem.
- [ ] Testar toque para limpar, botão de limpar, loja e menus.
- [ ] Confirmar que o HUD não cobre o diamante nem os prompts.
- [ ] Confirmar que o haptic não fica preso ao soltar o botão.

## 8. Regressões

- [ ] 74 checks de `validation.json` continuam passando.
- [ ] Conversão 10 → 1 em 5 s; upgrades de taxa e velocidade.
- [ ] Compra única das 32 máquinas; ferramentas e classes.
- [ ] Museu da oficina continua exibindo o run atual.
- [ ] Nenhum erro novo no Output do servidor ou do cliente.

## Evidência

Registrar os resultados em uma issue ou em `validation.json` com:

- data e versão do commit;
- número de clientes;
- duração do run;
- tempo até o museu;
- erros de Output;
- nome dos DataStores usados (`_Studio` ou produção).
