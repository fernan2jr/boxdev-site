FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="BOXDEV site"
LABEL org.opencontainers.image.description="BOXDEV brand, privacy and terms pages"

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html 404.html privacy.html terms.html robots.txt favicon.svg /usr/share/nginx/html/
COPY assets /usr/share/nginx/html/assets

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1/healthz >/dev/null 2>&1 || exit 1

CMD ["nginx", "-g", "daemon off;"]
