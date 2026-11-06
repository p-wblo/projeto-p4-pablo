const readline = require('readline/promises');
const {
    compor, tabuleiroVazio, outro, jogar, acabou,
    melhorJogada, erroDaJogada, desenhar, resultado
} = require('./nucleo');

const rl = readline.createInterface({ input: process.stdin, output: process.stdout });

const perguntar = texto => rl.question(texto);

const mostrar = compor(console.log, desenhar);

const escolherSimbolo = async () => {
    const texto = (await perguntar('Voce quer ser X ou O? (o X sempre comeca): ')).trim().toUpperCase();
    if (texto === 'X' || texto === 'O') return texto;
    console.log('Opcao invalida!');
    return escolherSimbolo();
};

const vezDoHumano = async (tab, simbolo) => {
    const texto = await perguntar(`Sua vez (${simbolo}), escolha uma casa de 1 a 9: `);
    const erro = erroDaJogada(tab, texto);
    if (erro === '') return Number(texto) - 1;
    console.log(erro);
    return vezDoHumano(tab, simbolo);
};

const vezDoComputador = async (tab, simbolo) => {
    const pos = melhorJogada(tab, simbolo);
    console.log(`Computador jogou na casa ${pos + 1}`);
    return pos;
};

const partida = async (tab, vez, jogadores) => {
    mostrar(tab);
    if (acabou(tab)) return tab;
    const pos = await jogadores[vez](tab, vez);
    return partida(jogar(tab, pos, vez), outro(vez), jogadores);
};

const main = async () => {
    console.log('=== JOGO DA VELHA ===');
    const humano = await escolherSimbolo();
    const jogadores = humano === 'X'
        ? { X: vezDoHumano, O: vezDoComputador }
        : { X: vezDoComputador, O: vezDoHumano };
    const final = await partida(tabuleiroVazio(), 'X', jogadores);
    console.log(resultado(final, humano));
    rl.close();
};

main();
