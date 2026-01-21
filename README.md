# 🏆 Calculadora de Partidas Rankeadas

Este projeto implementa uma calculadora que determina o nível de um jogador baseado em suas vitórias e derrotas em partidas ranqueadas.

## 📋 Funcionalidades

- Calcula o saldo de vitórias (vitórias - derrotas)
- Determina o nível do jogador baseado na quantidade de vitórias
- Interface web interativa para teste

## 🎮 Níveis do Ranking

- **Ferro**: Menos de 10 vitórias
- **Bronze**: Entre 11 e 20 vitórias
- **Prata**: Entre 21 e 50 vitórias
- **Ouro**: Entre 51 e 80 vitórias
- **Diamante**: Entre 81 e 90 vitórias
- **Lendário**: Entre 91 e 100 vitórias
- **Imortal**: 101 ou mais vitórias

## 🚀 Como usar

### Opção 1: Via Console (Node.js)

```bash
node calculadora-rankeadas.js
```

### Opção 2: Via Navegador

1. Abra o arquivo `index.html` no seu navegador
2. Digite a quantidade de vitórias e derrotas
3. Clique em "Calcular Nível"

### Opção 3: Usando a função diretamente

```javascript
// Importar a função (se usando módulos)
// const { calcularNivelRankeadas } = require('./calculadora-rankeadas.js');

// Exemplo de uso
const resultado = calcularNivelRankeadas(95, 30);
console.log(`Saldo: ${resultado.saldoVitorias}, Nível: ${resultado.nivel}`);

// Ou usar a função de exibição
exibirResultadoRankeadas(95, 30);
```

## 📝 Exemplo de Saída

```text
O Herói tem de saldo de 65 está no nível de Lendário
```

## 🛠️ Tecnologias Utilizadas

- JavaScript (ES6+)
- HTML5
- CSS3

## 📦 Estrutura do Projeto

```text
Calculador-Partidas-Rankeadas/
│
├── calculadora-rankeadas.js  # Função principal da calculadora
├── index.html                # Interface web
├── README.md                 # Documentação
└── .gitignore                # Arquivos ignorados pelo Git
```

## 🔗 Links e Recursos do Projeto

### 📚 Documentação e Referências

- **JavaScript MDN**: [https://developer.mozilla.org/pt-BR/docs/Web/JavaScript](https://developer.mozilla.org/pt-BR/docs/Web/JavaScript)
- **HTML5 Reference**: [https://developer.mozilla.org/pt-BR/docs/Web/HTML](https://developer.mozilla.org/pt-BR/docs/Web/HTML)
- **CSS3 Reference**: [https://developer.mozilla.org/pt-BR/docs/Web/CSS](https://developer.mozilla.org/pt-BR/docs/Web/CSS)

### 🎨 Design e UI

- **Interface Web**: Interface criada do zero com CSS moderno e responsivo
- **Cores**: Gradiente roxo/azul para um visual moderno
- **Responsividade**: Layout adaptável para diferentes tamanhos de tela

### 💾 Banco de Dados

- **Não requer banco de dados**: Este projeto é uma calculadora simples que funciona apenas com JavaScript puro, sem necessidade de armazenamento persistente.

### 🎯 Recursos Externos

Este projeto não utiliza recursos externos como:

- APIs externas
- Bibliotecas JavaScript (jQuery, React, etc.)
- Frameworks CSS (Bootstrap, Tailwind, etc.)
- Banco de dados
- Templates do Figma

O projeto foi desenvolvido com **JavaScript vanilla**, **HTML5** e **CSS3 puro** para manter a simplicidade e demonstrar os conceitos fundamentais.

### 📝 Arquivos de Configuração

- **.gitignore**: Configurado para ignorar arquivos do sistema e temporários

## ✅ Requisitos Atendidos

- ✅ Variáveis
- ✅ Operadores
- ✅ Laços de repetição (usado nos exemplos)
- ✅ Estruturas de decisões (if/else)
- ✅ Funções

## 🧪 Testes

Para testar o projeto, você pode:

1. **Teste via Console**: Execute `node calculadora-rankeadas.js` para ver exemplos de todos os níveis
2. **Teste via Interface**: Abra `index.html` no navegador e teste diferentes valores
3. **Teste Manual**: Use a função `calcularNivelRankeadas()` diretamente no console do navegador

## 📄 Licença

Este projeto foi criado como parte de um desafio de programação.
