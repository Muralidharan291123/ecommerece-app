Microservices-based E-Commerce (Capstone)

This project demonstrates a microservices-based e-commerce platform using Java (Spring Boot), Docker, and Kubernetes (Minikube).

What I added
- Dockerfiles for each service
- .dockerignore
- docker-compose.yml and mysql/init.sql for local MySQL
- Kubernetes manifests under k8s/ (namespace, secrets, configmap, mysql deployment/service/pvc, microservice deployments/services, HPAs, ingress)

Quick local run (Docker Compose)
1. Start local MySQL:
   cd <project-root>
   docker-compose up -d

2. Build and run a service locally (example user-service):
   mvn -f . clean package -DskipTests
   cd user-service
   mvn spring-boot:run

Deploy to Minikube (recommended for demo)
1. Start Minikube and enable addons:
   minikube start --memory=4096 --cpus=2
   minikube addons enable ingress
   minikube addons enable metrics-server

2. Build Docker images inside Minikube's Docker daemon:
   & minikube -p minikube docker-env --shell powershell | Invoke-Expression
   docker build -t user-service:latest ./user-service
   docker build -t product-service:latest ./product-service
   docker build -t order-service:latest ./order-service

3. Apply Kubernetes manifests:
   kubectl apply -f k8s/00-namespace.yaml
   kubectl apply -f k8s/01-secrets-config.yaml
   kubectl apply -f k8s/02-mysql.yaml
   kubectl apply -f k8s/03-services-deployments.yaml
   kubectl apply -f k8s/04-ingress.yaml

4. Add host entry for ecommerce.local pointing to Minikube IP (or use minikube tunnel):
   # <minikube-ip> ecommerce.local

Verify
- kubectl get pods -n ecommerce
- kubectl get svc -n ecommerce
- curl http://ecommerce.local/users

Notes and recommendations
- Replace spring.jpa.hibernate.ddl-auto=update with Flyway for controlled migrations.
- Use a container registry if not using Minikube's docker daemon.
- Use Kubernetes Secrets and avoid storing plaintext credentials in repo.
- For production, set resource requests/limits and readiness/liveness probes.

Deliverables checklist
1. Source code for microservices: user-service, product-service, order-service.
2. Dockerfiles: present in each service folder.
3. Kubernetes YAML manifests: under k8s/.
4. Documentation: this README.md.
5. (Optional) CI/CD: can add GitHub Actions or Jenkins pipeline in a follow-up.
