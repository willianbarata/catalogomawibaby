# Catálogo MAWI Baby — site estático servido pelo nginx
FROM nginx:1.27-alpine

# Configuração do servidor (cache, compressão, vídeos)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Arquivos do site
COPY index.html /usr/share/nginx/html/
COPY img/ /usr/share/nginx/html/img/
COPY fotos/ /usr/share/nginx/html/fotos/
COPY videos/ /usr/share/nginx/html/videos/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://127.0.0.1/ >/dev/null || exit 1
