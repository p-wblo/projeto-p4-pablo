[P4-ETAPA-07]

# Implementacao Logica - Consultas

A versao logica foi feita em Prolog (SWI-Prolog) e esta dividida em dois arquivos. O regras.pl e a base de conhecimento: os fatos e as regras do jogo, sem nenhuma leitura de teclado ou escrita na tela. O jogodavelha.pl usa essa base para jogar uma partida contra o computador.

Para jogar: swipl jogodavelha.pl dentro da pasta logico.
Para fazer as consultas: swipl regras.pl, digitar cada consulta terminando com ponto, e apertar ; para ver as proximas respostas.

O tabuleiro e uma lista de 9 casas, da casa 1 ate a casa 9, onde x e o sao as marcas dos jogadores e v e uma casa vazia.

## Como o problema foi pensado

Em vez de descrever os passos que o computador deve seguir, a solucao descreve o que e verdade no jogo: quais casas formam uma linha, quando alguem venceu, quando uma jogada e possivel e qual e a melhor jogada. O Prolog encontra as respostas sozinho, testando as possibilidades pelo backtracking. Por isso a mesma regra serve para varias perguntas: venceu pode responder se o x venceu ou descobrir quem venceu, e jogada pode testar uma jogada ou listar todas as jogadas possiveis.

## Onde aparece cada conceito

- Fatos: linha (as 8 formas de ganhar), outro (o adversario de cada jogador), casa_preferida (a ordem de desempate) e vazio (o tabuleiro inicial)
- Regras e relacoes: venceu, cheio, acabou, livre, jogada, valor, melhor_jogada, estado e estado_valido
- Variaveis logicas e unificacao: em venceu o jogador pode vir preenchido ou ser descoberto; em escolher, a primeira clausula so vale quando a vez e da IA porque as duas variaveis precisam unificar
- Recursao: substituir percorre a lista para trocar uma casa, valor avalia as jogadas futuras e partida avanca de jogada em jogada
- Busca e backtracking: livre e jogada geram todas as casas e jogadas possiveis, na ordem dos fatos casa_preferida, e o findall junta as notas de todas elas
- Corte: em melhor_jogada para ficar com a primeira jogada de maior nota, e em valor e acabou para parar no primeiro caso que vale
- Negacao por falha: cheio (nao existe casa vazia), estado_valido (os dois jogadores nao venceram juntos) e na validacao da jogada digitada
- Tabelamento: a linha table valor/5 faz o Prolog guardar as posicoes ja avaliadas, entao a mesma posicao nao e calculada duas vezes e a primeira jogada fica muito mais rapida

## Consultas

**1.** Consulta: linha(1, B, C).
Resultado esperado: B = 2, C = 3 ; B = 4, C = 7 ; B = 5, C = 9.
Explicacao: mostra todas as linhas de vitoria que passam pela casa 1. As variaveis sao preenchidas por cada fato que combina.

**2.** Consulta: outro(x, Quem).
Resultado esperado: Quem = o.
Explicacao: o adversario do x e o o.

**3.** Consulta: venceu([x,x,x,o,o,v,v,v,v], Quem).
Resultado esperado: Quem = x.
Explicacao: o Prolog descobre quem completou uma linha (caso T05).

**4.** Consulta: venceu([x,o,x,x,o,o,o,x,x], Quem).
Resultado esperado: false.
Explicacao: nenhuma linha tem tres marcas iguais.

**5.** Consulta: cheio([x,o,x,x,o,o,o,x,x]).
Resultado esperado: true.
Explicacao: nao existe nenhuma casa vazia, usando negacao por falha.

**6.** Consulta: estado([x,o,x,x,o,o,o,x,x], E).
Resultado esperado: E = empate.
Explicacao: tabuleiro cheio e sem vencedor (caso T08).

**7.** Consulta: livre([x,v,v,v,o,v,v,v,v], P).
Resultado esperado: P = 3 ; P = 7 ; P = 9 ; P = 2 ; P = 4 ; P = 6 ; P = 8.
Explicacao: lista as casas vazias pelo backtracking, ja na ordem de preferencia (cantos antes dos lados).

**8.** Consulta: jogada([v,v,v,v,v,v,v,v,v], 5, x, Novo).
Resultado esperado: Novo = [v,v,v,v,x,v,v,v,v].
Explicacao: a relacao entre o tabuleiro antes e depois da jogada do x no centro (caso T09).

**9.** Consulta: jogada([x,v,v,v,v,v,v,v,v], 1, o, Novo).
Resultado esperado: false.
Explicacao: a casa 1 ja esta ocupada, entao essa jogada nao existe (caso T11).

**10.** Consulta: jogada([x,x,v,v,o,v,o,v,v], P, x, Novo), venceu(Novo, x).
Resultado esperado: P = 3, Novo = [x,x,x,v,o,v,o,v,v].
Explicacao: pergunta se existe alguma jogada do x que ja vence. O Prolog testa as jogadas e so devolve a que satisfaz as duas condicoes (caso T03).

**11.** Consulta: melhor_jogada([v,v,v,v,v,v,v,v,v], x, P).
Resultado esperado: P = 5.
Explicacao: com o tabuleiro vazio todas as jogadas empatam, e o desempate escolhe o centro (caso T01).

**12.** Consulta: melhor_jogada([v,v,v,v,x,v,v,v,v], o, P).
Resultado esperado: P = 1.
Explicacao: contra o x no centro, a melhor resposta e um canto (caso T02).

**13.** Consulta: melhor_jogada([x,x,v,v,o,v,v,v,v], o, P).
Resultado esperado: P = 3.
Explicacao: o o bloqueia a linha de cima, que o x estava prestes a completar (caso T04).

**14.** Consulta: estado_valido([x,x,x,o,o,o,v,v,v]).
Resultado esperado: false.
Explicacao: os dois jogadores completaram uma linha, o que nunca acontece em uma partida real (caso T13).

**15.** Consulta: entrada_valida(10).
Resultado esperado: false.
Explicacao: a casa 10 nao existe no tabuleiro (caso T14). O mesmo vale para entrada_valida(-1) (caso T15).

## Validacao da partida

Os casos de testes/casos.md tambem foram repetidos jogando, com as mesmas jogadas usadas nas versoes anteriores, e todos deram os mesmos resultados.
