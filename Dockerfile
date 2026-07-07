FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
COPY thanks.html /usr/share/nginx/html/thanks.html
COPY samples/ /usr/share/nginx/html/samples/
EXPOSE 80
HEALTHCHECK CMD wget -q --spider http://localhost/ || exit 1
