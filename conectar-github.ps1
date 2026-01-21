# Script PowerShell para conectar o repositório local ao GitHub
# Execute este script APÓS criar o repositório no GitHub

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Conectar ao GitHub" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Solicitar o nome de usuário do GitHub
$usuario = Read-Host "Digite seu nome de usuário do GitHub"

if ([string]::IsNullOrWhiteSpace($usuario)) {
    Write-Host "Erro: Nome de usuário não pode estar vazio!" -ForegroundColor Red
    exit 1
}

# Nome do repositório
$repositorio = "Calculador-Partidas-Rankeadas"

# URL do repositório
$url = "https://github.com/$usuario/$repositorio.git"

Write-Host ""
Write-Host "Configurando remote origin..." -ForegroundColor Yellow
Write-Host "URL: $url" -ForegroundColor Gray

# Verificar se já existe um remote origin
$remoteExists = git remote get-url origin 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "Já existe um remote 'origin' configurado: $remoteExists" -ForegroundColor Yellow
    $resposta = Read-Host "Deseja substituir? (s/n)"
    if ($resposta -eq "s" -or $resposta -eq "S") {
        git remote remove origin
        Write-Host "Remote removido." -ForegroundColor Green
    } else {
        Write-Host "Operação cancelada." -ForegroundColor Yellow
        exit 0
    }
}

# Adicionar remote origin
git remote add origin $url

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Remote 'origin' configurado com sucesso!" -ForegroundColor Green
} else {
    Write-Host "Erro ao configurar remote. Verifique se o repositório já existe no GitHub." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Verificando branch atual..." -ForegroundColor Yellow
git branch -M main

Write-Host ""
Write-Host "Enviando código para o GitHub..." -ForegroundColor Yellow
Write-Host "Isso pode solicitar autenticação." -ForegroundColor Gray
Write-Host ""

# Tentar fazer push
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "  ✓ Sucesso!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Seu repositório está disponível em:" -ForegroundColor Cyan
    Write-Host "https://github.com/$usuario/$repositorio" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "Erro ao fazer push. Possíveis causas:" -ForegroundColor Red
    Write-Host "1. Repositório não foi criado no GitHub ainda" -ForegroundColor Yellow
    Write-Host "2. Problemas de autenticação" -ForegroundColor Yellow
    Write-Host "3. Repositório já existe com conteúdo diferente" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Soluções:" -ForegroundColor Cyan
    Write-Host "1. Crie o repositório em: https://github.com/new" -ForegroundColor White
    Write-Host "2. Configure autenticação: https://docs.github.com/pt/authentication" -ForegroundColor White
    Write-Host ""
}
