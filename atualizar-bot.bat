@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ==========================================
echo   Atualizando PokeIdle Bot...
echo ==========================================
echo.
git pull
if errorlevel 1 (
  echo.
  echo Erro ao baixar atualizacao. Verifique se o Git esta instalado e com internet.
  pause
  exit /b 1
)
echo.
if exist bot.pid (
  set /p OLDPID=<bot.pid
  if not "%OLDPID%"=="" (
    echo Encerrando processo antigo do bot (PID %OLDPID%)...
    taskkill /F /PID %OLDPID% >nul 2>&1
    timeout /t 1 /nobreak >nul
  )
)
schtasks /query /tn "PokeIdle Bot" >nul 2>&1
if not errorlevel 1 (
  echo Reiniciando tarefa em segundo plano "PokeIdle Bot"...
  schtasks /run /tn "PokeIdle Bot" >nul
  echo.
  echo Pronto! Bot atualizado e rodando.
  echo Painel: http://localhost:8787
  echo.
  pause
  exit /b 0
)
echo Iniciando o bot nesta janela (Painel: http://localhost:8787)...
echo.
node bot.mjs
pause
