# 💡 Exemplos de Uso

Este arquivo contém exemplos práticos de como usar a Calculadora de Partidas Rankeadas.

## 📋 Exemplos Básicos

### Exemplo 1: Jogador Iniciante (Ferro)

```javascript
const resultado = calcularNivelRankeadas(5, 3);
console.log(resultado);
// Output: { saldoVitorias: 2, nivel: 'Ferro' }

exibirResultadoRankeadas(5, 3);
// Output: "O Herói tem de saldo de 2 está no nível de Ferro"
```

### Exemplo 2: Jogador Intermediário (Bronze)

```javascript
const resultado = calcularNivelRankeadas(15, 5);
console.log(resultado);
// Output: { saldoVitorias: 10, nivel: 'Bronze' }
```

### Exemplo 3: Jogador Avançado (Prata)

```javascript
const resultado = calcularNivelRankeadas(35, 10);
console.log(resultado);
// Output: { saldoVitorias: 25, nivel: 'Prata' }
```

### Exemplo 4: Jogador Experiente (Ouro)

```javascript
const resultado = calcularNivelRankeadas(65, 20);
console.log(resultado);
// Output: { saldoVitorias: 45, nivel: 'Ouro' }
```

### Exemplo 5: Jogador Elite (Diamante)

```javascript
const resultado = calcularNivelRankeadas(85, 25);
console.log(resultado);
// Output: { saldoVitorias: 60, nivel: 'Diamante' }
```

### Exemplo 6: Jogador Lendário

```javascript
const resultado = calcularNivelRankeadas(95, 30);
console.log(resultado);
// Output: { saldoVitorias: 65, nivel: 'Lendário' }
```

### Exemplo 7: Jogador Imortal

```javascript
const resultado = calcularNivelRankeadas(120, 35);
console.log(resultado);
// Output: { saldoVitorias: 85, nivel: 'Imortal' }
```

## 🔄 Exemplos com Laços de Repetição

### Simular Progressão de um Jogador

```javascript
// Simula a progressão de um jogador ao longo do tempo
let vitorias = 0;
let derrotas = 0;

for (let partida = 1; partida <= 20; partida++) {
    // Simula vitória ou derrota (50% de chance)
    if (Math.random() > 0.5) {
        vitorias++;
    } else {
        derrotas++;
    }
    
    const resultado = calcularNivelRankeadas(vitorias, derrotas);
    console.log(`Partida ${partida}: ${resultado.nivel} (Saldo: ${resultado.saldoVitorias})`);
}
```

### Calcular Nível de Múltiplos Jogadores

```javascript
const jogadores = [
    { nome: "Jogador 1", vitorias: 5, derrotas: 3 },
    { nome: "Jogador 2", vitorias: 15, derrotas: 5 },
    { nome: "Jogador 3", vitorias: 35, derrotas: 10 },
    { nome: "Jogador 4", vitorias: 65, derrotas: 20 },
    { nome: "Jogador 5", vitorias: 95, derrotas: 30 }
];

jogadores.forEach(jogador => {
    const resultado = calcularNivelRankeadas(jogador.vitorias, jogador.derrotas);
    console.log(`${jogador.nome}: ${resultado.nivel} (Saldo: ${resultado.saldoVitorias})`);
});
```

## 🌐 Exemplos com HTML/JavaScript

### Uso no Navegador (Console)

```javascript
// Abra o console do navegador (F12) e execute:

// Exemplo simples
const resultado = calcularNivelRankeadas(50, 15);
alert(`Nível: ${resultado.nivel}, Saldo: ${resultado.saldoVitorias}`);

// Exemplo com formatação
exibirResultadoRankeadas(75, 20);
```

### Integração com Formulário HTML

```html
<!DOCTYPE html>
<html>
<head>
    <title>Exemplo de Uso</title>
</head>
<body>
    <input type="number" id="vitorias" placeholder="Vitórias">
    <input type="number" id="derrotas" placeholder="Derrotas">
    <button onclick="calcular()">Calcular</button>
    <div id="resultado"></div>

    <script src="calculadora-rankeadas.js"></script>
    <script>
        function calcular() {
            const vitorias = parseInt(document.getElementById('vitorias').value);
            const derrotas = parseInt(document.getElementById('derrotas').value);
            
            const resultado = calcularNivelRankeadas(vitorias, derrotas);
            document.getElementById('resultado').innerHTML = 
                `O Herói tem de saldo de ${resultado.saldoVitorias} está no nível de ${resultado.nivel}`;
        }
    </script>
</body>
</html>
```

## ⚠️ Tratamento de Erros

### Validação de Entrada

```javascript
try {
    const resultado = calcularNivelRankeadas("10", "5"); // Erro: strings
} catch (error) {
    console.error("Erro:", error.message);
    // Output: "Erro: Vitórias e derrotas devem ser números"
}

try {
    const resultado = calcularNivelRankeadas(-5, 3); // Erro: valor negativo
} catch (error) {
    console.error("Erro:", error.message);
    // Output: "Erro: Vitórias e derrotas não podem ser negativas"
}
```

## 📊 Casos de Borda

### Saldo Negativo

```javascript
// Jogador com mais derrotas que vitórias
const resultado = calcularNivelRankeadas(5, 10);
console.log(resultado);
// Output: { saldoVitorias: -5, nivel: 'Ferro' }
// Nota: O nível é baseado apenas nas vitórias, não no saldo
```

### Exatamente no Limite de um Nível

```javascript
// Exatamente 10 vitórias (limite entre Ferro e Bronze)
const resultado = calcularNivelRankeadas(10, 2);
console.log(resultado);
// Output: { saldoVitorias: 8, nivel: 'Ferro' }

// Exatamente 11 vitórias (início do Bronze)
const resultado2 = calcularNivelRankeadas(11, 2);
console.log(resultado2);
// Output: { saldoVitorias: 9, nivel: 'Bronze' }
```

### Zero Vitórias

```javascript
const resultado = calcularNivelRankeadas(0, 5);
console.log(resultado);
// Output: { saldoVitorias: -5, nivel: 'Ferro' }
```

## 🎯 Casos de Uso Práticos

### Sistema de Ranking de Jogadores

```javascript
class SistemaRanking {
    constructor() {
        this.jogadores = [];
    }
    
    adicionarJogador(nome, vitorias, derrotas) {
        const resultado = calcularNivelRankeadas(vitorias, derrotas);
        this.jogadores.push({
            nome,
            vitorias,
            derrotas,
            saldo: resultado.saldoVitorias,
            nivel: resultado.nivel
        });
    }
    
    listarRanking() {
        return this.jogadores.sort((a, b) => b.saldo - a.saldo);
    }
}

// Uso
const sistema = new SistemaRanking();
sistema.adicionarJogador("Alice", 95, 30);
sistema.adicionarJogador("Bob", 50, 20);
sistema.adicionarJogador("Charlie", 15, 5);

console.log(sistema.listarRanking());
```
