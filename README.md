# Catálogo MAWI Baby

Catálogo temporário de calçados infantis. É um site estático: `index.html` mais as pastas `fotos/`, `videos/` e `img/`. Um container nginx serve o site.

## Publicar no Easypanel

1. Suba este repositório no GitHub. Pode ser privado.
2. No Easypanel, crie um **App** no projeto que você quiser.
3. Em **Source**, escolha **GitHub**, selecione o repositório e a branch `main`.
4. Em **Build**, escolha **Dockerfile**. O caminho é `Dockerfile`, na raiz.
5. Clique em **Deploy**.
6. Em **Domains**, adicione o domínio, por exemplo `catalogo.seudominio.com.br`, com a **porta 80**. O Easypanel gera o HTTPS sozinho.

Para atualizar preço, estoque ou fotos, faça um commit e um push no GitHub e clique em **Deploy** de novo no Easypanel. Se ativar o Auto Deploy, ele publica a cada push.

## Onde mudar preço e estoque

Abra o `index.html` e procure por `const INFO = {`. Cada linha corresponde a um produto pelo número:

```js
  1: { numeracao: "19", preco: "44,90", estoque: { "19": 2 } },
```

- `preco`: o valor que aparece no card.
- `estoque`: quantos pares tem de cada tamanho. Com `0`, o tamanho some. Se todos estiverem em `0`, o card mostra "Esgotado".

## Testar no computador

Com o Docker Desktop aberto:

```powershell
docker build -t mawi-catalogo .
docker run --rm -p 8080:80 mawi-catalogo
```

Depois abra http://localhost:8080.
