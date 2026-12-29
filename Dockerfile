FROM nginx:1.31.11
RUN printf 'server {\n\
      listen 80;\n\
      listen [::]:80;\n\
      server_name localhost;\n\
      location = /radar {\n\
            return 301 /radar/;\n\
      }\n\
      location /radar/ {\n\
            root /usr/share/nginx/html;\n\
            index index.html;\n\
            try_files $uri $uri/ =404;\n\
      }\n\
}' > /etc/nginx/conf.d/default.conf
COPY baroxxtech/ /usr/share/nginx/html/radar/