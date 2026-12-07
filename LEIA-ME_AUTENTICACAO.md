# Implementação de Sessão de Usuário — SmartFit

A atividade foi integrada ao projeto com cadastro, login, sessão, proteção das páginas, logout e recuperação de senha.

## Banco de dados

Execute `database.sql` no MySQL antes de testar o sistema. Ele cria a tabela `usuario` pedida na atividade e a tabela `recuperacao_senha`, usada para armazenar os tokens temporários.

A conexão atual do projeto continua em `ConnectionFactory.java`.

## Acesso

1. Abra `login.jsp`.
2. Use **Cadastrar usuário** para criar uma conta.
3. Faça login.
4. As páginas de cadastro/controle do sistema passam pelo `AuthFilter`.
5. Use **Sair** para encerrar a sessão.

## Recuperação de senha

O fluxo é: **Esqueci minha senha → e-mail → token temporário → link recebido → nova senha → BCrypt → token invalidado**.

O token possui 30 minutos de validade e é invalidado após a troca da senha. Tokens anteriores do mesmo usuário também são invalidados quando uma nova solicitação é criada.

## Envio de e-mail

Configure as variáveis de ambiente descritas em `CONFIGURACAO_SMTP.txt` ou preencha os parâmetros `SMTP_*` no `WEB-INF/web.xml`.

Para Gmail, use uma senha de aplicativo.

## Arquivos principais

- `Usuario.java`: entidade do usuário.
- `UsuarioDao.java`: cadastro, consultas, token e atualização da senha.
- `SecurityUtil.java`: BCrypt e geração segura do token.
- `LoginControlador.java`: login e logout.
- `CadastroUsuarioControlador.java`: cadastro.
- `AuthFilter.java`: proteção das páginas.
- `EsqueciSenhaControlador.java`: geração/envio do token.
- `RedefinirSenhaControlador.java`: redefinição e invalidação do token.
