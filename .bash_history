ls 
sudo apt update
sudo apt upgrade -y
curl -sfL https://get.k3s.io | sh -
sudo kubectl get nodes
sudo kubectl
mkdir -p ~/.kube
sudo cp /etc/rancher/k3s/k3s.yaml ~/.kube/config
sudo chown $(id -u):$(id -g) ~/.kube/config
export KUBECONFIG=~/.kube/config
kubectl get nodes
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
kubectl get pods -n argocd -w
kubectl patch svc argocd-server -n argocd -p '{"spec": {"type": "NodePort", "ports": [{"port": 443, "targetPort": 8080, "nodePort": 30443}]}}'
kubectl get svc -n argocd
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d && echo
mkdir kubeapp-gitops/
cd kubeapp-gitops/
mkdir frontend/
touch  Dockerfile
touch nginx.conf
touch home.html
ls
rm -rf Dockerfile   home.html  nginx.conf
cd Dockerfile
cd frontend/
touch Dockerfile
touch  nginx.conf
touch home.html
ls
tree
sudo apt  install tree 
tree
touch status.html
tree
cd 
cd kubeapp-gitops/
mkdir k8s/
cd k8s/
touch frontend-deployment.yaml
touch frontend-service.yaml
touch  backend-deployment.yaml
touch  backend-service.yaml
touch argocd-application.yaml
cd ..
mkdir .github/
cd .github/
touch workflows/
mkdir workflows/
vim  build-push.yaml
cd 
tree
ls -a
vim Dockerfile
vim nginx.conf
git push
git remote add origin https://github.com/noorsk4800-bit/kubeapp-gitops.git
git branch -M main
git push -u origin main
git remote add origin https://github.com/noorsk4800-bit/kubeapp-gitops.git
