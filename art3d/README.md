# Acervo 3D da Oficina do Diamante

`Oficina do Diamante.blend` tem 57 modelos editáveis, organizados por ambiente no acervo. As três cenas de apresentação renderizam a bancada, as ferramentas e uma seleção de máquinas. `modelar.py` gera o arquivo e os GLBs a partir das geometrias originais.

| Arquivo de importação | Modelos |
| --- | ---: |
| `01_Casa.glb` | 6 máquinas |
| `02_Garagem.glb` | 6 máquinas |
| `03_Oficina.glb` | 6 máquinas |
| `04_Laboratorio.glb` | 7 máquinas |
| `05_Porao.glb` | 7 máquinas |
| `06_BrilhoMatica.glb` | 1 conversora e 8 upgrades |
| `07_Ferramentas.glb` | 6 ferramentas |
| `08_Cenario.glb` | 10 peças de cenário |

`exports/Oficina_do_Diamante.glb` reúne o acervo inteiro. Os arquivos menores permitem importar por ambiente no Studio. O manifesto registra a cor, a escala, o deslocamento local e a contagem de triângulos de cada malha. O eixo frontal é +Z e as medidas do manifesto estão em studs.

## Aplicação no Roblox Studio

Importe o GLB pelo **Importador 3D**, com **Adicionar ao Workspace** ativado. `AplicarModelos.luau` coloca os modelos importados em suas posições usando o manifesto e instala a biblioteca para os próximos lotes e novas oficinas. Pode ser executado mais de uma vez ao importar lotes adicionais. O original importado de cada lote fica em `ServerStorage.BlenderImports`.

As bancadas, os pedestais e o furgão usam os colisores do mapa. A pintura das ferramentas acompanha o visual equipado. As mesas, as máquinas e os expositores seguem seus pontos de interação, e os rotores usam os pivôs definidos para cada modelo.

## Referências do projeto

Foram observadas a leitura da bancada pela entrada, a identificação das ferramentas pelo contorno, a progressão das cores entre os ambientes e o contraste entre as máquinas e o expositor. A nova família visual usa madeira, cobre e azul-petróleo na Casa, tons cerâmicos no Laboratório e grafite com violeta no Porão.

- [Bancada e equipamentos](../reference_analysis/overview_1_1.jpg)
- [Conversora e ferramenta de precisão](../reference_analysis/details/v3_0539.jpg)
- [Máquinas do porão, furgão e exposição](../reference_analysis/overview_3_2.jpg)
- [Volumes industriais e máquinas externas](../reference_analysis/overview_4_4.jpg)
