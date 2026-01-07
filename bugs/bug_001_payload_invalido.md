### Bug #001 – API aceita criação de post sem campo obrigatório "title"

**Endpoint:** POST /posts

**Descrição:**
A API permite a criação de um post sem o campo obrigatório "title".

**Passos para reproduzir:**
1. Enviar requisição POST para /posts
2. Payload contendo apenas o campo "body"
3. Executar teste automatizado

**Resultado esperado:**
HTTP 400 – Bad Request

**Resultado obtido:**
HTTP 201 – Created

**Severidade:** Média  
**Tipo:** Bug Funcional
