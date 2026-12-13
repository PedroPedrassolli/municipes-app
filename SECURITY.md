# Segurança

## Como avisar de uma falha

Mande um e-mail para <pedrassolli.software@gmail.com> com "Falha no municipes-app" no
assunto. Não abra issue nem conte a falha em público antes da correção.

Ajuda muito mandar:

- o que dá para fazer com a falha e onde ela aparece;
- os passos para repetir;
- a correção que você sugere, se tiver uma.

É um projeto pessoal, cuidado por uma pessoa só: a resposta pode levar alguns dias.

## O que vale testar

- Este código. O app não está no ar: teste na sua máquina (`bin/setup`).
- Ficam de fora: negação de serviço, engenharia social e os serviços que o projeto usa
  (BrasilAPI, RubyGems e GitHub). Falha num deles vai para o programa de segurança do
  próprio serviço.
- CPF, CNS ou telefone válido recusado (ou inválido aceito) é bug da gem
  [br_validators](https://github.com/PedroPedrassolli/br_validators): abra uma issue lá.

## Versões

Só a `master` recebe correção.
