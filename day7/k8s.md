

## 1️⃣ O que é o Kubernetes?

Kubernetes é uma plataforma que ajuda a gerenciar containers (como os do Docker).

Ele permite:
- Rodar aplicações em containers
- Escalar automaticamente (aumentar ou diminuir)
- Reiniciar aplicações que falham
- Distribuir carga entre servidores

👉 Em resumo: Kubernetes organiza e mantém suas aplicações rodando.

---

## 2️⃣ O que são Workers e Control Plane?

Um cluster Kubernetes é dividido em duas partes principais:

### 🧠 Control Plane
É o "cérebro" do cluster.
Ele toma decisões e controla tudo.

### 💪 Workers (Nodes)
São as máquinas que realmente executam as aplicações (os containers).

---

## 3️⃣ Componentes do Control Plane

- **API Server**: É um dos principais componentes do k8s. Este componente fornece uma API que utiliza JSON sobre HTTP para comunicação, onde para isto é utilizado principalmente o utilitário kubectl, por parte dos administradores, para a comunicação com os demais nós, como mostrado no gráfico. Estas comunicações entre componentes são estabelecidas através de requisições REST;

- **etcd**: O etcd é um datastore chave-valor distribuído que o k8s utiliza para armazenar as especificações, status e configurações do cluster. Todos os dados armazenados dentro do etcd são manipulados apenas através da API. Por questões de segurança, o etcd é por padrão executado apenas em nós classificados como control plane no cluster k8s, mas também podem ser executados em clusters externos, específicos para o etcd, por exemplo;

- **Scheduler**: O scheduler é responsável por selecionar o nó que irá hospedar um determinado pod (a menor unidade de um cluster k8s - não se preocupe sobre isso por enquanto, nós falaremos mais sobre isso mais tarde) para ser executado. Esta seleção é feita baseando-se na quantidade de recursos disponíveis em cada nó, como também no estado de cada um dos nós do cluster, garantindo assim que os recursos sejam bem distribuídos. Além disso, a seleção dos nós, na qual um ou mais pods serão executados, também pode levar em consideração políticas definidas pelo usuário, tais como afinidade, localização dos dados a serem lidos pelas aplicações, etc;

- **Controller Manager**: É o controller manager quem garante que o cluster esteja no último estado definido no etcd. Por exemplo: se no etcd um deploy está configurado para possuir dez réplicas de um pod, é o controller manager quem irá verificar se o estado atual do cluster corresponde a este estado e, em caso negativo, procurará conciliar ambos;

### Resumindo:
- **API Server** → Porta de entrada do cluster.
- **etcd** → Banco de dados que guarda as informações do cluster.
- **Scheduler** → Decide em qual máquina o container vai rodar.
- **Controller Manager** → Garante que tudo esteja funcionando como deveria.

---

## 4️⃣ Componentes dos Workers

- **Kubelet** O kubelet pode ser visto como o agente do k8s que é executado nos nós workers. Em cada nó worker deverá existir um agente Kubelet em execução. O Kubelet é responsável por de fato gerenciar os pods, que foram direcionados pelo controller do cluster, dentro dos nós, de forma que para isto o Kubelet pode iniciar, parar e manter os contêineres e os pods em funcionamento de acordo com o instruído pelo controlador do cluster;

- **Kube-Proxy** Age como um proxy e um load balancer. Este componente é responsável por efetuar roteamento de requisições para os pods corretos, como também por cuidar da parte de rede do nó;  
Cada worker possui:

### Resumindo:
- **Kubelet** → Agente que conversa com o Control Plane.
- **Kube-Proxy** → Gerencia a comunicação de rede.

---

## 5️⃣  Portas que devemos nos preocupar no Kubernetes  🔐

Para que o cluster Kubernetes funcione corretamente, algumas portas precisam estar
# 🧠 CONTROL PLANE

| Protocol | Direction | Port Range     | Purpose                         | Used By                     |
|----------|------------|---------------|----------------------------------|------------------------------|
| TCP      | Inbound    | 6443*         | Kubernetes API Server            | All                         |
| TCP      | Inbound    | 2379-2380     | etcd server client API           | kube-apiserver, etcd        |
| TCP      | Inbound    | 10250         | Kubelet API                      | Self, Control Plane         |
| TCP      | Inbound    | 10251         | kube-scheduler                   | Self                        |
| TCP      | Inbound    | 10252         | kube-controller-manager          | Self                        |

> ⚠️ Toda porta marcada com `*` é customizável.  
> Se você alterar a porta padrão, precisa garantir que a nova porta também esteja liberada no firewall.

---

# 💪 WORKERS

| Protocol | Direction | Port Range     | Purpose        | Used By              |
|----------|------------|---------------|----------------|----------------------|
| TCP      | Inbound    | 10250         | Kubelet API    | Self, Control Plane  |
| TCP      | Inbound    | 30000-32767   | NodePort       | Services (All)       |

---

## 📌 Observação importante

- A porta **30000-32767** é usada quando criamos um Service do tipo **NodePort**.
- A porta **10250** é fundamental para comunicação entre o Control Plane e os Workers.
- A porta **6443** é a principal porta do cluster (API Server).

---
Essas portas precisam estar liberadas para o cluster funcionar corretamente.

---

## 6️⃣ Conceitos básicos: Pods, ReplicaSets, Deployments e Services

### 📦 Pod
Menor unidade do Kubernetes.
É onde o container roda.

### 🔁 ReplicaSet
Garante que uma quantidade específica de Pods esteja sempre rodando.

### 🚀 Deployment
Gerencia ReplicaSets e facilita atualizações da aplicação.

### 🌐 Service
Permite acessar os Pods de forma estável, mesmo que eles mudem.

---

## 7️⃣ O que é o kubectl?

`kubectl` é a ferramenta de linha de comando para controlar o Kubernetes.

Com ele você pode:
- Criar recursos
- Deletar recursos
- Ver status
- Aplicar arquivos YAML

Exemplo:
```
kubectl get pods
```

## 8️⃣ Criando um cluster com kind

O kind (Kubernetes IN Docker) permite criar um cluster Kubernetes local usando Docker.

É ótimo para:

- Estudos
- Testes
- Laboratórios

Opções de criação:

- Modelo Padrão
```
kind create cluster
```
- Personalizado o nome:
```
kind create cluster --name kind-single
```
- Utilizando as especificações definidas no arquivo kind-3nodes.yaml

```bash
cat << EOF > $HOME/kind-3nodes.yaml
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
nodes:
  - role: control-plane
  - role: worker
  - role: worker
EOF
```
```
kind create cluster --name kind-multinodes --config $HOME/kind-3nodes.yaml
```

## 9️⃣ Primeiros passos com kubectl

Alguns comandos importantes:
- kubectl get pods -A
- kubectl get nodes
- kubectl describe pod NOME_DO_POD
- kubectl apply -f arquivo.yaml

## 🔟 YAML e kubectl com dry-run

Kubernetes usa arquivos YAML para definir recursos.

Exemplo simples:
```yaml
apiVersion: v1
kind: Pod
metadata:
  name: meu-pod
spec:
  containers:
  - name: nginx
    image: nginx
```

O comando --dry-run permite testar antes de criar:

```bash
kubectl apply -f pod.yaml --dry-run=client
```
O comando *_--dry-run -o yaml >_* gera o yaml do recurso ao qual estava criando:

```bash
kubectl run meu-nginx --image nginx --dry-run=client -o yaml > pod-template.yaml
```

## 🎯 Conclusão

Kubernetes pode parecer complexo no começo, mas entendendo:

- Control Plane
- Workers
- Pods
- Deployments
- Services
- kubectl

Você já tem uma base muito forte 🚀
