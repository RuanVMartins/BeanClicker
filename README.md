# 🐾 BeanClicker — Capitalism at its finest

Idle/clicker satírico feito em **Godot 4.7** sobre trabalho precarizado, especulação e vício em apostas, estrelando gatos.
Projeto da disciplina **PAC (Projeto de Aprendizagem Colaborativa)**. A gestão de configuração do repositório segue o [Plano de Gerenciamento de Configuração (PGC)](docs/PGC_BeanClicker.md).

**Equipe:** Abner, Athos, Lucas Scheibe, Raoni, Ruan Vitor e Vitor Kill.

![Tela principal](docs/screenshots/screenshot_main.png)

---

## Estrutura do repositório

```
BeanClicker/
├── game/                  # Projeto Godot (abra o project.godot daqui)
│   ├── project.godot      # configuração do projeto e versão da engine (4.7)
│   ├── Main.tscn, main.gd # cena principal (HUD, Grande Bean, toasts)
│   ├── GameManager.gd     # autoload: economia, Falência, cassino, autosave
│   ├── Meowzos.gd         # autoload: empréstimos e falas do Jeff Meowzos
│   ├── Fishing.gd         # autoload: pescaria (raridades, varas, cesta, cotação)
│   ├── SaveSystem.gd      # save JSON versionado (v3)
│   ├── casino/            # um script por mini-jogo (herdam CasinoGame)
│   ├── data/              # GameData.gd: números de balanceamento e textos
│   ├── ui/                # painéis de interface e tema visual (UIKit)
│   ├── tests/             # testes automatizados (rodam no CI)
│   └── images/, *.mp3     # sprites e sons
├── docs/
│   ├── PGC_BeanClicker.md # Plano de Gerenciamento de Configuração
│   ├── GDD_BeanClicker.md # Game Design Document (versão editável)
│   ├── GDD_BeanClicker.pdf
│   └── screenshots/       # capturas das telas
├── .github/               # workflows (CI/CD/Rollback), templates de PR e Issue, CODEOWNERS
├── .gitignore
└── .gitattributes
```

## Como executar

**Requisito:** [Godot Engine 4.7](https://godotengine.org/download) (versão fixada em `game/project.godot`).

1. Clone o repositório:
   ```bash
   git clone https://github.com/RuanVMartins/BeanClicker.git
   ```
2. Abra o Godot 4.7 → **Importar** → selecione `game/project.godot`.
3. Pressione **F5** para rodar.

Para gerar o executável: **Projeto → Exportar → Windows Desktop**. Os builds (`.exe`/`.pck`) **não** são versionados: eles são publicados em *Releases*.

O save fica em `%APPDATA%\Godot\app_userdata\BeanClicker\beanclicker_save.json` (apague para recomeçar).

## Como testar

Os testes automatizados ficam em `game/tests/` e rodam sem abrir a janela do jogo:

```bash
godot --headless --path game --script res://tests/run_tests.gd
```

O que não dá para automatizar continua manual: rodar o jogo (F5), passar pela loja, cassino, crédito e Falência, olhar o painel **Output** e fechar/reabrir para conferir o autosave.

No GitHub Actions, o **CI** roda os testes e um build de teste em todo PR; o **CD** calcula a versão (SemVer), passa por `staging` e, com a aprovação em `production`, publica a Release; o **Rollback** volta a versão oficial para uma Release anterior. Detalhes nas seções 5 e 6 do [PGC](docs/PGC_BeanClicker.md).

## Como contribuir

1. Abra uma **Issue** (templates de Funcionalidade ou Defeito).
2. Crie uma branch `feature/<issue>-<descricao>` (ou `fix/...`).
3. Faça commits no padrão **Conventional Commits** (`feat(casino): adiciona roleta`).
4. Abra um **Pull Request** para a `main`. A `main` é protegida: só recebe mudanças por PR com **CI verde** e **1 aprovação** do par de revisão (merge por *squash*).

## Controles

O jogo abre num menu principal (Jogar/Continuar, Novo jogo, Opções com volume de música e efeitos e tela cheia, Créditos, Sair). Clique no Grande Bean para produzir moedas e compre estruturas na loja à direita. Num jogo novo, o Jeff Meowzos guia você por um tutorial (dá para pular e rever no Relatório). **ESC** fecha a janela aberta; sem janela aberta, abre o menu como pausa (a economia para). As estruturas no cenário podem ser arrastadas.

## Documentação

- [PGC — Plano de Gerenciamento de Configuração](docs/PGC_BeanClicker.md)
- [GDD — Game Design Document](docs/GDD_BeanClicker.md)
