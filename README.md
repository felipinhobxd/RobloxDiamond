# 💎 Limpe um diamante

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

## Arquivos e recuperação

`src/` contém os scripts instalados. `InstallDiamondGame.luau` é o instalador completo para a Command Bar de um projeto vazio ou de uma cópia. Ele substitui os objetos que pertencem a este jogo. `backups/v1/` preserva a implementação anterior. `reference_analysis/` contém as imagens, índices e registros da análise. `qa_runtime.luau` e `validation.json` registram a verificação de desenvolvimento e não fazem parte do jogo publicado.

Para gerar novamente o instalador a partir dos fontes, execute `python package_game.py`.

## Salvamento e testes

O progresso é salvo automaticamente e ao sair. Os testes usam `DiamondCleaner_Studio_v1`; jogadores da experiência publicada usam `DiamondCleaner_v1`. Há proteção de sessão e novas tentativas em caso de falha. Dados da implementação anterior são migrados sem apagar o saldo ou as conquistas.

Foram verificados em execução o lobby, a limpeza com o mouse real, o início e a retomada da partida, todas as etapas da conversora, coleta manual, todas as salas, ferramentas e máquinas, compra única, classes e garantia de giro, restrição de visuais bloqueados e conclusão no museu. Os testes de progressão usaram uma cópia temporária do perfil e restauraram os dados originais. Os menus e o HUD também foram inspecionados no simulador de iPhone 17 Pro em paisagem. O simulador foi devolvido à visualização padrão.

Partidas com vários clientes simultâneos e o equilíbrio de uma sessão completa sem aceleração ainda exigem teste com jogadores. Salvar no Studio não torna a experiência pública; a publicação e o acesso público são configurações separadas.

Música: “Hollywood Romance”, versão instrumental Minimal Mix, APM Music, asset 9045322793, obtido no Creator Store.
