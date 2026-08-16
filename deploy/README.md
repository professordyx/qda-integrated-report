# deploy/

Artefatos estáticos preparados para publicação em servidor web (aaPanel/VPS).

## arquiteturas-computacionais/

Dashboard HTML de arquivo único: "Arquiteturas Computacionais — Linha do Tempo
(1945–2026)". Já salvo como `index.html` para que a URL final funcione sem
precisar digitar o nome do arquivo.

- Destino: `https://projetos.dioceliogoulart.com.br/arquiteturas-computacionais/`
- Dependências externas: apenas Google Fonts (IBM Plex) via CDN. CSS e
  JavaScript são inline; não há assets locais. Copiar o `index.html` sozinho
  é suficiente.

### Publicação

No terminal da VPS (aaPanel → Terminal, ou SSH), como root:

```bash
bash publicar-arquiteturas-computacionais.sh
```

O script descobre o document root do site, cria a subpasta, copia o arquivo,
herda dono/permissões do restante do site e valida com `curl -I`.
