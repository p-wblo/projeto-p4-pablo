[P4-ETAPA-08]

# Comparacao entre as Implementacoes Funcional e Logica

Esta analise compara a versao funcional (JavaScript) com a versao logica (Prolog) do jogo da velha. As duas separam a logica do jogo da parte que conversa com o usuario, jogam exatamente igual e passam nos mesmos 15 casos de teste.

## 1. Representacao

Na funcional o tabuleiro e uma lista de 9 casas que nunca e alterada, e as regras ficam dentro das funcoes, como a lista de linhas de vitoria usada pela funcao venceu. Na logica o tabuleiro tambem e uma lista, mas as regras viraram fatos: as linhas de vitoria sao 8 fatos linha, e a ordem de desempate e so a ordem em que os fatos casa_preferida foram escritos.

## 2. Controle

Na funcional quem controla sou eu: a funcao melhorJogada diz cada passo (pegar as casas livres, calcular a nota de cada uma e ficar com a maior). Na logica eu descrevo o que e verdade e o Prolog procura sozinho. Por exemplo, a consulta "jogada(Tab, P, x, Novo), venceu(Novo, x)" descobre se o x tem uma jogada que ja vence, sem eu escrever nenhuma funcao nova para isso.

## 3. Busca

As duas usam o mesmo minimax, com as mesmas notas e a mesma ordem de desempate. Na funcional a busca e feita por mim com map e reduce. Na logica as jogadas sao geradas pelo backtracking do Prolog, e a linha table valor/5 faz ele lembrar das posicoes ja calculadas, entao a primeira jogada ficou mais rapida (cerca de 0,2 segundo contra 0,8 na funcional).

## 4. Recursao

Nenhuma das duas tem while ou for. Nas duas o minimax, o loop da partida e a leitura da jogada sao recursivos. A diferenca e que, para marcar uma casa, a funcional usa map e a logica precisou da regra recursiva substituir, que percorre a lista ate a posicao certa.

## 5. Determinismo

Na funcional toda funcao devolve uma resposta so. Na logica algumas regras dao varias respostas: "linha(1, B, C)" devolve as tres linhas que passam pela casa 1, e "livre(Tab, P)" devolve todas as casas vazias. As regras que precisam de uma resposta so, como melhor_jogada e estado, usam o corte para parar na primeira.

## 6. Legibilidade

A logica expressa melhor as regras do jogo: os fatos linha parecem a propria tabela de vitorias, e a regra venceu le quase como a definicao. A funcional expressa melhor o calculo da melhor jogada, porque o encadeamento casas livres, notas e maior nota le como uma frase, enquanto na logica a mesma ideia precisou de findall, max_list e member.

## 7. Manutencao

Mudar regras e facil nas duas, como trocar a ordem de desempate. A logica e mais facil de estender com novas perguntas, porque basta fazer uma consulta nova. A funcional e mais facil de entender e corrigir, porque o caminho dos dados e sempre o mesmo, enquanto na logica um corte no lugar errado muda o resultado e e mais dificil de achar.

## 8. Expressividade

A funcional foi mais expressiva para transformar dados: criar um tabuleiro novo a cada jogada, escolher a maior nota com reduce e desenhar o tabuleiro na tela. A logica foi mais expressiva para descrever regras e fazer perguntas: a mesma regra venceu serve para conferir se o x venceu e para descobrir quem venceu, e a negacao por falha permite dizer direto que o tabuleiro esta cheio quando nao existe casa vazia.

## 9. Conclusao

Nenhum dos dois foi melhor em tudo. O funcional teve vantagem nas partes de calculo, como as notas do minimax e o desenho do tabuleiro, porque cada passo fica claro. O logico teve vantagem nas partes de regras, como quem venceu, quais jogadas existem e se um tabuleiro e valido, porque basta descrever o que e verdade e perguntar. Em troca, no funcional foi preciso cuidado para nunca alterar o tabuleiro, e no logico e preciso entender o backtracking e o corte para nao errar.
