# SGES – Sistema de Gerenciamento de Eventos do Senac

O **SGES** é um sistema desenvolvido para o gerenciamento completo de eventos, permitindo o controle de usuários, clientes, setores, ingressos e demais informações essenciais. O projeto foi construído com foco em organização, clareza, segurança e escalabilidade, apresentando uma interface funcional e dinâmica, além de painéis administrativos com gráficos informativos.

---

## Descrição Geral
O sistema possibilita o cadastro, consulta, edição e exclusão de informações relacionadas a eventos e seus elementos, aplicando validações completas e exibindo os dados de forma intuitiva. O painel administrativo inclui gráficos e indicadores que auxiliam no gerenciamento e tomada de decisões.

---

## Justificativa
Este projeto foi desenvolvido com o objetivo de representar Minas Gerais nas Competições Senac 2025, em nível nacional.  
A solução foi construída a partir de um projeto-base e de uma lista formal de requisitos, atendendo a restrições como:

- Não utilização de inteligência artificial durante o desenvolvimento;
- Limitação de bibliotecas e frameworks permitidos;
- Adoção de boas práticas de programação;
- Organização modular e lógica escalável;
- Conformidade com regras de padronização e avaliação técnica.

---

## Preview
---

![Dashboard do administrador](image.png)
![Lista de usuários cadastrados](image-1.png)
![Parte do formulário do ingresso](image-2.png)

---
## Tecnologias Utilizadas

### Backend
- Python  
- Tornado (servidor e API)  
- MySQL  
- Criptografia de senhas utilizando método one-way (bcrypt) 
- Implementação das regras de negócio e validações

### Frontend
- HTML, CSS e JavaScript  
- Modelo de aplicação Single Page Application (SPA)  
- Renderização dinâmica de páginas e integração com a API

---

## Funcionalidades
- CRUD de usuários, clientes, eventos, setores e ingressos  
- Criptografia de senhas  
- Validação de ingressos  
- Dashboard administrativo com gráficos informativos  
- Sistema de login com verificação de credenciais  

---

## Instalação

---

Para instalar e executar o projeto, siga as etapas abaixo:
1. Instale as dependências do backend :
    ```
    pip install requirements.txt
    ```
2. Execute o arquivo `database.sql` para criar o banco de dados com informações iniciais para testes
3. Crie um arquivo .env com as seguintes informações:
    ```
    DB_HOST = localhost
    DB_USER = root
    DB_PASSWORD = 0000
    DB_DATABASE = sges
    JWT_SECRET = uma_chave_segura_aqui
    ```
4. Inicie o servidor executando o arquivo `app.py`.
5. Acesse o frontend pelo endereço: `http://localhost:5501`

---

## Estrutura
O projeto é dividido em dois diretórios principais:
### Backend
- Servidor Tornado
- Comunicação com o banco de dados
- Criptografia de senhas
- Login e autenticação
- Implementação da lógica de negócios

### Frontend
- Interface do usuário
- Geração dinâmica de páginas
- Requisições ao backend
- Validações que não dependem do banco de dados


## Próximas Implementações

Embora o sistema esteja completo para o propósito inicial, algumas melhorias estão planejadas para elevar seu nível de excelência:
- Adaptação da interface conforme o perfil do usuário (Administrador, Vendedor ou Validador)
- Sistema de recuperação de senha por e-mail
- Representação visual dos setores e assentos, semelhante ao layout de cinemas ou teatros
- Animações e feedbacks visuais aprimorados
- Evolução dos gráficos do dashboard utilizando ferramentas mais sofisticadas

## Autor

João Augustto Lima de Faria<br>
https://www.linkedin.com/in/joao-augustto-lima-de-faria-/
