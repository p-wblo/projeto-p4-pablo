:- consult(regras).
:- initialization(iniciar, main).

maiuscula(x, 'X').
maiuscula(o, 'O').

texto_casa(Tab, I, I) :-
    nth1(I, Tab, v), !.
texto_casa(Tab, I, T) :-
    nth1(I, Tab, S),
    maiuscula(S, T).

mostrar_linha(Tab, I) :-
    I2 is I + 1,
    I3 is I + 2,
    texto_casa(Tab, I, A),
    texto_casa(Tab, I2, B),
    texto_casa(Tab, I3, C),
    format(" ~w | ~w | ~w ~n", [A, B, C]).

mostrar(Tab) :-
    nl,
    mostrar_linha(Tab, 1),
    writeln('---+---+---'),
    mostrar_linha(Tab, 4),
    writeln('---+---+---'),
    mostrar_linha(Tab, 7),
    nl.

ler_linha(Texto) :-
    read_line_to_string(user_input, Linha),
    Linha \== end_of_file, !,
    split_string(Linha, "", " \t\r", [Texto]).
ler_linha(_) :-
    halt.

erro_jogada(_, Texto, 'Digite um numero!') :-
    \+ (number_string(N, Texto), integer(N)), !.
erro_jogada(_, Texto, 'Essa casa nao existe!') :-
    number_string(N, Texto),
    \+ entrada_valida(N), !.
erro_jogada(Tab, Texto, 'Essa casa ja esta ocupada!') :-
    number_string(N, Texto),
    \+ nth1(N, Tab, v).

ler_jogada(Tab, S, Pos) :-
    maiuscula(S, M),
    format("Sua vez (~w), escolha uma casa de 1 a 9: ", [M]),
    flush_output,
    ler_linha(Texto),
    jogada_lida(Tab, S, Texto, Pos).

jogada_lida(Tab, S, Texto, Pos) :-
    erro_jogada(Tab, Texto, Erro), !,
    writeln(Erro),
    ler_jogada(Tab, S, Pos).
jogada_lida(_, _, Texto, Pos) :-
    number_string(Pos, Texto).

escolher_simbolo(S) :-
    write('Voce quer ser X ou O? (o X sempre comeca): '),
    flush_output,
    ler_linha(Texto),
    string_lower(Texto, Min),
    atom_string(S, Min),
    outro(S, _), !.
escolher_simbolo(S) :-
    writeln('Opcao invalida!'),
    escolher_simbolo(S).

vez_de(Vez, Vez, Tab, Pos) :- !,
    ler_jogada(Tab, Vez, Pos).
vez_de(Vez, _, Tab, Pos) :-
    melhor_jogada(Tab, Vez, Pos),
    format("Computador jogou na casa ~w~n", [Pos]).

resultado(Tab, H) :-
    venceu(Tab, H), !,
    writeln('Voce ganhou!').
resultado(Tab, H) :-
    outro(H, C),
    venceu(Tab, C), !,
    writeln('O computador ganhou!').
resultado(_, _) :-
    writeln('Deu velha! (empate)').

partida(Tab, _, Humano) :-
    mostrar(Tab),
    acabou(Tab), !,
    resultado(Tab, Humano).
partida(Tab, Vez, Humano) :-
    vez_de(Vez, Humano, Tab, Pos),
    jogada(Tab, Pos, Vez, Novo),
    outro(Vez, Prox),
    partida(Novo, Prox, Humano).

iniciar :-
    writeln('=== JOGO DA VELHA ==='),
    escolher_simbolo(Humano),
    vazio(Tab),
    partida(Tab, x, Humano).
