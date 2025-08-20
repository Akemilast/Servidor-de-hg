#!/bin/bash

# Script de inicialização do Servidor Minecraft HG 1.7.10/1.8
# Para Linux/Mac

echo "=================================="
echo "  SERVIDOR MINECRAFT HG 1.7.10/1.8"
echo "=================================="
echo ""
echo "Configurações:"
echo "- Porta: 25565"
echo "- Max Players: 50"
echo "- RAM: 4GB"
echo "- Versão: 1.7.10/1.8"
echo ""
echo "Iniciando servidor..."
echo ""

# Verificar se Java está instalado
if ! command -v java &> /dev/null; then
    echo "ERRO: Java não encontrado!"
    echo "Instale Java 8 para continuar."
    exit 1
fi

# Verificar se o arquivo JAR existe
if [ ! -f "spigot-1.7.10.jar" ]; then
    echo "ERRO: spigot-1.7.10.jar não encontrado!"
    echo "Baixe o arquivo Spigot 1.7.10 e coloque na pasta do servidor."
    exit 1
fi

# Criar pasta de backup se não existir
mkdir -p backups

# Fazer backup automático
echo "Criando backup..."
tar -czf "backups/backup-$(date +%Y%m%d-%H%M%S).tar.gz" world/ plugins/ *.yml *.properties 2>/dev/null
echo "Backup criado com sucesso!"
echo ""

# Iniciar servidor
java -Xmx4G -Xms2G -XX:+UseG1GC -XX:+UnlockExperimentalVMOptions -XX:MaxGCPauseMillis=100 -XX:+DisableExplicitGC -XX:TargetSurvivorRatio=90 -XX:G1NewSizePercent=50 -XX:G1MaxNewSizePercent=80 -XX:G1MixedGCLiveThresholdPercent=35 -XX:+AlwaysPreTouch -XX:+ParallelRefProcEnabled -Dusing.aikars.flags=mcflags.emc.gs -jar spigot-1.7.10.jar nogui

echo ""
echo "Servidor parado."
echo "Pressione Enter para sair..."
read
