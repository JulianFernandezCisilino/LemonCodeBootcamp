# Resolución reto 2:
## Pasos realizados:

1. Crear una red Docker para la comunicación, ejecutando: 
    ```bash
    docker network create mongodb-network
    ``` 
2. Crear un volumen persistente, ejecutando:
    ```bash
    docker volume create mongo-volume
    ```
3. Evaluar la imagen de mongo a usar de: https://hub.docker.com/_/mongo
    - Para mi caso elijí la ultima version que lleve el tag "latest", es la "8.2"
4. Descargar la imagen y correr el contendor de mongodb vinculado al volumen y red creados previamente. Tambien, se define el usuario root y contraseña.
    ```bash
    docker run -d --name mongo-db --network mongodb-network -e MONGO_INITDB_ROOT_USERNAME=lemonAdmin -e MONGO_INITDB_ROOT_PASSWORD=lemonPassword -v mongo-volume:/data/db -p 27017:27017 mongo:8.2
    ```
5. Evaluar la imagen base de node a usar en el dockerfile, hub: https://hub.docker.com/_/node
    - Para mi caso elijí la más alpine reciente "25-alpine"
6. Crear el Dockerfile para crear la imagen del backend y guardarlo en el directorio root del backend.
7. Crear dockerignore
8. Renombrar el fichero ".env.template" a ".env"
9. Modificar el contenido deñ fichero ".env" para que apunte al contendor de mongo cambiando la variable DATABASE_URL a
    ```
    DATABASE_URL=mongodb://lemonAdmin:lemonPassword@mongo-db:27017/?authSource=admin
    ```
10. Crear la imagen del contendor, ejecutando:
    ```
    docker build -t node-backend .
    ```

11. Crear el contenedor en la misma red que mongodb y utilizando el fichero ".env" actualizado en el paso 9, ejecutando:
    ```
    docker run -d --name backend --network mongodb-network --env-file .env -p 5000:5000 node-backend
    ```
    ![](./capturas_de_pantalla/reto2_conexionExitosa.jpg "")
    ![](./capturas_de_pantalla/reto2_networkInspect.jpg "")