# Snapshots dos places

O código deste repositório é a fonte da verdade, mas o place do Roblox Studio
também precisa ter um snapshot versionado.

## Como salvar

1. Abra o lugar **Lobby** no Roblox Studio.
2. Use **File → Save to File As…** e salve em `places/Lobby.rbxlx`.
3. Abra o lugar **Oficina** no Roblox Studio.
4. Use **File → Save to File As…** e salve em `places/Workshop.rbxlx`.
5. Confira os atributos `LobbyPlaceId` e `WorkshopPlaceId` em
   `ReplicatedStorage.DiamondGame` nos dois lugares.
6. Faça commit dos dois arquivos:

```powershell
git add places/Lobby.rbxlx places/Workshop.rbxlx
git commit -m "chore: snapshot dos places do Studio"
```

Os arquivos `.rbxlx` são XML grande e estão marcados como `-text` no
`.gitattributes` para não sofrer normalização de linha. Se ficarem muito
grandes, podemos migrar para Git LFS depois.

## Por que isso importa

O instalador gerado (`InstallDiamondGame.luau`) recria scripts e mundo, mas não
substitui um snapshot do place real. Sem os `.rbxlx`, uma alteração feita
diretamente no Studio pode ser perdida e não há como comparar o estado do
place com o código do repositório.
