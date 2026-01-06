# Todo App – DevOps & Kubernetes Project

End-to-end DevOps project for a Node.js Todo application, demonstrating infrastructure provisioning, configuration management, containerization, and Kubernetes deployment.

---

## 🚀 Tech Stack

- **Application**: Node.js
- **Containerization**: Docker
- **Image Registry**: Docker Hub
- **Infrastructure as Code**: Terraform (AWS EC2)
- **Configuration Management**: Ansible
- **Container Orchestration**: Kubernetes (Minikube)
- **Database**: MongoDB Atlas

---

## 📁 Project Structure

.
├── app/ # Node.js Todo application
│ └── Todo-List-nodejs
│
├── terraform/ # AWS EC2 infrastructure (Terraform)
│ └── terraform_ec2
│
├── ansible/ # Server configuration & Docker setup
│ ├── inventory.ini
│ ├── ansible.cfg
│ └── playbook.yml
│
├── k8s/ # Kubernetes manifests
│ ├── secret.yml
│ ├── deployment.yml
│ └── service.yml
│
└── README.md

yaml
Copy code

---

## 🧱 Project Workflow

1. **Infrastructure Provisioning**
   - AWS EC2 instance provisioned using Terraform.

2. **Server Configuration**
   - Docker installed and configured using Ansible.
   - Docker configured to run without sudo.

3. **Application Containerization**
   - Node.js application containerized using Docker.
   - Docker image pushed to Docker Hub.

4. **Kubernetes Deployment**
   - MongoDB connection stored securely using Kubernetes Secrets.
   - Application deployed using Kubernetes Deployment.
   - Application exposed using NodePort Service.

---

## ☸️ Kubernetes Components

- **Secret**
  - Stores MongoDB connection string securely.

- **Deployment**
  - Manages application Pods and replicas.
  - Pulls image from Docker Hub.

- **Service (NodePort)**
  - Exposes the application outside the cluster.

---

## ▶️ How to Run (High-Level)

```bash
# Start Minikube
minikube start --driver=docker

# Apply Kubernetes manifests
kubectl apply -f k8s/secret.yml
kubectl apply -f k8s/deployment.yml
kubectl apply -f k8s/service.yml
Get Minikube IP:

bash
Copy code
minikube ip
Access the application:

php-template
Copy code
http://<MINIKUBE_IP>:<NODE_PORT>
🔐 Security Notes
MongoDB connection string is stored using Kubernetes Secrets.

Sensitive files and secrets are excluded from version control using .gitignore.

🧪 Debugging & Verification
bash
Copy code
kubectl get pods
kubectl get svc
kubectl logs <pod-name>
👤 Author
Mostafa Mohamed
Junior DevOps Engineer


