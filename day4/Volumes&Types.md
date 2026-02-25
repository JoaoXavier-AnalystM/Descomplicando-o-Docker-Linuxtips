
# 📦 Volumes no Docker (Resumo)

No **:contentReference[oaicite:0]{index=0}**, **volumes** são usados para **persistir dados** fora do ciclo de vida dos containers.  
Isso garante que os dados **não sejam perdidos** quando um container é removido ou recriado.

---

## 🔹 Por que usar volumes?
- Persistência de dados (bancos, uploads, logs)
- Compartilhamento de dados entre containers
- Separação entre **aplicação** e **dados**
- Backups e migrações mais simples

---

## 📂 Tipos de Volumes no Docker

### 1️⃣ **Volumes (Docker Volume) — Recomendado**
Volumes gerenciados pelo próprio Docker.

**Características:**
- Criados e controlados pelo Docker
- Armazenados em `/var/lib/docker/volumes/`
- Mais seguros e portáveis
- Funcionam bem em Docker Compose e Swarm

**Exemplo:**
````
docker volume create meu_volume
````
````yaml
volumes:
  - meu_volume:/var/lib/mysql
````
![Image](https://miro.medium.com/v2/resize%3Afit%3A1400/1%2AEjM5SWI8iDeQ7PgwD5BAaw.png?utm_source=chatgpt.com)

![Image](https://docs.docker.com/engine/storage/images/volumes-shared-storage.webp?utm_source=chatgpt.com)

---

### 2️⃣ **Bind Mounts**

Mapeiam um diretório do **host** diretamente para o container.

**Características:**

* Caminho explícito no host
* Muito usados em desenvolvimento
* Dependem da estrutura do sistema operacional

**Exemplo:**

```yaml
volumes:
  - ./data:/app/data
```

![Image](https://docker-docs.uclv.cu/storage/images/types-of-mounts-bind.png?utm_source=chatgpt.com)

![Image](https://i.sstatic.net/PmcBY.png?utm_source=chatgpt.com)

---

### 3️⃣ **tmpfs Mounts**

Armazenamento temporário **somente em memória (RAM)**.

**Características:**

* Dados não persistem após o container parar
* Mais rápido
* Ideal para dados sensíveis

**Exemplo:**

```yaml
tmpfs:
  - /app/cache
```

![Image](https://docker-docs.uclv.cu/storage/images/types-of-mounts-tmpfs.png?utm_source=chatgpt.com)

![Image](https://assets.community.aws/a/2n65WA01NWab4Pe8Oe5sWFr6Qpy/1_dM.webp?imgSize=567x445\&utm_source=chatgpt.com)

---

## 📊 Comparação Rápida

| Tipo       | Persiste dados | Performance | Uso comum               |
| ---------- | -------------- | ----------- | ----------------------- |
| Volume     | ✅ Sim          | Alta        | Produção                |
| Bind Mount | ✅ Sim          | Média       | Desenvolvimento         |
| tmpfs      | ❌ Não          | Muito alta  | Cache / dados sensíveis |

---

## ✅ Boas Práticas

* Use **Volumes** em produção
* Use **Bind Mounts** apenas para desenvolvimento
* Use **tmpfs** para dados temporários ou sensíveis
* Nunca armazene dados críticos apenas dentro do container

---

💡 **Resumo rápido:**

> *Container é descartável, dados não.*
