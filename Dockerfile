FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY samples/ /usr/share/nginx/html/samples/
EXPOSE 80
HEALTHCHECK CMD wget -q --spider http://localhost/ || exit 1
