# Brainstorm Telepatia

Chamada de voz, vídeo e chat entre amigos.

**Abrir:** https://guigatoledo.github.io/brainstorm-telepatia/

**Programa para Windows:** [baixar o instalador](https://github.com/GuigaToledo/brainstorm-telepatia/releases/latest/download/BrainstormTelepatia-Setup.exe). O instalador é gerado publicamente pelo [GitHub Actions](https://github.com/GuigaToledo/brainstorm-telepatia/actions/workflows/windows.yml) com o Inno Setup. Como não tem assinatura digital paga, o Windows pode avisar: clique em "Mais informações" e "Executar assim mesmo".

**Android:** [baixar o APK](https://github.com/GuigaToledo/brainstorm-telepatia/releases/latest/download/BrainstormTelepatia.apk), abrir o arquivo e permitir a instalação. Se você instalou a primeira versão de teste, desinstale-a antes (só desta vez).

**iPhone:** abra o endereço no Safari, toque em Compartilhar e em "Adicionar à Tela de Início".

## Recursos
- Canais de texto com fotos, vídeos, arquivos (até 100 MB) e mensagens de voz. Sem servidor: o histórico fica nos aparelhos de quem participa.
- Música da sala com fila e comandos no chat (`!ajuda`). YouTube e SoundCloud tocam sincronizados; Spotify e Deezer usam o player oficial e, sem login, podem tocar só um trecho.
- Falas perdidas por falha na internet são recuperadas.
- Anti-microfonia automática.
- Compartilhar tela (computador e Android; no Android a tela vai sem o som do celular).
- Janela pequena com as câmeras ao sair do app (Android) ou ao minimizar (Windows).
- Android: microfone e saída escolhidos separadamente, como microfone OTG com viva-voz.

## Como usar
1. Escreva seu nome, clique em **Criar** e depois em **Entrar na sala**.
2. Copie o link de convite (ícone de corrente) e mande para os amigos.
3. Na engrenagem você escolhe microfone, saída de som, câmera, canal da placa de áudio e o modo de voz.

## Bom saber
- Login com Google (opcional): mostra seu nome e foto para quem está na sala. O e-mail fica só no seu aparelho.
- Use Chrome ou Edge no computador. No celular a escolha de saída de som depende do aparelho.
- Voz e vídeo vão direto entre os participantes (WebRTC, cifrados). O encontro inicial usa servidores MQTT públicos, com mensagens cifradas pelo código da sala.
- Quem tiver o código entra na sala. Quem participa consegue ver o endereço IP dos outros, como em qualquer chamada direta.
- Indicado para até cerca de 6 pessoas com vídeo.
- Algumas redes bloqueiam ligação direta; nesse caso configure um retransmissor TURN em "Avançado".

Inclui [MQTT.js](https://github.com/mqttjs/MQTT.js) (licença MIT).
