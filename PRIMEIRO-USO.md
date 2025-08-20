# GUIA DE PRIMEIRO USO - SERVIDOR MINECRAFT HG

## 🚀 PASSO A PASSO PARA CONFIGURAR SEU SERVIDOR

### 1. BAIXAR ARQUIVOS NECESSÁRIOS

Antes de iniciar, você precisa baixar os seguintes arquivos:

#### Arquivo do Servidor:
- **Spigot 1.7.10**: Baixe de BuildTools ou site confiável
- Renomeie para: `spigot-1.7.10.jar`
- Coloque na pasta raiz do servidor

#### Plugins Obrigatórios:
Baixe e coloque na pasta `plugins/`:
- LuckPerms-Bukkit-5.4.102.jar
- Essentials-2.x-SNAPSHOT.jar
- EssentialsSpawn-2.x-SNAPSHOT.jar
- EssentialsChat-2.x-SNAPSHOT.jar
- WorldGuard-legacy-6.2.jar
- WorldEdit-bukkit-6.1.5.jar
- Vault.jar
- HungerGames.jar (específico para 1.7.10)

### 2. ESTRUTURA DE PASTAS

Sua pasta deve ficar assim:
```
Servidor/
├── spigot-1.7.10.jar          ← Arquivo do servidor
├── start.bat                  ← Script Windows
├── start.sh                   ← Script Linux/Mac
├── server.properties          ← Configurações principais
├── bukkit.yml                 ← Configurações Bukkit
├── spigot.yml                 ← Configurações Spigot
├── eula.txt                   ← Acordo da Mojang
├── README.md                  ← Documentação
├── plugins/                   ← Pasta dos plugins
│   ├── [arquivos .jar]
│   └── [pastas de config]
└── world/                     ← Mundo (criado automaticamente)
```

### 3. PRIMEIRO INÍCIO

#### No Windows:
1. Clique duas vezes em `start.bat`
2. Aguarde o servidor inicializar completamente
3. Digite `stop` no console para parar

#### No Linux/Mac:
1. Abra terminal na pasta do servidor
2. Execute: `chmod +x start.sh`
3. Execute: `./start.sh`
4. Digite `stop` no console para parar

### 4. CONFIGURAR PERMISSÕES

Após o primeiro início, execute no console:

```bash
# Carregar permissões básicas
lp group default permission set hungergames.join true
lp group default permission set hungergames.leave true
lp group default permission set hungergames.stats true
lp group default permission set essentials.spawn true

# Criar grupo Admin
lp creategroup admin
lp group admin permission set * true
lp group admin meta addprefix 1000 "&4[ADMIN] "

# Criar grupo Mod  
lp creategroup mod
lp group mod permission set essentials.* true
lp group mod permission set hungergames.admin true
lp group mod meta addprefix 900 "&6[MOD] "

# Criar grupo VIP
lp creategroup vip
lp group vip permission set essentials.fly true
lp group vip permission set essentials.feed true
lp group vip meta addprefix 800 "&a[VIP] "

# Criar grupo YouTuber
lp creategroup youtuber
lp group youtuber permission set essentials.fly true
lp group youtuber permission set essentials.gamemode true
lp group youtuber meta addprefix 850 "&5[YT] "
```

### 5. DAR TAGS AOS JOGADORES

Para dar permissões aos jogadores:

```bash
# Dar tag Admin
lp user SeuNome group add admin

# Dar tag Mod
lp user NomeMod group add mod

# Dar tag VIP
lp user NomeVIP group add vip

# Dar tag YouTuber
lp user NomeYT group add youtuber
```

### 6. CONFIGURAR ARENA HG

1. Entre no servidor como Admin
2. Crie um mundo para a arena: `/mv create hg_arena normal`
3. Configure spawn points: `/hg setspawn 1`, `/hg setspawn 2`, etc.
4. Configure área de jogo: `/hg setborder 500`
5. Configure baús com loot
6. Teste o sistema: `/hg start`

### 7. COMANDOS IMPORTANTES

#### Para Admins:
- `/lp user <nome> group add <grupo>` - Dar tag
- `/hg start` - Iniciar Hunger Games
- `/hg stop` - Parar jogo
- `/spawn` - Ir para spawn
- `/gamemode 1` - Modo criativo

#### Para Jogadores:
- `/hg join` - Entrar no HG
- `/hg leave` - Sair do HG
- `/hg stats` - Ver estatísticas
- `/spawn` - Voltar ao spawn

### 8. SOLUÇÃO DE PROBLEMAS

#### Servidor não inicia:
- Verifique se Java 8 está instalado
- Confirme que `eula=true` em eula.txt
- Verifique se spigot-1.7.10.jar está na pasta correta

#### Plugins não carregam:
- Verifique versões dos plugins (devem ser para 1.7.10/1.8)
- Veja logs em `logs/latest.log`
- Confirme dependências (Vault, WorldEdit, etc.)

#### Permissões não funcionam:
- Execute comandos do arquivo `setup-permissions.txt`
- Verifique se LuckPerms carregou corretamente
- Use `/lp info` para verificar status

#### HG não funciona:
- Configure spawn points da arena
- Verifique se mundo da arena existe
- Configure bordas e área de jogo
- Teste com `/hg debug`

### 9. MANUTENÇÃO

#### Backup Regular:
- Pare o servidor: `stop`
- Copie pastas `world/`, `plugins/`, arquivos `.yml`
- Use script automático do `start.sh` (Linux/Mac)

#### Atualizações:
- Sempre faça backup antes
- Teste em servidor de desenvolvimento
- Leia changelog dos plugins

#### Monitoramento:
- Verifique logs regularmente
- Use `/tps` para performance
- Monitor uso de RAM

### 10. SUPORTE

#### Logs Importantes:
- `logs/latest.log` - Log principal
- `plugins/LuckPerms/` - Logs de permissões
- `plugins/HungerGames/` - Logs do HG

#### Comunidade:
- Fóruns do Spigot
- Discord de desenvolvedores
- GitHub dos plugins

---

## ✅ CHECKLIST FINAL

Antes de abrir o servidor para jogadores:

- [ ] Servidor inicia sem erros
- [ ] Todos os plugins carregam
- [ ] Permissões funcionam corretamente
- [ ] Arena HG está configurada
- [ ] Spawn está definido
- [ ] Proteções estão ativas
- [ ] Chat formatado está funcionando
- [ ] Comandos básicos testados
- [ ] Backup configurado

## 🎮 BOM JOGO!

Seu servidor Minecraft HG 1.7.10/1.8 está pronto!
Para dúvidas, consulte os arquivos de documentação incluídos.
