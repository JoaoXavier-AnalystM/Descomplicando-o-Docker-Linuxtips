# 📦 Comandos Essenciais do kubectl (get, describe, attach e exec)

Este guia explica de forma simples os principais comandos usados para visualizar e interagir com Pods no Kubernetes.

---

# 🔎 1. kubectl get pods

Lista os Pods que estão rodando no cluster.

```bash
kubectl get pods
```
📌 Exemplo de saída:
```yaml
NAME           READY   STATUS    RESTARTS   AGE
tst-strigus     1/1     Running   0          2m
```
🔍 O que significa:

- **READY** → Quantidade de containers prontos
- **STATUS** → Estado do Pod (Running, Pending, CrashLoopBackOff…)
- **RESTARTS** → Quantas vezes reiniciou
- **AGE** → Tempo que está rodando

📌 Outros exemplos úteis:

Lista Pods de todos os namespaces.
```bash
kubectl get pods -A
```
```yaml
NAMESPACE            NAME                                              READY   STATUS    RESTARTS   AGE
default              tst-strigus                                       1/1     Running   0          69m
kube-system          coredns-66bc5c9577-drchq                          1/1     Running   0          27h
kube-system          coredns-66bc5c9577-nx6bx                          1/1     Running   0          27h
kube-system          etcd-kind-tst-control-plane                       1/1     Running   0          27h
kube-system          kindnet-5ptmh                                     1/1     Running   0          27h
kube-system          kindnet-qtjqt                                     1/1     Running   0          27h
kube-system          kindnet-xzlqr                                     1/1     Running   0          27h
kube-system          kube-apiserver-kind-tst-control-plane             1/1     Running   0          27h
kube-system          kube-controller-manager-kind-tst-control-plane    1/1     Running   0          27h
kube-system          kube-proxy-8p9hs                                  1/1     Running   0          27h
kube-system          kube-proxy-l5kdw                                  1/1     Running   0          27h
kube-system          kube-proxy-lpmbz                                  1/1     Running   0          27h
kube-system          kube-scheduler-kind-tst-control-plane             1/1     Running   0          27h
local-path-storage   local-path-provisioner-7b8c8ddbd6-dkblm           1/1     Running   0          27h
monitoring           zabbix-kube-state-metrics-7fbc46d87f-2h8rg        1/1     Running   0          25h
monitoring           zabbix-zabbix-helm-chart-agent-5m89g              1/1     Running   0          25h
monitoring           zabbix-zabbix-helm-chart-agent-6hbzm              1/1     Running   0          25h
monitoring           zabbix-zabbix-helm-chart-agent-7dzg2              1/1     Running   0          25h
monitoring           zabbix-zabbix-helm-chart-proxy-865955bc99-fhvbd   1/1     Running   0          25h
```
Mostra IP do Pod e Node onde está rodando.
```bash
kubectl get pods -o wide
```
```yaml
NAME          READY   STATUS    RESTARTS   AGE   IP           NODE              NOMINATED NODE   READINESS GATES
tst-strigus   1/1     Running   0          69m   10.244.2.7   kind-tst-worker   <none>           <none>
```

🔍 2. Mostra informações detalhadas de um Pod.
```bash
kubectl describe pod <nome_pod>

kubectl describe pod tst-strigus
```
```yaml
Name:             tst-strigus
Namespace:        default
Priority:         0
Service Account:  default
Node:             kind-tst-worker/172.18.0.3
Start Time:       Wed, 18 Feb 2026 13:44:52 +0000
Labels:           run=tst-strigus
Annotations:      <none>
Status:           Running
IP:               10.244.2.7
IPs:
  IP:  10.244.2.7
Containers:
  tst-strigus:
    Container ID:   containerd://2fc1ba40430a1c28bc13b24ed765f3a3902d9957ab32111920145bed32e88409
    Image:          nginx
    Image ID:       docker.io/library/nginx@sha256:341bf0f3ce6c5277d6002cf6e1fb0319fa4252add24ab6a0e262e0056d313208
    Port:           80/TCP
    Host Port:      0/TCP
    State:          Running
      Started:      Wed, 18 Feb 2026 13:44:54 +0000
    Ready:          True
    Restart Count:  0
    Environment:    <none>
    Mounts:
      /var/run/secrets/kubernetes.io/serviceaccount from kube-api-access-b7mbf (ro)
Conditions:
  Type                        Status
  PodReadyToStartContainers   True 
  Initialized                 True 
  Ready                       True 
  ContainersReady             True 
  PodScheduled                True 
Volumes:
  kube-api-access-b7mbf:
    Type:                    Projected (a volume that contains injected data from multiple sources)
    TokenExpirationSeconds:  3607
    ConfigMapName:           kube-root-ca.crt
    Optional:                false
    DownwardAPI:             true
QoS Class:                   BestEffort
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
                             node.kubernetes.io/unreachable:NoExecute op=Exists for 300s
Events:                      <none>
```
📌 Quando usar?

- Pod não sobe
- Erro de imagem
- Problema de rede
- Container reiniciando

🔎 Exemplo de problema identificado:
```yaml
Events:
  Failed to pull image "nginx:latest"
```
 Aqui conseguimos ver que a imagem não foi baixada corretamente.

### 🔗 3. kubectl attach

Conecta ao processo principal do container.
```
kubectl attach -it nginx-pod
```
📌 Quando usar?
Ver a saída da aplicação em tempo real

Aplicações rodando em foreground

⚠️ Se o container reiniciar, a conexão será perdida.

### 🖥️ 4. kubectl exec
Executa comandos dentro do container.
```
kubectl exec -it nginx-pod -- /bin/bash
```
Se não tiver bash:
```
kubectl exec -it nginx-pod -- /bin/sh
```
📌 Exemplos práticos:

Ver arquivos:
```bash
    ls -l
```

Testar conectividade:
```bash
    curl google.com
```

## 🔥 Diferença entre attach e exec
|Comando	 | O que faz	| Uso principal |
| ------- | --- | -------|
|kubectl attach	|Conecta ao processo principal | Ver saída da aplicação |
|kubectl exec	|Executa comando dentro do container |	Debug e inspeção |

---

Na prática, exec é muito mais utilizado no dia a dia.

🎯 Resumo Final

| Comando | Utilidade |
| ------- | --- |
| kubectl get pods | Lista os Pods |
| kubectl describe pod |Mostra detalhes e eventos |
| kubectl attach |Conecta ao processo principal |
| kubectl exec |Executa comandos dentro do container |


---
