# Reprodutibilidade

Este documento explica como o repositório se relaciona com os places do Roblox
Studio e o que precisa ser feito fora do Git.

## Fonte da verdade

- `src/` contém os ModuleScripts e Scripts do jogo.
- `InstallDiamondGame.luau` é gerado por `python package_game.py`.
- `art3d/` contém o acervo 3D e o gerador procedural.
- `docs/` contém os planos de teste e este guia.
- `places/` deve conter os snapshots `.rbxlx` exportados do Studio.

Nunca edite `InstallDiamondGame.luau` à mão: edite `src/` e regenere.

## Instalação em um place

1. Abra o place no Studio.
2. Abra **View → Command Bar**.
3. Cole o conteúdo de `InstallDiamondGame.luau` e execute.
4. Confirme no Output: `DIAMANTE instalado. Pressione Play para jogar.`
5. Salve o place.

O instalador cria/atualiza:

- `ReplicatedStorage.DiamondGame.*` (módulos compartilhados);
- `ServerScriptService.ProfileStore`, `PlaceTravel`, `MuseumStore` e
  `DiamondService`;
- `ServerScriptService.DiamondServer` e
  `ReplicatedStorage.DiamondGame.DiamondClient`.

## Atributos dos dois lugares

Em `ReplicatedStorage.DiamondGame`:

| Atributo | Lobby | Oficina |
| --- | --- | --- |
| `LobbyPlaceId` | `134814820367364` | `134814820367364` |
| `WorkshopPlaceId` | `77331888343664` | `77331888343664` |

Sem os dois atributos, `PlaceTravel` não reconhece o lugar como Lobby ou
Oficina. O fallback de Studio (`RunService:IsStudio()`) serve para testar a
oficina sozinha, mas não substitui o teste de teleporte em produção.

## Snapshots dos places

O código não recria um `.rbxlx`. Para ter um ponto de retorno:

1. **File → Save to File As…** no lobby → `places/Lobby.rbxlx`.
2. **File → Save to File As…** na oficina → `places/Workshop.rbxlx`.
3. Confira os atributos acima.
4. Faça commit dos dois arquivos.

Sem esses snapshots, uma alteração feita diretamente no Studio não tem
histórico e não pode ser comparada com `src/`.

## CI

O workflow `.github/workflows/ci.yml` roda em cada push para `main`:

1. regenera o installer;
2. falha se `InstallDiamondGame.luau` ficar diferente do commit;
3. baixa o Luau 0.750 e valida a sintaxe de `src/`, `art3d/`, do
   installer e de `qa_runtime.luau` com `luau-compile --only-parse`;
4. compila os scripts Python;
5. valida os JSONs versionados;
6. roda os testes automáticos em `tests/`.

Ele não executa o jogo, não abre o Studio e não acessa DataStore real.

Para repetir localmente, rode `python -m unittest discover -s tests -v`. O
teste de runtime do `ProfileStore` usa a variável `LUAU_EXE` para localizar o
binário `luau`; no CI ela aponta para o Luau 0.750 baixado no passo anterior.

## DataStore no Studio

Para testar save e museu no Studio, ative **Game Settings → Security → Enable
Studio Access to API Services**. Os nomes de DataStore no Studio recebem o
sufixo `_Studio`:

- `DiamondCleaner_Studio_v1`;
- `DiamondCleaner_Studio_v1_backup`;
- `DiamondMuseum_v1_Studio`;
- `DiamondMuseumTop_v1_Studio`.

Jogadores publicados usam os nomes sem `_Studio`.

## Arte e mídia

- `art3d/*.blend`, `art3d/exports/*.glb` e as imagens do acervo são
  versionados.
- `*.mp4` e `reference_analysis/` ficam fora do Git para não inflar o
  repositório. Apenas `index.json`, `manifest.json` e `review_journal.json`
  são versionados.
- Se o acervo binário crescer muito, a próxima etapa é migrar `.blend`,
  `.glb` e `.rbxlx` para Git LFS.

## MCP Blender

O MCP conecta ao Blender que estiver aberto. O arquivo do projeto não é aberto
automaticamente: antes de usar ferramentas de cena, abra
`art3d/Oficina do Diamante.blend` no Blender. Se a cena estiver com `Cube`,
`Camera` e `Light`, você está na cena padrão, não no acervo.
