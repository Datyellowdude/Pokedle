@echo off
title PokeDle - Modo Online (1v1 e 1v1v1v1)
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo [ERRO] Node.js nao encontrado. Instale o Node.js para executar o jogo.
  pause
  exit /b 1
)

if not exist "node_modules" (
  echo Instalando dependencias pela primeira vez...
  call npm.cmd install
  if errorlevel 1 (
    echo [ERRO] Falha ao instalar dependencias.
    pause
    exit /b 1
  )
)

echo Iniciando Servidor WebSocket (porta 3001) + Vite (http://localhost:5173)...
echo Abra duas ou mais abas em http://localhost:5173 para testar 1v1 ou 1v1v1v1!
echo Pressione Ctrl+C para encerrar.
echo.
call npm.cmd run start:online

if errorlevel 1 (
  echo.
  echo [ERRO] O servidor foi encerrado com erro.
  pause
)
