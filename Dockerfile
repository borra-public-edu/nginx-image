FROM nginx:1.31.10-alpine

RUN sed -i 's/listen  *80;/listen 8080;/g' /etc/nginx/conf.d/default.conf \ 
    && sed -i 's/listen  *\[::\]:80;/listen [::]:8080;/g' /etc/nginx/conf.d/default.conf \ 
    && sed -i -E '/^\s*user\s+nginx;/d' /etc/nginx/nginx.conf
    
RUN touch /var/run/nginx.pid \
    && chown -R nginx:nginx /var/run/nginx.pid \
    /var/cache/nginx \
    /var/log/nginx \
    /etc/nginx
    
RUN apk update && apk upgrade --no-cache

USER nginx

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
