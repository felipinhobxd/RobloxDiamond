# Changelog

## P0 — 2026-12-14

### Repositório e entrega

- Repositório Git inicializado com `main`.
- `.gitignore` para vídeos, frames de referência, backups e artefatos Python.
- `.gitattributes` para normalizar texto em LF e preservar binários.
- `places/README.md` com o passo a passo dos snapshots `.rbxlx`.
- CI do GitHub Actions: regenera o installer, valida JSON, compila Python e
  roda os testes de empacotamento.
- `package_game.py` agora grava o installer com LF determinístico e inclui
  `MuseumStore`.

### Save

- `ProfileStore` com heartbeat no lock, recuperação de cópia de segurança,
  retentativa no save de saída e aviso ao jogador quando o backup é usado.
- Cópia de segurança `DiamondCleaner_v1_backup` a cada 5 autosaves e no
  release.
- `DiamondService` mantém o perfil em `S.Closing` quando o save de saída falha
  e tenta novamente por até ~40 s; `BindToClose` continua cobrindo o shutdown.
- `S.Closing` agora é indexado por `UserId`. Se o jogador reentrar rapidamente,
  o save pendente é concluído antes de carregar o perfil de novo, evitando que
  a entrada nova seja sobrescrita por uma cópia antiga.
- Corrigido `runData`: o retorno estava dentro do `for`, então só o capítulo
  era preservado no save do run. Agora progresso, máquinas, salas, taxa,
  velocidade e tempo também são salvos.
- Corrigido `P.Copy`, que retornava após a primeira chave e fazia o save, o
  snapshot e o backup perderem campos. O backup agora só substitui o registro
  principal quando ele está ausente ou corrompido.
- CI valida a sintaxe de todos os `.luau` com Luau 0.750 antes dos testes.
- Teste de runtime do `ProfileStore` cobre `P.Copy`, migração, save, release,
  recuperação de backup e retomada de lock obsoleto com DataStore simulado.

### Museu

- Novo `MuseumStore` server-side.
- O museu da oficina continua mostrando o run atual.
- O museu do lobby mostra os quatro melhores tempos persistidos, com nome,
  data e tempo; atualiza no início do servidor, a cada 5 minutos e quando um
  jogador entra.
- Ranking em `DiamondMuseum_v1` + `DiamondMuseumTop_v1` (sufixo `_Studio` em
  testes).

### Documentação

- `docs/REPRODUCIBILITY.md`.
- `docs/P0_TEST_PLAN.md`.
- README atualizado com CI, snapshots, save e museu.

### Ainda pendente

- Salvar e commitar `places/Lobby.rbxlx` e `places/Workshop.rbxlx`.
- Executar a matriz de teste P0 no Studio.
- Medir performance com MicroProfiler.
- Decidir o escopo do Capítulo 2.
