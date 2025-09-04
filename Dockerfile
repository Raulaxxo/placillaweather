# Utiliza una imagen oficial de Node.js como base
FROM node:20-alpine

# Establece el directorio de trabajo
WORKDIR /app

# Copia los archivos de la aplicación
COPY . .

# Expone el puerto 80 para servir la aplicación
EXPOSE 80

# Instala un servidor HTTP simple para archivos estáticos
RUN npm install -g http-server

# Comando para iniciar el servidor
CMD ["http-server", ".", "-p", "80"]
