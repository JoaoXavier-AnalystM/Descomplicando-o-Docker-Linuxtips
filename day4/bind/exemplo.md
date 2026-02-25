
## 🔗 Bind Mount na prática (explicação simples)

Essa é a **forma antiga (mas ainda suportada)** de trabalhar com volumes no.  
Ela **não é a mais elegante**, mas é muito usada quando queremos **montar um diretório específico do host dentro do container**.

---

⚠️ **Atenção (importante):**  
Em ambientes **clusterizados**, isso não é ideal, pois **todos os hosts precisariam ter o mesmo diretório criado**, exatamente no mesmo caminho.
Mesmo assim, é fundamental entender como funciona.

---
## 📁 Exemplo 1 — Montando um diretório vazio do host

Primeiro, criamos um diretório no **host**:

```bash
mkdir /volume
````

Agora, executamos um container montando esse diretório:

```bash
docker container run -ti --mount type=bind,src=/volume,dst=/volume ubuntu
```

👉 O que aconteceu?

* O diretório `/volume` do host foi **montado dentro do container**
* Ele aparece **vazio**, pois o diretório do host também está vazio

Dentro do container, vemos o volume montado:

```bash
df -h
```

E o diretório aparece listado normalmente:

```bash
ls
```

📌 **Resumo:**

> O container está usando **exatamente o mesmo diretório do host**, não uma cópia.

---

## 📂 Exemplo 2 — Montando um diretório com conteúdo

Agora vamos montar um diretório do host que **já tem arquivos**:

```bash
docker container run -ti \
  --mount type=bind,src=/root/primeiro_container,dst=/volume \
  ubuntu
```

Dentro do container:

```bash
ls /volume
Dockerfile
```

No host:

```bash
ls /root/primeiro_container
Dockerfile
```

✔️ O mesmo arquivo aparece nos dois lados
✔️ Qualquer alteração reflete imediatamente

---

## 🔒 Exemplo 3 — Volume somente leitura (read-only)

Se quisermos **impedir escrita** no volume dentro do container:

```bash
docker container run -ti \
  --mount type=bind,src=/root/primeiro_container,dst=/volume,ro \
  ubuntu
```

Dentro do container:

```bash
mkdir /volume/teste
```

❌ Resultado:

```
Read-only file system
```

📌 **Resumo:**

> Com `ro`, o container **pode ler**, mas **não pode escrever** no diretório do host.

---

## 📄 Exemplo 4 — Montando apenas um arquivo

Também é possível montar **um único arquivo**, não apenas diretórios:

```bash
docker container run -ti \
  --mount type=bind,src=/root/primeiro_container/Dockerfile,dst=/Dockerfile \
  ubuntu
```

Dentro do container:

```bash
cat /Dockerfile
FROM debian
RUN /bin/echo "HELLO DOCKER"
```

✔️ O arquivo do host foi montado diretamente no container
✔️ Sem cópia, é o **mesmo arquivo**

---

## 🧠 Explicação bem simples
> **Bind mount é como “emprestar” uma pasta ou arquivo do seu computador para o container usar diretamente.**
> O container não cria nada novo — ele só acessa o que já existe no host.

---

## ⚠️ Quando usar (e quando evitar)

✅ Bom para:

* Estudos
* Testes
* Desenvolvimento local
* Compartilhar código ou arquivos

❌ Ruim para:

* Clusters
* Produção distribuída
* Ambientes onde o host muda

