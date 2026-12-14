# 💎 Limpe um diamante

[![CI](https://github.com/felipinhobxd/RobloxDiamond/actions/workflows/ci.yml/badge.svg)](https://github.com/felipinhobxd/RobloxDiamond/actions/workflows/ci.yml)

O lobby e a Oficina do Diamante ficam em dois lugares da mesma experiência privada. O lobby usa o Place ID `134814820367364` e a oficina usa o Place ID `77331888343664`. A plataforma leva a equipe para um servidor reservado. O botão **Voltar ao lobby** traz o jogador ao lugar inicial. Os dois mapas compartilham os dados de progresso.

## Jogar

Pressione **Play** no mapa do lobby e entre na plataforma da Praça das Facetas. Quando a contagem terminar, o Roblox abre a oficina e toca a abertura com o avatar local. Uma partida existente pode ser retomada. Use WASD para andar, segure o clique mirando no diamante e pressione **E** para interagir com os equipamentos. **Ctrl** libera o mouse, **B** abre a loja, **H** volta à bancada e **Q** ativa a classe Garrafa de cera quando equipada. No celular, há controles de movimento e um botão para segurar e limpar.

## Conteúdo

- Casa, garagem, oficina, laboratório e porão, com portas compráveis e melhorias compartilhadas pela equipe.
- Seis ferramentas de modelos diferentes. Você começa com o pano e encontra a esponja na casa, a almofada mecânica na garagem, a polidora rotativa na oficina, a ferramenta de precisão no laboratório e o polidor de pulso no porão. As ferramentas compradas podem ser melhoradas até o nível 5.
- 32 equipamentos com modelos próprios, produção automática ou bônus. As máquinas são compras únicas.
- Conversora inicial: **10 ✨ = 💵 1**, com **5 segundos**. Quatro melhorias de rendimento levam a 2, 3, 4 e 5; quatro melhorias de tempo levam a 4, 3, 2 e 1 segundo. Os equipamentos ficam dos lados da conversora. O dinheiro pronto precisa ser coletado com E.
- Diamante com crosta removível, partículas, números de produção e placa de progresso na bancada. Meta de 250 bilhões de brilho.
- Oito melhorias permanentes, 12 classes, quatro espaços de classes, garantia de classe épica ou melhor no 15º giro, 36 visuais de ferramentas e caixas com revelação animada.
- Presentes diários, recompensas de tempo, impulsos comprados com gemas, configurações de som e efeitos e música instrumental.
- Introdução, conclusão, recompensa e exposição do diamante no museu.
- Partidas públicas ou apenas para amigos; jogadores de um grupo nativo do Roblox entram juntos quando há espaço.

Os modelos e a interface foram recriados para o tema do diamante. Alguns valores que não ficaram legíveis nas gravações foram adaptados. Não é uma reprodução exata. A loja usa gemas do jogo; não foram configuradas compras com Robux.

## Repositório, build e recuperação

`src/` é a fonte da verdade. `InstallDiamondGame.luau` é o instalador completo para a Command Bar de um projeto vazio ou de uma cópia; ele substitui os objetos que pertencem a este jogo. Para gerar novamente o instalador, execute `python package_game.py`. O CI do GitHub regenera o installer, falha se ele não corresponder ao `src/` e valida a sintaxe Luau com `luau-compile`.

`art3d/` contém o acervo 3D, os GLBs, o manifesto e o gerador `modelar.py`. Os vídeos de referência e os frames de `reference_analysis/` ficam apenas na máquina local e são ignorados pelo Git; os índices e registros pequenos continuam versionados.

`places/` é o destino dos snapshots `.rbxlx` do Studio. Veja `places/README.md` para o passo a passo. `docs/REPRODUCIBILITY.md` explica a instalação, os atributos de Place ID e a política de mídia; `docs/P0_TEST_PLAN.md` tem a matriz de testes manuais. `qa_runtime.luau` e `validation.json` registram a verificação de desenvolvimento e não fazem parte do jogo publicado.

`backups/` fica fora do Git; o histórico agora é feito por commits e tags.

## Salvamento e testes

O progresso é salvo automaticamente a cada 60 segundos e ao sair. Os testes usam `DiamondCleaner_Studio_v1`; jogadores da experiência publicada usam `DiamondCleaner_v1`. Há proteção de sessão com heartbeat, uma cópia de segurança em `DiamondCleaner_v1_backup`, recuperação automática quando o registro principal está ausente ou corrompido e novas tentativas quando o save de saída falha. Se a cópia for usada, o jogador recebe um aviso. Dados da implementação anterior são migrados sem apagar o saldo ou as conquistas.

O museu do lobby agora mostra os quatro melhores tempos persistidos em `DiamondMuseum_v1`; o museu da oficina continua exibindo o diamante do run atual. O ranking é global por experiência, não por servidor.

Foram verificados em execução o lobby, a limpeza com o mouse real, o início e a retomada da partida, todas as etapas da conversora, coleta manual, todas as salas, ferramentas e máquinas, compra única, classes e garantia de giro, restrição de visuais bloqueados e conclusão no museu. Os testes de progressão usaram uma cópia temporária do perfil e restauraram os dados originais. Os menus e o HUD também foram inspecionados no simulador de iPhone 17 Pro em paisagem. O simulador foi devolvido à visualização padrão.

Partidas com vários clientes simultâneos e o equilíbrio de uma sessão completa sem aceleração ainda exigem teste com jogadores. Salvar no Studio não torna a experiência pública; a publicação e o acesso público são configurações separadas.

O P0 organiza o repositório, adiciona CI, endurece o save e persiste o museu, mas ainda depende de duas ações manuais: salvar os snapshots `.rbxlx` dos dois lugares e executar a matriz de `docs/P0_TEST_PLAN.md` no Studio. Os testes automáticos usam um DataStore simulado; nenhum teste de DataStore real ou de múltiplos clientes foi executado neste repositório.

Música: “Hollywood Romance”, versão instrumental Minimal Mix, APM Music, asset 9045322793, obtido no Creator Store.
