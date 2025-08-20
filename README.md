# Servidor Minecraft HG 1.7.10/1.8

## Descrição
Servidor de Minecraft Hunger Games completo para versões 1.7.10 e 1.8 com sistema de permissões e proteções.

## Características
- **Versões suportadas**: 1.7.10 e 1.8
- **Modalidade**: Hunger Games (HG)
- **Máximo de jogadores**: 50
- **Sistema de permissões**: LuckPerms
- **Proteção contra grief**: WorldGuard, LWC, Lockette
- **Anti-hack**: Proteção contra cheats
- **Chat personalizado**: Com ranks coloridos

## Grupos de Permissão
- **Admin**: Acesso total ao servidor
- **Mod**: Moderação e comandos básicos
- **VIP**: Benefícios especiais
- **YouTuber**: Permissões para criadores de conteúdo
- **Player**: Jogador padrão

## Comandos Principais

### Comandos de Permissão (/tag)
- `/lp user <player> group add <grupo>` - Adicionar jogador ao grupo
- `/lp user <player> group remove <grupo>` - Remover jogador do grupo
- `/lp group <grupo> permission set <permissão> true` - Dar permissão ao grupo

### Comandos HG
- `/hg join` - Entrar no jogo
- `/hg leave` - Sair do jogo
- `/hg start` - Iniciar jogo (staff)
- `/hg stop` - Parar jogo (staff)
- `/hg stats` - Ver estatísticas

### Comandos Essenciais
- `/spawn` - Ir para o spawn
- `/tpa <player>` - Pedir teleporte
- `/home` - Ir para casa
- `/kit` - Usar kits disponíveis

## Instalação

1. **Baixe os arquivos JAR necessários**:
   - spigot-1.7.10.jar
   - LuckPerms.jar
   - Essentials.jar
   - WorldGuard.jar
   - HungerGames.jar

2. **Coloque os JARs nas pastas corretas**:
   - `spigot-1.7.10.jar` na raiz do servidor
   - Outros JARs na pasta `plugins/`

3. **Execute o servidor**:
   ```bash
   # Windows
   start.bat
   
   # Linux/Mac
   java -Xmx4G -Xms2G -jar spigot-1.7.10.jar nogui
   ```

## Configuração

### Primeiros Passos
1. Inicie o servidor pela primeira vez
2. Aceite o EULA editando `eula.txt`
3. Configure as permissões:
   ```
   /lp group admin permission set * true
   /lp group mod permission set hungergames.* true
   /lp group vip permission set essentials.fly true
   ```

### Configurar Arena HG
1. Crie um mundo para a arena
2. Configure spawn points
3. Adicione baús com loot
4. Defina bordas do mundo

## Plugins Incluídos

- **LuckPerms**: Sistema de permissões
- **Essentials**: Comandos básicos
- **WorldGuard**: Proteção de áreas
- **HungerGames**: Sistema de HG
- **Vault**: Economia
- **CoreProtect**: Log de ações
- **AntiCheat**: Proteção contra hacks
- **ChatControl**: Formatação do chat

## Suporte
Para suporte técnico ou dúvidas, verifique:
- Logs do servidor em `logs/`
- Configurações dos plugins em `plugins/`
- Console do servidor para erros

## Licença
Este servidor é fornecido como está, sem garantias.
