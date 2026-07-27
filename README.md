# 🎭 [Vg]-Animations (Animações)

> Sistema de animações avançado para **MTA:SA** (Multi Theft Auto: San Andreas)  
> Desenvolvido por **VgZinhoOo Store**

[![MTA:SA](https://img.shields.io/badge/MTA:SA-1.6+-blue.svg)](https://mtasa.com)
[![Discord](https://img.shields.io/badge/Discord-Entrar-7289DA.svg)](https://discord.gg/NjeRXA475g)

---

## 📋 Índice

- [Sobre](#-sobre)
- [Instalação](#-instalação)
- [Como Usar](#-como-usar)
- [Configuração](#-configuração)
  - [Adicionar Animações Padrão](#adicionar-animações-padrão-do-gta)
  - [Adicionar Animações Customizadas](#adicionar-animações-customizadas-ifp)
  - [Criar Poses por Rotação de Ossos](#criar-poses-por-rotação-de-ossos)
  - [Adicionar Objetos nas Animações](#adicionar-objetos-nas-animações)
  - [Configurar Teclas de Atalho](#configurar-teclas-de-atalho)
- [Estrutura de Arquivos](#-estrutura-de-arquivos)
- [Comandos](#-comandos)
- [Créditos](#-créditos)

---

## 🎯 Sobre

Este resource permite adicionar **animações avançadas** ao seu servidor de MTA:SA, incluindo:

- ✅ Animações padrão do GTA:SA
- ✅ Animações customizadas (arquivos `.ifp`)
- ✅ Poses por **rotação de ossos** (Bones Rotation) — sem necessidade de animações prontas
- ✅ Objetos 3D anexados ao personagem durante animações
- ✅ Teclas de atalho configuráveis
- ✅ Sistema de interpolação suave para transições naturais

---

## 📦 Instalação

1. **Baixe** o resource e coloque na pasta `mods/deathmatch/resources/` do seu servidor
2. **Renomeie** a pasta para o nome desejado (ex: `VgZinhoOoAnims`)
3. **Verifique** se a estrutura de pastas está correta:

```
VgZinhoOoAnims/
├── meta.xml
├── VgZinhoOoEdit.lua      ← Configurações (EDITÁVEL)
├── VgZinhoOoC.lua         ← Cliente (NÃO EDITAR)
├── VgZinhoOoS.lua         ← Servidor (NÃO EDITAR)
├── ifps/                  ← Animações customizadas (.ifp)
│   ├── abdominal.ifp
│   ├── breakdance1.ifp
│   ├── breakdance2.ifp
│   ├── continencia.ifp
│   ├── flexao.ifp
│   ├── fortnite1.ifp
│   ├── fortnite2.ifp
│   ├── fortnite3.ifp
│   ├── newAnims.ifp
│   ├── render.ifp
│   └── sex.ifp
└── objs/                  ← Modelos 3D de objetos (.txd / .dff)
    ├── 367.txd
    ├── 367.dff
    ├── 1933.txd
    ├── 1933.dff
    ├── 1934.txd
    └── 1934.dff
```

4. **Inicie** o resource no servidor:
```
refresh
start VgZinhoOoAnims
```

---

## 🎮 Como Usar

### Comando Principal
```
/e <nome> <número>
```

| Comando | Descrição |
|---------|-----------|
| `/e dancar 1` | Ativa a 1ª animação de dançar |
| `/e fumar 2` | Ativa a 2ª animação de fumar |
| `/e sentar 1` | Ativa a animação de sentar |
| `/e meditar 1` | Ativa a pose de meditar |
| `/e` (sem args) | Cancela qualquer animação ativa |

### Teclas de Atalho (padrão)
| Tecla | Ação |
|-------|------|
| `F6` | Cancelar animação |
| `X` | Pose de rendido (mãos na cabeça) |

---

## ⚙️ Configuração

Toda a edição é feita no arquivo **`VgZinhoOoEdit.lua`**.

---

### Adicionar Animações Padrão do GTA

No bloco `Cfg["Animations"]`, adicione uma nova categoria ou número:

```lua
["sua_categoria"] = {
    {"GRUPO_ANIMACAO", "nome_animacao", tempo, loopavel, bloqueia_movimento, bloqueia_ataque},
    {"GRUPO_ANIMACAO", "nome_animacao2", -1, true, false, false},
},
```

**Parâmetros:**
| Posição | Nome | Tipo | Descrição |
|---------|------|------|-----------|
| 1 | `GRUPO` | string | Nome do grupo de animações do GTA (ex: `DANCING`, `GANGS`) |
| 2 | `ANIM` | string | Nome da animação dentro do grupo |
| 3 | `TEMPO` | int | Duração em ms. `-1` = infinito |
| 4 | `LOOP` | bool | `true` = repete a animação |
| 5 | `BLOQ_MOV` | bool | `true` = bloqueia movimento do player |
| 6 | `BLOQ_ATAQ` | bool | `true` = bloqueia ataques |

**Exemplo prático:**
```lua
["saudar"] = {
    {"GANGS", "hndshkfa", -1, true, false, false},    -- aperto de mão
    {"GANGS", "hndshkca", -1, true, false, false},    -- aperto de mão 2
},
```

Uso no jogo: `/e saudar 1` ou `/e saudar 2`

---

### Adicionar Animações Customizadas (IFP)

1. Coloque seu arquivo `.ifp` na pasta `ifps/`
2. Adicione o nome do arquivo (sem `.ifp`) em `Cfg["Ifp"]`:

```lua
Cfg["Ifp"] = {
    "abdominal",
    "breakdance1",
    "seu_novo_ifp",  -- ← ADICIONE AQUI
},
```

3. Use no bloco de animações:

```lua
["dancar"] = {
    -- ... outras animações
    {"seu_novo_ifp", "nome_da_anim_dentro_do_ifp", -1, true, false, false},
},
```

> 💡 **Dica:** Para descobrir o nome da animação dentro do `.ifp`, use o programa **IFP Editor** ou **Anim Manager**.

---

### Criar Poses por Rotação de Ossos

Este é o recurso mais avançado! Você pode criar poses **sem usar animações prontas**, apenas rotacionando os ossos do personagem.

**Estrutura:**
```lua
["nome_da_pose"] = {
    { ["Custom"] = {
        ["BonesRotation"] = {
            -- [ID_DO_OSSO] = {yaw, pitch, roll}
            [22] = {0, -60, 0},    -- Braço direito
            [32] = {0, -85, 10},   -- Braço esquerdo
        },
    }, }, 
},
```

**IDs dos Ossos Principais:**
| ID | Osso | Descrição |
|----|------|-----------|
| 1 | `BONE_ROOT` | Raiz do esqueleto |
| 3 | `BONE_PELVIS` | Pelve |
| 5 | `BONE_SPINE` | Coluna/Spine |
| 22 | `BONE_R_UPPERARM` | Braço direito (cima) |
| 23 | `BONE_R_FOREARM` | Antebraço direito |
| 24 | `BONE_R_HAND` | Mão direita |
| 25 | `BONE_R_FINGER` | Dedos direitos |
| 32 | `BONE_L_UPPERARM` | Braço esquerdo (cima) |
| 33 | `BONE_L_FOREARM` | Antebraço esquerdo |
| 34 | `BONE_L_HAND` | Mão esquerda |
| 41 | `BONE_R_THIGH` | Coxa direita |
| 42 | `BONE_R_KNEE` | Joelho direito |
| 43 | `BONE_R_ANKLE` | Tornozelo direito |
| 51 | `BONE_L_THIGH` | Coxa esquerda |
| 52 | `BONE_L_KNEE` | Joelho esquerdo |
| 53 | `BONE_L_ANKLE` | Tornozelo esquerdo |

**Valores de Rotação:**
- `yaw` = Rotação horizontal (esquerda/direita)
- `pitch` = Rotação vertical (cima/baixo)
- `roll` = Rotação lateral (inclinação)

> 💡 **Dica:** Use valores entre `-180` e `180`. Ajuste aos poucos para encontrar a pose ideal.

**Exemplo — Pose de "Cruzado":**
```lua
["cruzado"] = {
    { ["Custom"] = {
        ["BonesRotation"] = {
            [22] = {0, -110, -25},   -- Braço direito para frente
            [23] = {0, -100, 0},     -- Cotovelo direito dobrado
            [32] = {0, -110, 25},    -- Braço esquerdo para frente
            [33] = {0, -100, 0},     -- Cotovelo esquerdo dobrado
        },
    }, }, 
},
```

---

### Adicionar Objetos nas Animações

Você pode anexar objetos 3D ao personagem durante a animação!

**Estrutura:**
```lua
["beber"] = {
    { ["Custom"] = {
        ["BonesRotation"] = {
            [32] = {30, -20, 60},
            [33] = {0, -90, 0},
            [34] = {-90, 0, 0},
        },
        ["Object"] = {
            Model = 2218,           -- ID do modelo no GTA
            Offset = {
                34,                 -- ID do osso onde anexar
                0.07, 0.03, 0.05,   -- Posição X, Y, Z (relativo ao osso)
                0, -180, 0          -- Rotação RX, RY, RZ
            },
            Scale = 0.9,            -- Escala do objeto (opcional, padrão: 1.0)
        }
    }, }, 
},
```

**Parâmetros do Object:**
| Campo | Tipo | Descrição |
|-------|------|-----------|
| `Model` | int | ID do modelo do objeto no GTA:SA |
| `Offset[1]` | int | ID do osso onde o objeto será anexado |
| `Offset[2]` | float | Posição X |
| `Offset[3]` | float | Posição Y |
| `Offset[4]` | float | Posição Z |
| `Offset[5]` | float | Rotação X |
| `Offset[6]` | float | Rotação Y |
| `Offset[7]` | float | Rotação Z |
| `Scale` | float | *(Opcional)* Escala do objeto |

> ⚠️ **Importante:** O objeto precisa ter os arquivos `.txd` e `.dff` na pasta `objs/` e ser carregado no `VgZinhoOoC.lua` (veja a função `loadAllNecessaryToAnimations`).

**Exemplo — Adicionar um Celular:**
```lua
["celular"] = {
    { ["Custom"] = {
        ["BonesRotation"] = {
            [32] = {0, -90, 0},
            [33] = {0, -80, 0},
            [34] = {-90, 0, 0},
        },
        ["Object"] = {
            Model = 330,            -- ID do celular no GTA
            Offset = {34, 0.1, 0.02, 0.05, 0, 0, 0},
        }
    }, }, 
},
```

---

### Configurar Teclas de Atalho

No bloco `Cfg["AnimR"]`, defina as teclas rápidas:

```lua
Cfg["AnimR"] = {
    -- {"TECLA", "NOME_DA_ANIMACAO", "NÚMERO"}
    {"F6", "cancel", 10},       -- F6 cancela animação
    {"X", "rendido", 1},        -- X ativa pose de rendido
    {"F2", "dancar", 1},        -- F2 ativa dança 1
    {"F3", "fumar", 1},         -- F3 ativa fumar 1
},
```

> 📝 Use nomes de teclas válidos do MTA:SA. Consulte: https://wiki.multitheftauto.com/wiki/Key_names

---

## 📁 Estrutura de Arquivos

| Arquivo | Tipo | Função |
|---------|------|--------|
| `meta.xml` | Meta | Define scripts, arquivos e configurações do resource |
| `VgZinhoOoEdit.lua` | Shared | **CONFIGURAÇÕES** — Edite aqui para personalizar |
| `VgZinhoOoC.lua` | Client | Lógica do cliente (carrega IFPs, aplica animações, rotação de ossos) |
| `VgZinhoOoS.lua` | Server | Lógica do servidor (comandos, sincronização de objetos) |
| `ifps/*.ifp` | Arquivo | Animações customizadas |
| `objs/*.txd` | Arquivo | Texturas de objetos customizados |
| `objs/*.dff` | Arquivo | Modelos 3D de objetos customizados |

---

## ⌨️ Comandos

| Comando | Argumentos | Descrição |
|---------|------------|-----------|
| `/e` | `<nome> <número>` | Ativa uma animação/pose |
| `/e` | *(vazio)* | Cancela animação atual |

---

## 📝 Notas Importantes

1. **Não edite** `VgZinhoOoC.lua` e `VgZinhoOoS.lua` a menos que saiba programar em Lua/MTA
2. **Sempre** adicione novos IFPs tanto no `Cfg["Ifp"]` quanto na pasta `ifps/`
3. **Objetos customizados** precisam ser carregados no client (`loadAllNecessaryToAnimations`)
4. O sistema de **BonesRotation** usa interpolação suave (transição gradual) — não muda a pose instantaneamente
5. Para **cancelar** uma animação de ossos, basta ativar outra animação ou usar `/e` sem argumentos

---

## 🙏 Créditos

- **Desenvolvedor:** VgZinhoOo Store
- **Discord:** [discord.gg/NjeRXA475g](https://discord.gg/NjeRXA475g)
- **Documentação:** [docs.vgzinhostore.com](https://docs.vgzinhostore.com)

---

> ⭐ Se este resource te ajudou, considere deixar uma estrela no repositório!
