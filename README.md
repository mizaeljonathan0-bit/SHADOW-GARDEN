# SHADOW GARDEN

Projeto modular em Luau com automação separada da interface visual.

## Estrutura

```text
SHADOW-GARDEN/
├── Animacoes/                 # Animações e transições
├── Config/                    # Cores e configurações visuais
├── Panels/
│   ├── Estrutura/             # Janela, sidebar e minimizar
│   └── Componentes/           # Botões, dropdowns e seletores
├── Scripts/
│   └── Automacao/             # Farmador, AutoMaterial e mapa de drops
├── Sistemas/                  # Navegação e configurações gerais
├── Main.lua                   # Inicialização e conexão dos módulos
└── bundle_final.lua           # Bundle produzido pelo fluxo do Termux
```

## Responsabilidades

- Panels/Estrutura: estrutura visual principal.
- Panels/Componentes: elementos reutilizáveis dos painéis.
- Scripts/Automacao: lógica de automação, sem misturar construção visual.
- Sistemas: navegação e configurações.
- Animacoes: efeitos visuais.
- Config: paleta de cores.

Os módulos continuam separados para facilitar manutenção e compilação pelo fluxo local do projeto. bundle_final.lua permanece intocado.
