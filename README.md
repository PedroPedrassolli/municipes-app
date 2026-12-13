# Munícipes

Cadastro de munícipes de uma prefeitura: nome, documentos, contato, foto e endereço, com o
endereço preenchido pelo CEP. Só a equipe, com e-mail e senha, vê e mexe nos cadastros.

Projeto pessoal de estudo, criado em 2021 e modernizado em 2026. Não use com dados de
pessoas reais.

## O que tem

- Lista em ordem alfabética, ficha de cada munícipe, cadastro e edição (sem exclusão: quem
  sai fica como *Inativo*).
- CPF, CNS (com o dígito verificador) e telefone conferidos e formatados pela gem
  [br_validators](https://rubygems.org/gems/br_validators).
- CEP: o navegador pergunta ao próprio app (`/ceps/:cep`), que consulta a
  [BrasilAPI](https://brasilapi.com.br) pela mesma gem e guarda a resposta por uma semana.
- Acessível: o axe confere WCAG 2.2 AA e boas práticas em todas as telas nos testes. Tema
  claro e escuro, do celular à tela grande.

## Tecnologia

Ruby 4.0, Rails 8.1, SQLite, Devise, Active Storage, importmap e Stimulus (sem Node e sem
build de front) e um CSS próprio, sem framework.

## Rodar na sua máquina

Precisa do Ruby da versão em `.ruby-version` e do Chrome, para os testes com navegador.

```sh
bin/setup
```

Instala as gems, cria o banco e sobe o servidor em <http://localhost:3000>. Crie sua conta
em **Criar conta**.

## Testes e checagens

```sh
bin/ci
```

Roda o mesmo que a CI: RuboCop, bundler-audit, `importmap audit`, Brakeman e RSpec. Só os
testes: `bundle exec rspec`. A cobertura precisa ficar em 100% das linhas e dos desvios.

## Documentos

- [Como contribuir](CONTRIBUTING.md)
- [Segurança](SECURITY.md) e [segredos](docs/SEGREDOS.md)
- Decisões: [código sem comentários](docs/adr/0001-sem-comentarios.md) e
  [modernização de 2026](docs/adr/0002-modernizacao.md)
