@echo off
title Servidor Minecraft HG 1.7.10/1.8
echo Iniciando servidor Minecraft HG...
echo.
echo Configuracoes:
echo - Porta: 25565
echo - Max Players: 50
echo - Versao: 1.7.10/1.8
echo.
echo Pressione qualquer tecla para iniciar...
pause >nul

java -Xmx4G -Xms2G -jar spigot-1.8.8.jar nogui

echo.
echo Servidor parado. Pressione qualquer tecla para sair...
pause >nul
