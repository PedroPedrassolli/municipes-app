# ADR 0002: modernização de 2026

- **Data:** 13/12/2026
- **Situação:** aceita (KAN-55).

## Contexto

O app era de 2021: Rails 6.1 com Ruby 3.0 (os dois sem correção de segurança há anos),
Webpacker, jQuery, Bootstrap, Inputmask, Turbolinks e o Draper. O CPF, o CNS e o telefone
eram guardados como número (o zero da frente sumia), nome com acento era recusado, o CEP era
consultado pelo navegador direto na ViaCEP e não havia CI.

O Pedro pediu as mesmas normas do GX Project em todos os projetos: desempenho, segurança,
código limpo e um front bom.

## Decisão

1. **Base nova:** Rails 8.1 com Ruby 4.0, gerado do zero e com o app portado. Devise 5,
   senha com pelo menos 12 caracteres e `paranoid` ligado (o erro de entrada não diz se o
   e-mail existe).
2. **Banco recriado:** o app nunca foi publicado, então as migrations antigas saíram. CPF,
   CNS, telefone e CEP viraram texto, com índice único no CPF, no CNS, no e-mail e no
   telefone, e o endereço ganhou chave estrangeira.
3. **Front sem build:** importmap e Stimulus, sem Node, sem jQuery e sem Turbo. Duas peças
   pequenas fazem tudo: `mascara` (formata enquanto digita) e `cep` (preenche o endereço).
4. **CSS próprio** no lugar do Bootstrap: cerca de 2 KB com gzip, tema claro e escuro e foco
   visível. O formulário de erro liga rótulo, dica e mensagem pelo `aria-describedby`.
5. **Documentos pela gem br_validators** no lugar da `cpf_cnpj` e da `phonelib`: CPF, CNS
   (agora com o dígito verificador) e telefone fixo ou celular. O banco guarda só os dígitos
   (`normalizes`); a tela mostra formatado.
6. **CEP pelo servidor:** `GET /ceps/:cep` consulta a BrasilAPI pela mesma gem e guarda a
   resposta por uma semana. O navegador não fala com outro site, então a CSP fica fechada
   (`connect-src 'self'`). O código IBGE saiu: a BrasilAPI não devolve esse dado na consulta
   de CEP e o campo era opcional.
7. **Segurança:** CSP sem `unsafe-inline`, com nonce no script do importmap e Trusted Types
   (`require-trusted-types-for 'script'`); `X-Frame-Options: DENY`, `Permissions-Policy` e
   `Referrer-Policy`; limite de 10 tentativas de entrada a cada 3 minutos e de 30 consultas
   de CEP por minuto; foto só PNG, JPEG ou WebP até 5 MB; os dados pessoais não aparecem nos
   logs.
8. **Draper saiu:** o `MunicipeDecorator` é uma classe simples com `delegate_missing_to`.
9. **Testes e CI:** RSpec com 100% de cobertura de linhas e desvios, testes de navegador
   com o Cuprite e o axe, teste de convenções e orçamento de tamanho. A CI roda actionlint,
   zizmor, RuboCop, Brakeman, bundler-audit, `importmap audit` e o RSpec; o Dependabot
   atualiza as gems e as Actions toda segunda.

## Consequências

- Endereço sem número próprio, como antes: o campo *Número e complemento* continua
  obrigatório.
- O app não tem deploy. Se for publicado, precisa de disco para o SQLite e as fotos e da
  `SECRET_KEY_BASE` ([segredos](../SEGREDOS.md)).
- A lista mostra nome, CPF, e-mail, telefone, nascimento e situação; o CNS e o endereço
  ficam na ficha.
