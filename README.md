# Painel de Agendas

Aplicação web estática em arquivo único (`index.html`) para acompanhamento de agendas comerciais e visitas a clientes feitas por consultores e representantes. Funciona tanto abrindo o arquivo diretamente no navegador quanto hospedada no GitHub Pages, sem necessidade de servidor, build ou dependências externas.

---

## Logins iniciais

O sistema já vem configurado com dois perfis de acesso e duas agendas de exemplo (uma em Campo Mourão/PR e outra em Londrina/PR):

| Perfil        | Usuário | Senha      | Permissões |
|---------------|---------|------------|------------|
| Administrador | `admin` | `admin123` | Visualiza tudo, cria/edita/exclui agendas, personaliza listas (Segmento, Fonte, Gestor, Andamento), comenta, exporta CSV e gerencia usuários |
| Visualizador  | `fabio` | `123456`   | Visualiza Dashboard e Agendas, faz buscas/filtros, exporta CSV e adiciona comentários |

> **Observação:** Não existe cadastro público na tela de login. Apenas usuários com perfil **Administrador** podem criar ou remover contas na aba **Usuários**.

---

## Como abrir no computador

1. Extraia os arquivos do pacote `.zip` em uma pasta do seu computador.
2. Dê um duplo clique no arquivo `index.html` (ou clique com o botão direito → **Abrir com** → escolha Chrome, Edge, Firefox ou Safari).
3. Na tela inicial, entre com um dos logins iniciais acima.

---

## Passo a passo para publicar no GitHub Pages

1. Acesse o [GitHub](https://github.com/) e faça login na sua conta.
2. Clique em **New** (ou no ícone `+` → **New repository**) para criar um novo repositório (por exemplo, `painel-de-agendas`).
3. Deixe o repositório como **Public** (ou Private, se sua conta possuir suporte a Pages privado) e clique em **Create repository**.
4. Na página do repositório criado, clique em **uploading an existing file** (ou **Add file** → **Upload files**).
5. Envie os arquivos da raiz do projeto:
   - `index.html`
   - `.nojekyll`
   - `README.md` (opcional, recomendado para documentação)
6. Clique em **Commit changes** para salvar os arquivos na branch `main`.
7. No menu superior do repositório, acesse **Settings**.
8. No menu lateral esquerdo, clique em **Pages**.
9. Em **Build and deployment**:
   - **Source**: selecione **Deploy from a branch**.
   - **Branch**: selecione `main` e a pasta `/ (root)`.
   - Clique em **Save**.
10. Aguarde cerca de 1 a 2 minutos e atualize a página **Settings → Pages**. O endereço público do seu site aparecerá no topo (no formato `https://seu-usuario.github.io/painel-de-agendas/`).

---

## O que fazer se o login não funcionar

- **Verifique usuário e senha:** confira se não há espaços extras antes ou depois do login e se a tecla `Caps Lock` não está ativada (as senhas diferenciam maiúsculas de minúsculas).
- **Restaurar dados de fábrica:** na própria tela de login, clique no link **Restaurar dados de fábrica** e confirme. Isso limpa os dados salvos no navegador e recria os usuários iniciais (`admin` / `admin123` e `fabio` / `123456`) junto com as 2 agendas de exemplo.
- **Verifique a faixa vermelha no topo:** caso ocorra qualquer erro de execução em JavaScript, uma faixa vermelha exibirá a mensagem de diagnóstico no topo da tela.
- **Modo anônimo ou bloqueio de armazenamento:** alguns navegadores com bloqueio rígido de armazenamento local podem impedir o salvamento no `localStorage`. O sistema possui fallback em memória para continuar funcionando durante a aba aberta, mas os dados não persistirão após fechar a página.
- **Limpar dados do site manualmente:** se necessário, abra as configurações do navegador ou o DevTools (`F12` → Application/Armazenamento → Local Storage) e remova as chaves `painel_agendas_*`.

---

## Limitações importantes

- **Dados locais por navegador/dispositivo:** todas as agendas, comentários e usuários criados ficam salvos exclusivamente no `localStorage` do navegador em uso. Não há banco de dados central nem sincronização automática entre computadores ou pessoas diferentes. Se você quiser compartilhar uma foto dos dados, utilize o botão **Exportar CSV** na aba **Agendas**.
- **Segurança das credenciais:** por se tratar de uma aplicação 100% client-side (sem backend), as senhas iniciais ficam visíveis no código-fonte do arquivo `index.html` e os usuários cadastrados ficam armazenados em texto simples no `localStorage` do navegador. Não utilize senhas pessoais ou corporativas sensíveis e não trate o sistema como controle de segurança de nível corporativo.
- **Limpeza do navegador:** limpar o cache/dados de sites do navegador apagará as agendas e usuários salvos localmente.


---

## Banco de dados na nuvem (Supabase)

O painel sincroniza usuários, agendas e listas com uma tabela `painel_store` no Supabase, então todos os dispositivos enxergam os mesmos dados.

1. No Supabase, abra **SQL Editor** e execute o arquivo `supabase-setup.sql`.
2. No `index.html`, procure `SUPABASE_URL` e cole a **Project URL** (`https://xxxx.supabase.co`, em *Project Settings → API*).
3. A chave `sb_publishable_...` já está no arquivo. **Nunca** coloque a `sb_secret_...` no site.
4. Publique de novo no GitHub Pages.

Observações: a gravação é "última alteração vence" (se duas pessoas editarem ao mesmo tempo, vale a última a salvar), e o botão "Restaurar dados de fábrica" fica oculto quando a nuvem está ativa. As políticas atuais permitem leitura e escrita a quem tiver a chave pública, incluindo as senhas em texto simples; para uso com dados sensíveis, o próximo passo é migrar para o Supabase Auth.
