# Resolución reto 3:
## Pasos realizados:

1. Evaluar la imagen base de node a usar en el dockerfile, hub: https://hub.docker.com/_/node
    - Para mi caso elijí la más alpine reciente "25-alpine"
2. Crear el Dockerfile para generar la imagen del frontend y guardarlo en el directorio root del frontend.
3. Crear dockerignore
4. Renombrar el fichero ".env-sample" a ".env"
5. Modificar el contenido del fichero ".env" para que apunte al contendor del backend cambiando la variable API_URL a
    ```
    API_URL=http://backend:5000/api/classes
    ```
6. Crear la imagen del contendor, ejecutando:
    ```bash
    docker build -t node-frontend .
    ```
7. Crear el contenedor en la misma red que mongodb y utilizando el fichero ".env" actualizado en el paso 5 y ejecutar:
    ```bash
    docker run -d --name frontend --network mongodb-network --env-file .env -p 3000:3000 node-frontend
    ```
    ![](./capturas_de_pantalla/reto3_back_front_db_containers.jpg "")
    ![](./capturas_de_pantalla/reto3_calendario_frontend.jpg "")
    ![](./capturas_de_pantalla/reto3_frontend_run.jpg "")
