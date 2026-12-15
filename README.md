# n8n-imagem

Imagem do n8n usada pela igreja: a oficial (`n8nio/n8n`) com `ffmpeg` e `ffprobe` estáticos e a pasta `/files` pronta para o usuário `node`. Os workflows de áudio (podcast e notas de rodapé) dependem deles.

A Action publica em `ghcr.io/ibcampusmanaus/n8n-imagem:<versão do n8n>` para `amd64` e `arm64` a cada push na `main`.

Para atualizar o n8n: troque a versão na linha `FROM n8nio/n8n:` do `Dockerfile`, faça o push e, quando a Action terminar, troque a tag da imagem no Coolify (n8n principal e worker) e a do `n8nio/runners` para a mesma versão.
