docker run -d --name web -p 8080:80 nginx:1.27 #crear y arrancar el contenedor
docker ps -a #listar contenedores
docker logs -f web #ver logs del contenedor
docker exec -it web bash #entrar al contenedor
docker stop web && docker rm web #detener y eliminar el contenedor

PID=$(docker inspect -f '{{.State.Pid}}' web) #obtener el PID del contenedor
sudo ls -l /proc/$PID/ns #ver los namespaces del contenedor