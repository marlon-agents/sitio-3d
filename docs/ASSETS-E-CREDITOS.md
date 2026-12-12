# Assets, fontes e licenças — Sítio 3D

Projeto open source (código sob MIT, ver LICENSE). Só usamos assets com licença livre compatível (CC0). Nada aqui copia a série da Globo nem ilustrações de edições dos livros.

## Sites de assets de referência

- **Quaternius** — https://quaternius.com (packs CC0; também em poly.pizza)
- **KayKit (Kay Lousberg)** — https://kaylousberg.itch.io e github.com/KayKit-Game-Assets (CC0)
- **Kenney** — https://kenney.nl (CC0)
- **Poly Pizza** — https://poly.pizza (modelos low-poly, vários CC0 — checar licença individual)
- **Poly Haven** — https://polyhaven.com (texturas, HDRI e modelos CC0)
- **OpenGameArt** — https://opengameart.org (licenças variadas — checar cada item)

## Modelos/pacotes usados no protótipo v2

| Asset | Pacote | Autor | Fonte | Licença |
|---|---|---|---|---|
| Mage.glb (protagonista placeholder) | KayKit Character Pack Adventures 1.0 | Kay Lousberg | github.com/KayKit-Game-Assets/KayKit-Character-Pack-Adventures-1.0 | CC0 |
| building_C (casa placeholder) | KayKit City Builder Bits 1.0 | Kay Lousberg | github.com/KayKit-Game-Assets/KayKit-City-Builder-Bits-1.0 | CC0 |
| CommonTree_1/2/3/5, Bush_Large_Flowers, Bush_Common_Flowers, Flower_3/4_Group, Grass_Common_Tall, Grass_Wispy_Tall, Rock_Big_1/2, RockPath_Round_Small_1, Plant_1_Big, Mushroom_RedCap | Stylized Nature Megakit | Quaternius | quaternius.com | CC0 |
| Pig.obj (futuro Rabicó) | Farm Animals | Quaternius | quaternius.com | CC0 |
| Cow.glb, Sheep.glb, Horse.glb (animais do Sítio) | Farm Animals | Quaternius | pack com License.txt CC0 1.0 (cópia em licenses/quaternius-farm-animals-CC0.txt) | CC0 |
| Céu pintado, chão com trilha, shaders toon | código próprio | — | este repo | MIT |

## Nota de licença (11/12/2026)

O site quaternius.com passou a distribuir packs novos sob a "Quaternius Asset License" (QAL), que proíbe redistribuir os assets crus, incompatível com manter GLBs novos num repo público. Os animais adicionados aqui (Cow, Sheep, Horse) vêm de uma cópia do pack Farm Animals que traz License.txt próprio em CC0 1.0 (copiado em licenses/). Para assets futuros, priorizar fontes com licença verificável: KayKit no GitHub, Kenney, poly.pizza com tag CC0.

Fix: Bush_Large_Flowers.gltf referenciava Leaves_GiantPine_C.png (ausente); reapontado para Leaves_TallThick_C.png.

## Direção de arte (decidida com o autor do projeto)

- Referência visual: **Moonrite** (3D estilizado com aspecto de pintura, mundo verde, 3ª pessoa)
- Texturas pintadas à mão, shader toon suave, contorno discreto, céu pintado, grama com vento
- Luz dourada de fim de tarde, sombras suaves, névoa quente, bloom leve
- Mundo aberto, câmera em 3ª pessoa

## Mídia

- `doc-print-v2.png` — primeiro print do protótipo com assets CC0
- `doc-video-v2.mp4` — vídeo de 6s do protótipo v2 (órbita de câmera)
- `doc-print-v3.png` / `doc-video-v3.mp4` — versão com luz dourada e grama densa
- `doc-print-v4.png` / `doc-video-v4.mp4`: god rays (shafts de luz dourada) e lagoa com água pintada animada
- `doc-conceito-*.png` — artes de conceito geradas por IA como referência de direção de arte (não são o jogo rodando)
