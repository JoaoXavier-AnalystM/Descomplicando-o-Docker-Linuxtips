### 🧠 O que é *Bind Mount* (Volume do tipo Bind)

Um **bind mount** acontece quando você escolhe **um diretório ou arquivo existente no seu computador (host)** e o “conecta” ao sistema de arquivos **dentro do container**.
Ou seja: o container passa a **ver e usar os mesmos arquivos que estão no seu computador**. ([Docker Documentation][1])

---

### 📌 Como funciona na prática

Imagine que você tem uma pasta no seu PC chamada:

```
/home/usuario/projeto
```

E quer que o container veja essa mesma pasta em:

```
/app
```

Então você monta assim:

```bash
docker run -v /home/usuario/projeto:/app imagem
```

O que acontece:

✔️ Tudo que está na pasta do host aparece dentro do container
✔️ Tudo que o container grava nessa pasta também aparece no host ([Docker Documentation][1])

---

### 🤔 Quando usar

➤ **Desenvolvimento local** — por exemplo, quando você está escrevendo código e quer ver no container o que mudou sem ter que reconstruir a imagem. ([Docker Documentation][1])

➤ **Compartilhar arquivos entre host e container** — como código-fonte, logs ou configs. ([Docker Documentation][1])

---

### ⚠️ Coisas importantes

🔹 O *bind mount* usa o **caminho real do seu computador**. Então se esse caminho não existir, dá erro. ([Docker Documentation][1])
🔹 O container pode **modificar seus arquivos do host**, então pode afetar coisas fora do Docker se usado sem cuidado. ([Docker Documentation][1])
🔹 Por depender da estrutura do seu sistema, **não é tão portátil** para outros computadores. ([Docker Documentation][1])

---

### 🧩 Comparando com volume normal

| Característica            | Bind Mount         | Volume Docker |
| ------------------------- | ------------------ | ------------- |
| Usa pasta do host?        | ✅ Sim              | ❌ Não         |
| Docker gerencia os dados? | ❌ Não              | ✅ Sim         |
| Bom para dev?             | ✅ Sim              | ⚠️ Pode ser   |
| Bom para produção?        | ⚠️ Não recomendado | ✅ Sim         |


---

# 🔗 Bind Mount (Volume do tipo bind) — Sintaxe e uso básico

Um **bind mount** conecta **uma pasta ou arquivo do seu computador (host)** diretamente a **um caminho dentro do container**.  
Assim, host e container **compartilham os mesmos arquivos**.

---

## ✍️ Sintaxe (como criar um bind mount)

Você pode usar **duas formas**: `--mount` ou `--volume`.

### 🔹 Forma recomendada: `--mount`
É mais **explícita** e suporta **todas as opções disponíveis**.

```bash
docker run --mount type=bind,src=<caminho-no-host>,dst=<caminho-no-container>
````

### 🔹 Forma alternativa: `--volume` (ou `-v`)

É mais curta, mas **menos clara**.

```bash
docker run --volume <caminho-no-host>:<caminho-no-container>
```

📌 **Resumo rápido**

* `--mount` → mais clara, mais segura (recomendada)
* `--volume` → mais simples, porém menos explícita

---

## ⚠️ Diferença importante entre `--mount` e `--volume`

### 📁 Quando o caminho **não existe** no host:

#### `--volume`

👉 O Docker **cria automaticamente** o diretório no host (sempre como pasta).

```bash
docker run -v /host/naoexiste:/app imagem
```

#### `--mount`

👉 O Docker **gera erro** se o caminho não existir.

```bash
docker run --mount type=bind,src=/dev/noexist,dst=/mnt/foo alpine
```

❌ Resultado:

```
invalid mount config for type "bind": bind source path does not exist
```

---

## ⚙️ Opções do `--mount` (type=bind)

```bash
docker run --mount type=bind,src=<host-path>,dst=<container-path>[,<opção>=<valor>]
```

| Opção                            | O que faz                                               |
| -------------------------------- | ------------------------------------------------------- |
| `source` / `src`                 | Caminho do arquivo ou pasta no host                     |
| `destination` / `dst` / `target` | Caminho dentro do container (obrigatoriamente absoluto) |
| `readonly` / `ro`                | Monta como **somente leitura**                          |
| `bind-propagation`               | Controla propagação do bind                             |

### Exemplo:

```bash
docker run --mount type=bind,src=.,dst=/project,ro,bind-propagation=rshared
```

---

## ⚙️ Opções do `--volume` (`-v`)

```bash
docker run -v <host-path>:<container-path>[:opções]
```

| Opção                                             | O que faz            |
| ------------------------------------------------- | -------------------- |
| `ro` / `readonly`                                 | Somente leitura      |
| `z`, `Z`                                          | Configuração SELinux |
| `rprivate`                                        | Propagação padrão    |
| `private`, `shared`, `rshared`, `slave`, `rslave` | Tipos de propagação  |

### Exemplo:

```bash
docker run -v .:/project:ro,rshared
```

---

## 🧠 Explicação bem simples (para leigos)

> **Bind mount é como “abrir uma pasta do seu computador dentro do container”.**
> O container não cria uma cópia — ele usa **a mesma pasta**.

---

## 📌 Quando usar bind mount

✔️ Desenvolvimento
✔️ Editar código local e ver refletir no container
✔️ Ler logs no host

❌ Não indicado para produção crítica

---

![Image](https://docker-docs.uclv.cu/storage/images/types-of-mounts-bind.png?utm_source=chatgpt.com)

![Image](https://media2.dev.to/dynamic/image/width%3D1280%2Cheight%3D720%2Cfit%3Dcover%2Cgravity%3Dauto%2Cformat%3Dauto/https%3A%2F%2Fdev-to-uploads.s3.amazonaws.com%2Fuploads%2Farticles%2Fuwywtay58oa28odm0pmj.png?utm_source=chatgpt.com)

