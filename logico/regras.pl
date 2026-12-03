:- table valor/5.

linha(1, 2, 3).
linha(4, 5, 6).
linha(7, 8, 9).
linha(1, 4, 7).
linha(2, 5, 8).
linha(3, 6, 9).
linha(1, 5, 9).
linha(3, 5, 7).

outro(x, o).
outro(o, x).

casa_preferida(5).
casa_preferida(1).
casa_preferida(3).
casa_preferida(7).
casa_preferida(9).
casa_preferida(2).
casa_preferida(4).
casa_preferida(6).
casa_preferida(8).

vazio([v, v, v, v, v, v, v, v, v]).

venceu(Tab, J) :-
    linha(A, B, C),
    nth1(A, Tab, J),
    J \= v,
    nth1(B, Tab, J),
    nth1(C, Tab, J).

cheio(Tab) :-
    \+ member(v, Tab).

acabou(Tab) :-
    venceu(Tab, _), !.
acabou(Tab) :-
    cheio(Tab).

livre(Tab, Pos) :-
    casa_preferida(Pos),
    nth1(Pos, Tab, v).

substituir([_ | Resto], 1, J, [J | Resto]) :- !.
substituir([C | Resto], N, J, [C | Resto2]) :-
    N > 1,
    N1 is N - 1,
    substituir(Resto, N1, J, Resto2).

jogada(Tab, Pos, J, Novo) :-
    livre(Tab, Pos),
    substituir(Tab, Pos, J, Novo).

valor(Tab, _, IA, Prof, V) :-
    venceu(Tab, IA), !,
    V is 10 - Prof.
valor(Tab, _, IA, Prof, V) :-
    outro(IA, Adv),
    venceu(Tab, Adv), !,
    V is Prof - 10.
valor(Tab, _, _, _, 0) :-
    cheio(Tab), !.
valor(Tab, Vez, IA, Prof, V) :-
    outro(Vez, Prox),
    P1 is Prof + 1,
    findall(V1, (jogada(Tab, _, Vez, Novo), valor(Novo, Prox, IA, P1, V1)), Valores),
    escolher(Vez, IA, Valores, V).

escolher(IA, IA, Valores, V) :- !,
    max_list(Valores, V).
escolher(_, _, Valores, V) :-
    min_list(Valores, V).

melhor_jogada(Tab, J, Pos) :-
    outro(J, Adv),
    findall(V-P, (jogada(Tab, P, J, Novo), valor(Novo, Adv, J, 1, V)), Pares),
    findall(V, member(V-_, Pares), Valores),
    max_list(Valores, Maior),
    member(Maior-Pos, Pares), !.

estado(Tab, vitoria(J)) :-
    venceu(Tab, J), !.
estado(Tab, empate) :-
    cheio(Tab), !.
estado(_, em_andamento).

contar(Tab, S, N) :-
    findall(S, member(S, Tab), Lista),
    length(Lista, N).

estado_valido(Tab) :-
    contar(Tab, x, NX),
    contar(Tab, o, NO),
    (NX =:= NO ; NX =:= NO + 1),
    \+ (venceu(Tab, x), venceu(Tab, o)).

entrada_valida(N) :-
    integer(N),
    between(1, 9, N).
