# Como contribuir

## Fluxo

1. Card no Jira (projeto KAN) e uma branch `kan-N-descricao` saindo da `master`.
2. Rode `bin/ci` antes de abrir o PR.
3. Abra o PR para a `master`. A CI roda três jobs:
   - **Workflows:** actionlint e zizmor;
   - **Análise:** RuboCop, Brakeman, bundler-audit e `bin/importmap audit`;
   - **Testes:** RSpec com o Chrome sem tela. Se um teste de navegador falhar, a tela dele
     fica nos artefatos da execução por 7 dias.
4. Com a CI verde, o *Auto-merge* mescla (squash) e apaga a branch. O rótulo `segurar` ou o
   PR em rascunho impedem. Do Dependabot, só entram sozinhos os grupos `actions` e `patch`.
5. O card do Jira anda à mão: este repositório não tem os segredos do Jira.

## Regras do código

- **Sem comentários** ([ADR 0001](docs/adr/0001-sem-comentarios.md)). O porquê fica no PR,
  no card e nos ADRs. O teste de convenções confere.
- Textos da tela em português, direto na view. Nomes de atributos e mensagens de erro ficam
  em `config/locales/pt-BR.yml`.
- Controller só com as 7 ações REST; a regra fica no model.
- Campo novo de formulário: use o helper `campo`, que liga rótulo, dica e erro pelo
  `aria-describedby`.
- JavaScript só em controllers do Stimulus. Nada de `innerHTML`, `style=` ou `<script>` na
  view: a CSP e os Trusted Types bloqueiam, e o teste de convenções recusa.
- Orçamento, com gzip: CSS até 3 KB e o JavaScript do app até 2 KB.

## Testes

- `spec/models`, `spec/decorators` e `spec/requests`: rápidos, sem navegador.
- `spec/system`: Chrome sem tela, pelo Cuprite. Os de acessibilidade rodam o axe (WCAG 2.2
  AA e boas práticas) em cada tela.
- A BrasilAPI nunca é chamada nos testes: `BrasilApiDeTeste` responde 404 por padrão, e cada
  teste troca a resposta quando precisa.
- Outro Chrome: `BROWSER_PATH=/caminho/do/chrome bundle exec rspec`.
- Cobertura mínima de 100% das linhas e dos desvios. Abaixo disso o RSpec falha.
