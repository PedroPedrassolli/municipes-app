# Segredos

Onde cada segredo fica, quem usa e como trocar. Nenhum valor entra no repositório, em issue,
em PR, no Jira ou no Slack: quem gera e cola é o Pedro, direto no painel do serviço.

## Lista

| Segredo | Onde fica | Quem usa | Como trocar |
| --- | --- | --- | --- |
| `SECRET_KEY_BASE` | Variável de ambiente do servidor, se o app for publicado | Rails: assina os cookies e a sessão do Devise | Gere com `bin/rails secret` e cole no painel do servidor. Trocar derruba todas as sessões abertas. |

Em desenvolvimento e nos testes o Rails cria a chave sozinho em `tmp/local_secret.txt`, que o
Git ignora. O repositório não guarda `config/credentials.yml.enc` nem `config/master.key`.

Os workflows usam só o `GITHUB_TOKEN` que o GitHub cria em cada execução, com as permissões
escritas no próprio job. A consulta de CEP na BrasilAPI não usa chave.

## Vazou um segredo

1. **Troque primeiro**, pelo passo da tabela. Apagar o commit ou a mensagem não resolve: o
   repositório é público e alguém já pode ter copiado.
2. **Procure uso estranho** desde a hora do vazamento nos registros do servidor.
3. **Registre** o que aconteceu num card do Jira, sem colar o valor.
