# 📚 Guia de Git e GitHub

Este guia contém instruções para gerenciar o repositório e fazer deploy no GitHub.

## 🚀 Comandos Git Básicos

### Status do Repositório

```bash
git status
```

### Adicionar Arquivos

```bash
# Adicionar todos os arquivos
git add .

# Adicionar arquivo específico
git add nome-do-arquivo.js
```

### Fazer Commit

```bash
git commit -m "Descrição das alterações"
```

### Ver Histórico de Commits

```bash
git log
```

## 🔗 Conectar ao GitHub

### 1. Criar Repositório no GitHub

1. Acesse [https://github.com](https://github.com)
2. Clique em **"New repository"** (ou **"Novo repositório"**)
3. Preencha:
   - **Nome**: `Calculador-Partidas-Rankeadas`
   - **Descrição**: `Calculadora que determina o nível de um jogador baseado em vitórias e derrotas`
   - **Visibilidade**: Público ou Privado (sua escolha)
   - **NÃO** marque "Initialize with README" (já temos um)
4. Clique em **"Create repository"**

### 2. Conectar Repositório Local ao GitHub

Após criar o repositório no GitHub, você receberá uma URL. Use uma das opções abaixo:

#### Opção A: HTTPS (Recomendado para iniciantes)

```bash
git remote add origin https://github.com/SEU-USUARIO/Calculador-Partidas-Rankeadas.git
git branch -M main
git push -u origin main
```

#### Opção B: SSH (Se você já configurou chaves SSH)

```bash
git remote add origin git@github.com:SEU-USUARIO/Calculador-Partidas-Rankeadas.git
git branch -M main
git push -u origin main
```

**Substitua `SEU-USUARIO` pelo seu nome de usuário do GitHub!**

### 3. Autenticação

Se usar HTTPS, o GitHub pode pedir autenticação:
- **Token de acesso pessoal**: Crie em Settings > Developer settings > Personal access tokens
- Ou use o **GitHub CLI** (`gh auth login`)

## 📤 Enviar Alterações Futuras

Após fazer alterações nos arquivos:

```bash
# 1. Ver o que mudou
git status

# 2. Adicionar arquivos alterados
git add .

# 3. Fazer commit
git commit -m "Descrição das alterações"

# 4. Enviar para o GitHub
git push
```

## 📥 Atualizar do GitHub

Se você fizer alterações no GitHub ou em outro computador:

```bash
git pull
```

## 🌐 Deploy no GitHub Pages

Para hospedar o projeto gratuitamente:

1. No repositório do GitHub, vá em **Settings**
2. No menu lateral, clique em **Pages**
3. Em **Source**, selecione:
   - **Branch**: `main`
   - **Folder**: `/ (root)`
4. Clique em **Save**
5. Aguarde alguns minutos
6. Seu site estará disponível em:
   ```
   https://SEU-USUARIO.github.io/Calculador-Partidas-Rankeadas/
   ```

## 📋 Checklist para Entrega

- [x] Repositório Git inicializado
- [x] Todos os arquivos adicionados
- [x] Commit inicial realizado
- [ ] Repositório criado no GitHub
- [ ] Repositório local conectado ao GitHub
- [ ] Código enviado para o GitHub (`git push`)
- [ ] README.md atualizado e completo
- [ ] Projeto testado e funcionando
- [ ] (Opcional) Deploy no GitHub Pages

## 🔧 Solução de Problemas

### Erro: "remote origin already exists"

```bash
git remote remove origin
git remote add origin URL_DO_SEU_REPOSITORIO
```

### Erro: "failed to push some refs"

```bash
git pull origin main --allow-unrelated-histories
git push
```

### Verificar Remote Configurado

```bash
git remote -v
```

### Alterar URL do Remote

```bash
git remote set-url origin NOVA_URL
```

## 📚 Recursos Adicionais

- **Documentação Git**: [https://git-scm.com/doc](https://git-scm.com/doc)
- **GitHub Guides**: [https://guides.github.com](https://guides.github.com)
- **GitHub Docs**: [https://docs.github.com](https://docs.github.com)

## 💡 Dicas

1. **Commits frequentes**: Faça commits pequenos e frequentes
2. **Mensagens claras**: Use mensagens de commit descritivas
3. **Branch main**: Mantenha a branch `main` sempre funcional
4. **README**: Mantenha o README sempre atualizado
5. **.gitignore**: Use para ignorar arquivos desnecessários
