# PedePizza
Este é um projeto de um site de pizzas desenvolvido utilizando HTML, CSS, JavaScript e uma API REST feita em Node.js. O site foi projetado para ser responsivo e proporcionar uma experiência amigável aos usuários em diferentes dispositivos.

![Screenshot PedePizza](screenshot.png)

## Funcionalidades
- **Visualização de Pizzas:** Os usuários podem visualizar uma variedade de pizzas disponíveis no cardápio.
- **Adição ao Carrinho:** Possibilidade de adicionar pizzas ao carrinho de compras.
- **Realização de Pedidos:** Os usuários podem concluir pedidos e fornecer informações para a entrega.

## Tecnologias Utilizadas
- **Frontend:**
  - HTML
  - CSS
  - JavaScript

- **Backend/API:**
  - Node.js
  - Express (para criação da API REST)
  - JWT
  - MongoDB
  - Multer

## Instalação
1. **Clone o repositório:**
   ```bash
   git clone https://github.com/JoaoSantos2007/PedePizza.git
   ```

2. **Instale as dependências:**
   ```bash
   # Navegue até o diretório
   cd PedePizza/
     
   # Instale as dependências
   npm install
   ```

3. **Configuração da API:**
   - Certifique-se de configurar as variáveis de ambiente necessárias para a correta execução da API:
 
   - ```plaintext
     PORT=porta_da_aplicação
     MONGO_URL=url_do_mongodb
     DATABASE_NAME=nome_do_banco_de_dados
     SALT=sal_da_criptografia
     SECRET=segredo_do_jwt
     ```

4. **Executar o projeto:**
   ```bash
   npm start
   ```

## Docker
A cada push na `main`, o GitHub Actions publica a imagem `ghcr.io/jsantos43/pedepizza:latest`, com a API, o nginx e o MongoDB juntos.

1. **Gere o `SALT`** (precisa ser um salt do bcrypt):
   ```bash
   docker run --rm --entrypoint node ghcr.io/jsantos43/pedepizza -e "console.log(require('bcrypt').genSaltSync(10))"
   ```

2. **No servidor, copie o [`deploy/compose.yml`](deploy/compose.yml)** para uma pasta e crie um `.env` ao lado dele. As aspas simples são necessárias, pois o `SALT` contém `$`:
   ```plaintext
   SALT='salt_gerado_acima'
   SECRET='segredo_do_jwt'
   ```
   Não troque o `SALT` depois: as senhas já cadastradas deixariam de funcionar.

3. **Suba o container** (o mesmo comando atualiza para a imagem mais recente):
   ```bash
   docker compose pull && docker compose up -d
   ```
   Os dados ficam em `data/mongo` e `data/uploads`, na mesma pasta.

4. **Torne um usuário admin** (depois de criar a conta pelo site):
   ```bash
   docker exec -e EMAIL=voce@exemplo.com pedepizza node -e '
     const m = require("mongoose");
     m.connect("mongodb://127.0.0.1:27017/" + process.env.DATABASE_NAME).then(async () => {
       const r = await m.connection.collection("users").updateOne({ email: process.env.EMAIL }, { $set: { admin: true } });
       console.log(r.matchedCount ? "ok" : "usuário não encontrado");
       process.exit();
     });'
   ```

## Licença
Este projeto está licenciado sob a [Licença MIT](LICENSE).

## Autor
João Pedro Tomaz dos Santos - [jsantos43](https://github.com/jsantos43)
