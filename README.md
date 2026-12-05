# Sítio 3D

Jogo de aventura e exploração em **mundo aberto** no **Godot 4** (GDScript), ambientado no Sítio do Picapau Amarelo de Monteiro Lobato. A obra do Lobato está em domínio público no Brasil desde 2019, então textos, personagens e o mundo podem ser usados livremente. Todo o visual é próprio, sem copiar a série da Globo nem ilustrações de edições antigas.

## Direção de arte

Referência: **Moonrite** — 3D estilizado com aspecto de pintura, mundo verde, câmera em 3ª pessoa.

- Texturas pintadas à mão
- Shader toon suave, contorno discreto
- Céu pintado
- Grama com animação de vento

## Conceito

Você mora no Sítio e vive os episódios dos livros como missões. Cada "capítulo" do jogo acompanha um livro da série. Tom cozy, sem combate pesado: as tretas se resolvem com esperteza, itens e diálogo.

## Personagens

- **Jogáveis:** Emília (rápida, tagarela, resolve treta) e, em algumas missões, Narizinho e Pedrinho.
- **No Sítio:** Dona Benta (passa missões e receitas), Tia Nastácia (minigame de cozinha), Visconde de Sabugosa (ajuda em puzzles de ciência e história), Rabicó (companheiro que acha itens e comida escondida).

## Mapa (mundo aberto, tudo a pé)

- Casa grande: quartos, cozinha da Nastácia, sala da Dona Benta
- Pomar e horta: coleta de frutas e ingredientes
- Bosque: Cuca, Saci e outras criaturas do folclore como encontros
- Riacho com o Reino das Águas Claras: mergulho com o príncipe, fase aquática
- Portais mágicos: o pó de pirlimpimpim abre viagens pro mundo da Gramática, da Aritmética e das Invenções (cada um é um hub de puzzles)

## Mecânicas

1. **Missões dos livros:** caçar o Minotauro, ajudar nos Doze Trabalhos de Hércules, resolver o caso do Poço do Visconde.
2. **Pó de pirlimpimpim:** recurso mágico que ativa portais e poderes temporários (voar, encolher, falar com animais).
3. **Cozinha com a Nastácia:** minigame de juntar ingredientes colhidos no pomar e fazer bolos e doces que viram buffs.
4. **Puzzles educativos leves:** gramática no mundo da Gramática, contas com a Aritmética da Emília — rápidos, sem cara de prova.
5. **Sem combate pesado:** criaturas se resolvem com esperteza, itens e diálogo.

## Estrutura

Prólogo no Sítio → capítulos por livro → final aberto pra expansões com os outros livros.

## Protótipo inicial (escopo da v1)

Só o Sítio (casa, pomar, riacho) com 1 missão completa, pra validar o 3D e a direção de arte antes de abrir os portais.

## Decisões em aberto

1. Personagem principal: Emília sozinha ou troca entre os 3?
2. Tom cozy sem combate ou combate leve?

## Tech

- Godot 4 + GDScript
- Câmera em 3ª pessoa
- Export Web (WebAssembly) pra jogar no navegador

## Status do protótipo (v2)

Cena 3D rodando no Godot 4.4: câmera em 3ª pessoa, céu pintado procedural, trilha de terra, personagem e natureza com assets low-poly prontos. Em andamento: iluminação dourada estilo Moonrite, grama densa com vento, casa de fazenda de verdade e personagens definitivos.

## Licença e créditos

- **Código:** MIT (ver LICENSE). © 2026 Marlon Ferreira de Moura.
- **Mundo e personagens:** obra de Monteiro Lobato em domínio público no Brasil desde 2019.
- **Assets 3D (todos CC0):**
  - KayKit Character Pack Adventures e City Builder Bits, por Kay Lousberg (CC0) — github.com/KayKit-Game-Assets
  - Quaternius Stylized Nature Megakit e Farm Animals, por Quaternius (CC0) — quaternius.com

Nenhum asset copia a série da Globo ou ilustrações de edições dos livros.
