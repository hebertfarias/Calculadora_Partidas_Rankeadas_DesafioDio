/**
 * Calculadora de Partidas Rankeadas
 * 
 * Esta função calcula o saldo de vitórias e determina o nível do jogador
 * baseado na quantidade de vitórias.
 * 
 * @param {number} vitorias - Quantidade de vitórias do jogador
 * @param {number} derrotas - Quantidade de derrotas do jogador
 * @returns {object} Objeto contendo saldo e nível do jogador
 */
function calcularNivelRankeadas(vitorias, derrotas) {
    // Validação dos parâmetros
    if (typeof vitorias !== 'number' || typeof derrotas !== 'number') {
        throw new Error('Vitórias e derrotas devem ser números');
    }
    
    if (vitorias < 0 || derrotas < 0) {
        throw new Error('Vitórias e derrotas não podem ser negativas');
    }
    
    // Calcula o saldo de Rankeadas
    const saldoVitorias = vitorias - derrotas;
    
    // Determina o nível baseado na quantidade de vitórias
    let nivel;
    
    if (vitorias <= 10) {
        nivel = "Ferro";
    } else if (vitorias >= 11 && vitorias <= 20) {
        nivel = "Bronze";
    } else if (vitorias >= 21 && vitorias <= 50) {
        nivel = "Prata";
    } else if (vitorias >= 51 && vitorias <= 80) {
        nivel = "Ouro";
    } else if (vitorias >= 81 && vitorias <= 90) {
        nivel = "Diamante";
    } else if (vitorias >= 91 && vitorias <= 100) {
        nivel = "Lendário";
    } else if (vitorias >= 101) {
        nivel = "Imortal";
    }
    
    return {
        saldoVitorias: saldoVitorias,
        nivel: nivel
    };
}

/**
 * Exibe a mensagem formatada com o saldo e nível do herói
 * 
 * @param {number} vitorias - Quantidade de vitórias do jogador
 * @param {number} derrotas - Quantidade de derrotas do jogador
 */
function exibirResultadoRankeadas(vitorias, derrotas) {
    const resultado = calcularNivelRankeadas(vitorias, derrotas);
    const mensagem = `O Herói tem de saldo de ${resultado.saldoVitorias} está no nível de ${resultado.nivel}`;
    
    console.log(mensagem);
    return mensagem;
}

// Exemplos de uso
console.log("=== Calculadora de Partidas Rankeadas ===\n");

// Exemplo 1: Ferro (< 10 vitórias)
exibirResultadoRankeadas(5, 3);

// Exemplo 2: Bronze (11-20 vitórias)
exibirResultadoRankeadas(15, 5);

// Exemplo 3: Prata (21-50 vitórias)
exibirResultadoRankeadas(35, 10);

// Exemplo 4: Ouro (51-80 vitórias)
exibirResultadoRankeadas(65, 20);

// Exemplo 5: Diamante (81-90 vitórias)
exibirResultadoRankeadas(85, 25);

// Exemplo 6: Lendário (91-100 vitórias)
exibirResultadoRankeadas(95, 30);

// Exemplo 7: Imortal (>= 101 vitórias)
exibirResultadoRankeadas(120, 35);
