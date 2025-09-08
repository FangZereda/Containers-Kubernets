# PoC — Web Solutions: Nginx (8080) + Apache (8081)

Este pacote contém Dockerfiles e manifestos Kubernetes para subir **Nginx** e **Apache HTTPD** em um cluster, cada um exposto em uma porta distinta.

## Estrutura
```
docker/
  nginx/
    Dockerfile
    index.html
  apache/
    Dockerfile
    index.html
k8s/
  nginx-deployment.yaml
  nginx-service.yaml
  apache-deployment.yaml
  apache-service.yaml
  services-nodeport.yaml
  port-forward.sh
  kustomization.yaml
```

## Como usar (resumo)
1) **Opcional: build das imagens próprias**  
   ```bash
   cd docker/nginx
   docker build -t <SEU_USER_DOCKERHUB>/websolutions-nginx:1.0 .
   docker push <SEU_USER_DOCKERHUB>/websolutions-nginx:1.0

   cd ../apache
   docker build -t <SEU_USER_DOCKERHUB>/websolutions-apache:1.0 .
   docker push <SEU_USER_DOCKERHUB>/websolutions-apache:1.0
   ```
   Depois, edite os Deployments no diretório `k8s/` para usar suas imagens.

2) **Aplicar no Kubernetes** (usando imagens oficiais, funciona imediatamente):  
   ```bash
   cd k8s
   kubectl apply -f nginx-deployment.yaml -f nginx-service.yaml                  -f apache-deployment.yaml -f apache-service.yaml
   # ou: kubectl apply -k .
   ```

3) **Acessar**  
   - Se o cluster suporta `LoadBalancer`:  
     ```bash
     kubectl get svc nginx-svc apache-svc
     # Use o EXTERNAL-IP obtido + portas 8080/8081
     ```
   - Em ambientes sem `LoadBalancer` (ex.: Minikube):  
     ```bash
     # Opção A — Port-forward local 8080/8081
     ./port-forward.sh

     # Opção B — NodePort (30080/30081)
     kubectl apply -f services-nodeport.yaml
     # Acesse http://<NodeIP>:30080 e http://<NodeIP>:30081
     ```

4) **Verificar**  
   ```bash
   curl http://localhost:8080
   curl http://localhost:8081
   ```

5) **Escalar** (exemplo):  
   ```bash
   kubectl scale deployment/nginx-deploy --replicas=3
   kubectl scale deployment/apache-deploy --replicas=3
   ```

## Limpar
```bash
kubectl delete -k k8s
# e, se aplicou NodePort:
kubectl delete -f k8s/services-nodeport.yaml
```
