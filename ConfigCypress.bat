@echo off
REM ===============================
REM Script para configurar Cypress para todos os usuários
REM ===============================

REM ==== Pastas fixas sem espaço ====
if not exist C:\CypressCache mkdir C:\CypressCache
if not exist C:\Temp mkdir C:\Temp

REM ==== Define variáveis de ambiente permanentes para todos os usuários ====
REM /M define para o sistema inteiro
setx TEMP C:\Temp /M
setx TMP C:\Temp /M
setx CYPRESS_CACHE_FOLDER C:\CypressCache /M

REM ==== Instala o Cypress globalmente (se não estiver instalado) ====
echo Instalando Cypress globalmente...
npm install -g cypress

echo ============================
echo Configuração finalizada!
echo O computador será reiniciado agora para aplicar as variáveis.
echo ============================
pause

REM ==== Reinicia o computador ====
shutdown /r /t 0
