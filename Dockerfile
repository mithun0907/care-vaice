FROM nginx:1.27-alpine

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 3000

RUN printf '%s\n' 'server {' \
    '  listen 3000;' \
    '  server_name localhost;' \
    '  root /usr/share/nginx/html;' \
    '  index index.html;' \
    '  location / { try_files $uri $uri/ =404; }' \
    '}' > /etc/nginx/conf.d/default.conf

