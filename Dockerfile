FROM nginx:alpine

# Copiar la configuración personalizada de Nginx
COPY conf/default.conf /etc/nginx/conf.d/default.conf

# Copiar el contenido estático del frontend
COPY src /usr/share/nginx/html

# Exponer el puerto 80
EXPOSE 80

# El comando por defecto de nginx:alpine ya es iniciar nginx, así que no es estrictamente necesario,
# pero lo dejamos explícito si queremos.
CMD ["nginx", "-g", "daemon off;"]
