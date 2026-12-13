# ADR 0001: código sem comentários

- **Data:** 13/12/2026
- **Situação:** aceita (KAN-55). É a mesma regra do GX Project e dos outros projetos do Pedro.

## Contexto

Comentário envelhece sem ninguém perceber. O código gerado pelo Rails vem cheio deles, e o
app de 2021 explicava pouco e no lugar errado.

## Decisão

1. **Sem comentários** em Ruby, ERB, JavaScript, CSS, YAML e nos scripts.
2. **Ficam só** a versão ao lado da Action fixada pelo SHA (`uses: ...@<sha> # v7.0.1`) e o
   que as ferramentas leem: `#!`, `shellcheck disable` e `zizmor: ignore`. O `db/schema.rb`
   também fica como o Rails gera.
3. **Onde mora o porquê:** no PR, no card do Jira, no [CONTRIBUTING](../../CONTRIBUTING.md) e
   nos ADRs desta pasta.

## Consequências

- O teste `spec/convencoes_spec.rb` recusa comentário novo.
- Mudou uma regra que precisa de explicação? Atualize o CONTRIBUTING ou escreva um ADR no
  mesmo PR.
