# Tio Edit

Agente de edição de vídeo para o [OpenCode](https://opencode.ai), com o motor do Chip Editor e o catálogo do Motion Pro.

Ele não é um editor novo. É o agente que dirige a edição: ouve a onda do áudio, escolhe a melhor tomada, monta no HyperFrames e entra com a peça certa na palavra certa.

## O que ele faz

- Corte pela onda: tira respiro, erro e repetição, e escolhe a melhor tomada de cada trecho.
- Legenda palavra por palavra, com até três palavras por vez e dentro da zona segura do Reels.
- 188 peças prontas do Motion Pro: transições, apontadores, efeitos de vídeo, cartões de prova, interfaces, objetos 3D, fundos, sobreposições e estilos de legenda e título.
- Som casado com o movimento, com 102 efeitos sonoros, 23 trilhas e 15 efeitos de voz.
- Enquadramento pelo rosto, moldura, tela verde, texto atrás da pessoa e comparação lado a lado.
- Estúdio com linha do tempo antes do render e portão de qualidade no arquivo final.

## O que você precisa

- macOS, Linux ou Windows com `ffmpeg`, `node` 22 ou mais novo e `python3`.
- A skill `editor-video` instalada em `~/.agents/skills/editor-video`. É o motor da edição.
- O Motion Pro instalado em `~/.editor-video/motion-pro`. É o catálogo de peças, e vem no pacote próprio dele, com `python3 instalar.py`.
- OpenCode instalado.

Sem a skill e o Motion Pro o agente abre, mas não renderiza. O instalador confere os dois e avisa o que falta.

## Instalar no macOS ou Linux

```bash
git clone https://github.com/chrisprofessora1-pixel/tioedit.git
cd tioedit
bash install.sh
```

## Instalar no Windows

No PowerShell:

```powershell
git clone https://github.com/chrisprofessora1-pixel/tioedit.git
cd tioedit
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

## O que o instalador faz

Copia `opencode/agents/tioedit.md` para a pasta de agentes do OpenCode, confere o que já existe na máquina e avisa o que falta. Se você já tem um `tioedit.md`, ele guarda uma cópia antes de trocar. Não mexe em nenhuma outra configuração.

## Como usar

Abra o OpenCode na pasta do projeto, digite `tioedit` e mande o caminho da pasta dos vídeos. Ele pergunta o mínimo, trabalha no modo automático e para antes de gastar dinheiro.

## Estrutura

```
opencode/agents/tioedit.md   o agente
install.sh                   instalador para macOS e Linux
install.ps1                  instalador para Windows
```

## Licença

MIT, veja o arquivo `LICENSE`.
