### Criar Registry local
``` bash
docker run -d --restart=always -p 5000:5000 --name registry.local registry:2
docker network connect kind registry.local
```

### Configurar o Kind
``` bash
[ $(uname -m) = x86_64 ] && curl -Lo ./kind https://kind.sigs.k8s.io/dl/v0.29.0/kind-linux-amd64

chmod +x ./kind
sudo mv ./kind /usr/local/bin/kind
```

### Criar cluster kubernetes
``` bash
kind create cluster --config=kind/cluster-config.yml --name devsecops
```

### Configure o Cloud Provider KIND
``` bash
go install sigs.k8s.io/cloud-provider-kind@latest
sudo install ~/go/bin/cloud-provider-kind /usr/local/bin

cloud-provider-kind &
```

### Cria  o namespace
``` bash
kubectl create namespace dev
kubectl create namespace prd
#kubectl config set-context --current --namespace dev
```


### Criar Projeto no GitLab

Acesse GitLab e faça login.

1. Clique em "New project" no dashboard.
2. Escolha:
- Project name → quarkus-quickstarts
- Visibility → privado
- Clique em Create project.

### Criar GitLab Runner
1. Clique em "Configurações" → "CI/CD"
2. Selecione "Executores"  → "Criar executor de projeto"
- Preencha o campo "tags" com "wsl, shell"
3.  Cliqueem "Criar executor"

### Instala e preparar o GitLab Runner
``` bash
curl -L --output gitlab-runner_amd64.deb https://gitlab-runner-downloads.s3.amazonaws.com/latest/deb/gitlab-runner_amd64.deb
sudo dpkg -i gitlab-runner_amd64.deb

sudo gitlab-runner register

sudo gitlab-runner run &
```

### Comitar código

``` bash
cd repo
git init
git branch -m development
git add .
git commit -m "Inicial"
git remote add origin https://gitlab.com/lincon-ac/quarkus-quickstarts.git
git push -uf origin development
```