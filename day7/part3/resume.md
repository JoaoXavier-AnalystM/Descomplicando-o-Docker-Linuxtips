# 📦 Pods no Kubernetes

## 🔹 O que é um Pod?

O **Pod** é a menor unidade dentro de um cluster Kubernetes.

Ele funciona como uma “caixa” que contém **um ou mais containers** que compartilham:

- IP
- Namespace
- Volumes
- Recursos (CPU e memória)

📌 Resumo:  
Um Pod = um ou mais containers compartilhando os mesmos recursos.

---

# 🚀 Criando um Pod

## 1️⃣ Via linha de comando

```bash
kubectl run giropops --image=nginx --port=80
```
Ver Pods:
```bash
kubectl get pods
kubectl get pods -A
kubectl get pods -n kube-system
```
Outras opções úteis:
```bash
kubectl get pods giropops -o yaml
kubectl get pods giropops -o json
kubectl get pods giropops -o wide
kubectl describe pod giropops
kubectl logs giropops
kubectl logs -f giropops
kubectl delete pod giropops
```
## 2️⃣ Via arquivo YAML

Crie pod.yaml:
```yaml
apiVersion: v1
kind: Pod
metadata:
  name: giropops
  labels:
    run: giropops
spec:
  containers:
  - name: giropops
    image: nginx
    ports:
    - containerPort: 80
```
Aplicar:
```bash
kubectl apply -f pod.yaml
```
# 🆚 apply vs create

apply → cria ou atualiza

create → cria e falha se já existir

🧩 Pod com múltiplos containers

Arquivo: pod-multi-container.yaml
```yaml
apiVersion: v1
kind: Pod
metadata:
  name: giropops
spec:
  containers:
  - name: girus
    image: nginx
  - name: strigus
    image: alpine
    args:
    - sleep
    - "1800"
```

# 🔌 attach vs exec

## attach

Conecta no processo principal do container.
```bash
kubectl attach giropops -c strigus
```
⚠️ Não cria novo processo.

## exec

Executa comandos dentro do container.
```bash
kubectl exec giropops -c strigus -- ls
kubectl exec giropops -c strigus -it -- sh
```

📌 -it cria shell interativo.

👉 O exec é mais usado que attach.

# 🎛️ Limitando Recursos (CPU e Memória)

Arquivo: pod-limitado.yaml
```yaml
apiVersion: v1
kind: Pod
metadata:
  name: giropops
spec:
  containers:
  - name: girus
    image: nginx
    resources:
      limits:
        memory: "128Mi"
        cpu: "500m"
      requests:
        memory: "64Mi"
        cpu: "300m"
```        
🔎 Conceitos

### limits → máximo permitido

### requests → mínimo garantido

### CPU

1000m = 1 CPU

500m = 0.5 CPU

### Memória

Mi = Mebibytes (padrão Kubernetes)

Gi = Gibibytes

🔥 Testando limites com stress

Criar Pod Ubuntu:
```yaml
apiVersion: v1
kind: Pod
metadata:
  name: ubuntu-limitado
spec:
  containers:
  - name: ubuntu
    image: ubuntu
    args: ["sleep", "infinity"]
    resources:
      limits:
        memory: "128Mi"
        cpu: "500m"
      requests:
        memory: "64Mi"
        cpu: "300m"
```

### Entrar no container:

kubectl exec -it ubuntu-limitado -- bash

Instalar stress:
```bash
apt update
apt install -y stress
```
Testar memória:
```bash
stress --vm 1 --vm-bytes 100M   # OK
stress --vm 1 --vm-bytes 200M   # Falha (ultrapassa limite)
```
📌 Quando ultrapassa o limite → container é interrompido.

📂 Volume EmptyDir
🔹 O que é?

- Volume temporário
- Criado junto com o Pod
- Deletado quando o Pod é removido
- Usado para compartilhar dados entre containers do mesmo Pod

Arquivo: pod-emptydir.yaml
```yaml
apiVersion: v1
kind: Pod
metadata:
  name: giropops
spec:
  containers:
  - name: ubuntu
    image: ubuntu
    args: ["sleep", "infinity"]
    volumeMounts:
    - name: primeiro-emptydir
      mountPath: /giropops
  volumes:
  - name: primeiro-emptydir
    emptyDir:
      sizeLimit: 256Mi
```
Criar:
```yaml
kubectl apply -f pod-emptydir.yaml
```
Entrar no container:
```yaml
kubectl exec -it giropops -- bash
```
Criar arquivo:
```bash
touch /giropops/FUNCIONAAAAAA
```