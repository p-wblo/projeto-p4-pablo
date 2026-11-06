const LINHAS = Object.freeze([
    [0, 1, 2], [3, 4, 5], [6, 7, 8],
    [0, 3, 6], [1, 4, 7], [2, 5, 8],
    [0, 4, 8], [2, 4, 6]
]);

const ORDEM = Object.freeze([4, 0, 2, 6, 8, 1, 3, 5, 7]);

const compor = (f, g) => x => f(g(x));

const tabuleiroVazio = () => Object.freeze(Array(9).fill(' '));

const outro = jogador => jogador === 'X' ? 'O' : 'X';

const jogar = (tab, pos, jogador) =>
    Object.freeze(tab.map((casa, i) => i === pos ? jogador : casa));

const venceu = (tab, jogador) =>
    LINHAS.some(linha => linha.every(i => tab[i] === jogador));

const cheio = tab => tab.every(casa => casa !== ' ');

const acabou = tab => venceu(tab, 'X') || venceu(tab, 'O') || cheio(tab);

const casasLivres = tab => ORDEM.filter(i => tab[i] === ' ');

const minimax = (tab, vez, ia, prof) => {
    if (venceu(tab, ia)) return 10 - prof;
    if (venceu(tab, outro(ia))) return prof - 10;
    if (cheio(tab)) return 0;

    const notas = casasLivres(tab).map(i =>
        minimax(jogar(tab, i, vez), outro(vez), ia, prof + 1));

    if (vez === ia) return notas.reduce((a, b) => Math.max(a, b));
    return notas.reduce((a, b) => Math.min(a, b));
};

const melhorJogada = (tab, jogador) =>
    casasLivres(tab)
        .map(i => ({ pos: i, nota: minimax(jogar(tab, i, jogador), outro(jogador), jogador, 1) }))
        .reduce((melhor, atual) => atual.nota > melhor.nota ? atual : melhor)
        .pos;

const erroDaJogada = (tab, texto) => {
    const num = Number(texto);
    if (texto.trim() === '' || !Number.isInteger(num)) return 'Digite um numero!';
    if (num < 1 || num > 9) return 'Essa casa nao existe!';
    if (tab[num - 1] !== ' ') return 'Essa casa ja esta ocupada!';
    return '';
};

const desenhar = tab =>
    '\n' + [0, 3, 6]
        .map(inicio => [inicio, inicio + 1, inicio + 2]
            .map(i => tab[i] === ' ' ? ` ${i + 1} ` : ` ${tab[i]} `)
            .join('|'))
        .join('\n---+---+---\n') + '\n';

const resultado = (tab, humano) => {
    if (venceu(tab, humano)) return 'Voce ganhou!';
    if (venceu(tab, outro(humano))) return 'O computador ganhou!';
    return 'Deu velha! (empate)';
};

module.exports = {
    compor, tabuleiroVazio, outro, jogar, venceu, cheio, acabou,
    casasLivres, minimax, melhorJogada, erroDaJogada, desenhar, resultado
};
