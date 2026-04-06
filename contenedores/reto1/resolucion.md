# Resolución reto 1:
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

4. Descargar la imagen y correr el contendor de mongodb vinculado al volumen y red creados previamente, ejecutando:
    ```bash
    docker run -d --name mongo-db --network mongodb-network -v mongo-volume:/data/db -p 27017:27017 mongo:8.2
    ```
    ![](./capturas_de_pantalla/reto1_mongo_connected.jpg "")
5. Validar que se esta ejecutando el contendor y puedo conectarme utilizando MongoDb for VSCode
6. Abrir terminal posicionandome en el directorio "../01-contenedores\lemoncode-challenge\node-stack\backend"
7. Instalar todas las dependencias del proyecto, ejecutando:
    ```bash
    npm install
    ```
8. Iniciar la aplicación, ejecutando:
    ```bash
    npm start
    ```
    ![](./capturas_de_pantalla/reto1_npm_start.jpg "")
9. Agregar algunas clase mediante curl:
    ```
    curl -X POST http://localhost:5000/api/classes -H "Content-Type: application/json" -d '{ "name": "Linux", "instructor": "Juan Perez", "level": "Basic" }'

    curl -X POST http://localhost:5000/api/classes -H "Content-Type: application/json" -d '{ "name": "Linux2", "instructor": "Juan Perez", "level": "Advanced" }'

    curl -X POST http://localhost:5000/api/classes -H "Content-Type: application/json" -d '{ "name": "Linux3", "instructor": "Juan Perez", "level": "Professional" }'
    ```
    ![](./capturas_de_pantalla/reto1_clases_agregadas.jpg "")
10. Listar clases mediante curl para validar que se ha agreado correctamente.
    ```
    curl -X GET http://localhost:5000/api/classes
    ```
    ![](./capturas_de_pantalla/reto1_clases_obtenidas.jpg "")
11. Detener el contenedor de MongoDB y volver a arrancar para comprobar la persistencia de los datos.
    ![](./capturas_de_pantalla/reto1_comprobar_persistencia.jpg "")
    ![](./capturas_de_pantalla/reto1_comprobar_persistencia2.jpg "")
12. Utilizar RestClient para cargar más clases y luego listarlas.
    ![](./capturas_de_pantalla/reto1_clase_creada_RestClient.jpg "")

