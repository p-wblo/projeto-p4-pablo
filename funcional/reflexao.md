[P4-ETAPA-06]

# Reflexao - Implementacao Funcional

A versao funcional foi feita em JavaScript e esta dividida em dois arquivos. O nucleo.js tem toda a logica do jogo, so com funcoes puras. O jogodavelha.js tem tudo que conversa com o mundo externo: ler do teclado e escrever na tela. Para rodar: node jogodavelha.js dentro da pasta funcional.

## Funcoes puras

Todas as funcoes do nucleo.js sao puras: tabuleiroVazio, outro, jogar, venceu, cheio, acabou, casasLivres, minimax, melhorJogada, erroDaJogada, desenhar, resultado e compor. Elas so dependem do que recebem e sempre devolvem o mesmo resultado para a mesma entrada, sem alterar nada fora delas.

## Funcoes impuras

Ficaram todas no jogodavelha.js: perguntar (le do teclado), mostrar (escreve na tela), escolherSimbolo e vezDoHumano (perguntam ao usuario), vezDoComputador (escreve a jogada do computador), partida (chama as anteriores) e main.

## Dados imutaveis

O tabuleiro nunca e alterado. Ele e congelado com Object.freeze, e a funcao jogar devolve um tabuleiro novo em vez de mudar o antigo. As tabelas das linhas de vitoria e da ordem de desempate tambem sao congeladas, e todas as variaveis sao const, sem nenhuma reatribuicao no programa.

## Transformacoes de dados

- jogar: transforma um tabuleiro em outro tabuleiro com a nova marca
- casasLivres: transforma a ordem de preferencia na lista de casas vazias
- melhorJogada: transforma as casas livres em pares de casa e nota, e depois reduz para a melhor
- desenhar: transforma o tabuleiro no texto que vai para a tela
- erroDaJogada e resultado: transformam o que o usuario digitou e o tabuleiro final em mensagens

## Funcoes de alta ordem

O codigo usa map, filter, reduce, some e every, que recebem funcoes como parametro. A funcao compor recebe duas funcoes e devolve uma nova. As funcoes tambem sao usadas como valores: a partida recebe um objeto que guarda qual funcao joga com cada simbolo (vezDoHumano ou vezDoComputador), o que substitui o if do imperativo e a heranca do orientado a objetos.

## Composicao funcional

- mostrar e a composicao de console.log com desenhar: primeiro transforma o tabuleiro em texto, depois imprime
- venceu combina some e every: alguma linha tem todas as casas do jogador
- melhorJogada encadeia casasLivres, map e reduce
- o minimax combina jogar com ele mesmo: cada jogada gera um tabuleiro novo que e avaliado pela mesma funcao

## Recursao e transparencia referencial

Nao existe nenhum laco while ou for no programa. O minimax e recursivo, a partida avanca chamando a si mesma com o tabuleiro novo e a vez trocada, e a leitura repete chamando a si mesma ate vir uma jogada valida. Como as funcoes do nucleo sao puras, uma chamada como venceu do tabuleiro para o X pode ser trocada pelo seu resultado sem mudar o programa.

## Pontos de interacao com o mundo externo

O programa so toca o mundo externo em tres lugares, todos no jogodavelha.js: quando le uma linha do teclado (perguntar), quando escreve na tela (console.log) e quando fecha a leitura do teclado no fim do jogo (rl.close).

## Reflexao: de estado para transformacao

No imperativo a pergunta era "que estado devo modificar?": existia um vetor e uma variavel de vez, e cada jogada mudava esses valores. No orientado a objetos a pergunta continuou parecida, so que o estado ficou protegido dentro do Tabuleiro e mudava pelo metodo marcar.

No funcional a pergunta virou "que transformacao devo aplicar?". Uma jogada deixou de ser "marcar uma casa" e passou a ser uma funcao que recebe um tabuleiro e devolve outro. A partida virou uma sequencia de tabuleiros, cada um gerado a partir do anterior, e a vez passou a ser um parametro em vez de uma variavel que muda. O minimax ficou mais simples: nao precisa mais fazer e desfazer a jogada nem copiar objetos, so avalia os tabuleiros novos, entao nao existe o risco de esquecer de desfazer uma jogada. A escolha entre humano e computador deixou de ser um if ou uma classe e virou um dado: uma funcao guardada para cada simbolo.

O custo e que cada jogada testada cria um tabuleiro novo, entao a primeira jogada do computador leva menos de 1 segundo, contra poucos milissegundos no C++. Para o jogo da velha isso nao faz diferenca.

## Validacao

Os 15 casos de testes/casos.md foram repetidos com as mesmas jogadas usadas nas versoes imperativa e orientada a objetos, e todos deram os mesmos resultados. O T13 (tabuleiro impossivel) continua sem como acontecer: a partida so aplica jogadas validadas, alterna a vez e termina na primeira vitoria.
