# 🚀 Instruções para Criar Repositório no GitHub

## Passo a Passo Completo

### 📋 Passo 1: Criar Repositório no GitHub

1. **Acesse o GitHub**
   - Vá para: [https://github.com](https://github.com)
   - Faça login na sua conta (ou crie uma se não tiver)

2. **Criar Novo Repositório**
   - Clique no botão **"+"** no canto superior direito
   - Selecione **"New repository"** (ou **"Novo repositório"**)

3. **Preencher Informações**
   - **Repository name**: `Calculador-Partidas-Rankeadas`
   - **Description**: `Calculadora que determina o nível de um jogador baseado em vitórias e derrotas em partidas ranqueadas`
   - **Visibility**: 
     - ✅ **Public** (qualquer um pode ver)
     - ⚪ **Private** (apenas você pode ver)
   - ⚠️ **NÃO marque** nenhuma das opções:
     - ❌ Add a README file
     - ❌ Add .gitignore
     - ❌ Choose a license

4. **Criar Repositório**
   - Clique no botão verde **"Create repository"**

### 📤 Passo 2: Conectar Repositório Local ao GitHub

Você tem **3 opções**:

#### Opção A: Usar o Script Automático (Mais Fácil) ⭐

1. No PowerShell, execute:
   ```powershell
   .\conectar-github.ps1
   ```

2. Digite seu nome de usuário do GitHub quando solicitado

3. O script fará tudo automaticamente!

#### Opção B: Comandos Manuais

Execute os comandos abaixo no terminal (substitua `SEU-USUARIO` pelo seu nome de usuário):

```bash
git remote add origin https://github.com/SEU-USUARIO/Calculador-Partidas-Rankeadas.git
git branch -M main
git push -u origin main
```

#### Opção C: Usar SSH (Se você já configurou chaves SSH)

```bash
git remote add origin git@github.com:SEU-USUARIO/Calculador-Partidas-Rankeadas.git
git branch -M main
git push -u origin main
```

### 🔐 Passo 3: Autenticação

Quando executar `git push`, você pode precisar autenticar:

#### Método 1: Token de Acesso Pessoal (Recomendado)

1. Vá em: [https://github.com/settings/tokens](https://github.com/settings/tokens)
2. Clique em **"Generate new token"** > **"Generate new token (classic)"**
3. Dê um nome: `Calculador-Partidas-Rankeadas`
4. Selecione escopos:
   - ✅ `repo` (acesso completo aos repositórios)
5. Clique em **"Generate token"**
6. **Copie o token** (você só verá ele uma vez!)
7. Quando o Git pedir senha, use o **token** ao invés da senha

#### Método 2: GitHub CLI (Alternativa)

```bash
# Instalar GitHub CLI (se não tiver)
winget install GitHub.cli

# Autenticar
gh auth login

# Criar repositório e fazer push
gh repo create Calculador-Partidas-Rankeadas --public --source=. --remote=origin --push
```

### ✅ Passo 4: Verificar

Após o push bem-sucedido:

1. Acesse: `https://github.com/SEU-USUARIO/Calculador-Partidas-Rankeadas`
2. Verifique se todos os arquivos aparecem:
   - ✅ calculadora-rankeadas.js
   - ✅ index.html
   - ✅ README.md
   - ✅ RECURSOS.md
   - ✅ EXEMPLOS.md
   - ✅ GUIA_GIT.md
   - ✅ .gitignore

### 🌐 Passo 5: (Opcional) Deploy no GitHub Pages

Para hospedar o projeto gratuitamente:

1. No repositório do GitHub, vá em **Settings**
2. No menu lateral, clique em **Pages**
3. Em **Source**, selecione:
   - **Branch**: `main`
   - **Folder**: `/ (root)`
4. Clique em **Save**
5. Aguarde alguns minutos
6. Seu site estará em:
   ```
   https://SEU-USUARIO.github.io/Calculador-Partidas-Rankeadas/
   ```

## 🆘 Solução de Problemas

### Erro: "remote origin already exists"

```bash
git remote remove origin
git remote add origin https://github.com/SEU-USUARIO/Calculador-Partidas-Rankeadas.git
```

### Erro: "failed to push some refs"

```bash
git pull origin main --allow-unrelated-histories
git push
```

### Erro de Autenticação

- Use um **Personal Access Token** ao invés da senha
- Ou configure SSH: [https://docs.github.com/pt/authentication/connecting-to-github-with-ssh](https://docs.github.com/pt/authentication/connecting-to-github-with-ssh)

### Verificar Configuração

```bash
# Ver remote configurado
git remote -v

# Ver status
git status

# Ver commits
git log --oneline
```

## 📞 Precisa de Ajuda?

- **Documentação GitHub**: [https://docs.github.com/pt](https://docs.github.com/pt)
- **GitHub Guides**: [https://guides.github.com](https://guides.github.com)
- **Criar Token**: [https://github.com/settings/tokens](https://github.com/settings/tokens)
