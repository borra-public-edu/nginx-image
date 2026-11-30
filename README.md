### Docker образ nginx non root  
Базовый образ nginx:1.31.10-alpine  

При добавлении своих файлов через COPY сразу назначайте владельца, иначе у процесса не будет прав на чтение.  

```dockerfile
COPY --chown=nginx:nginx ./dist /usr/share/nginx/html
COPY --chown=nginx:nginx ./nginx.conf /etc/nginx/nginx.conf
```  

В docker run или docker-compose.yml теперь нужно маппить внешний порт на 8080 внутри контейнера:  

```bash
docker run -d -p 80:8080 my-nonroot-nginx
```  

#### Пример команд:  
```bash
docker build -t borra4all/nginx:1.31.10-nonroot .
docker run --rm -d --name nginx-nonroot -p 80:8080 borra4all/nginx:1.31.10-nonroot
```  

```bash
docker login -u borra4all
docker push borra4all/nginx:1.31.10-nonroot
```
