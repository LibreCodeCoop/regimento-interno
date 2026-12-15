# Instruções para agentes

## Finalidade e integridade

Este é o repositório público do Regimento Interno da LibreCode. A fonte editável é regimento.tex e a branch principal é master. O histórico do GitLab está preservado no Git.

- Preserve a redação, a estrutura, a numeração e as referências do documento aprovado. Alterações normativas devem ser propostas em PR e submetidas à aprovação competente antes da publicação; em caso de dúvida, solicite revisão humana.
- Confira a compatibilidade do Regimento com o Estatuto Social vigente e a legislação aplicável. Não interprete uma alteração no Git como aprovação pela cooperativa.
- O Estatuto Social é a fonte das competências, dos direitos e deveres, dos quóruns, dos mandatos e dos critérios de elegibilidade. Evite reproduzir regras estatutárias no Regimento; remeta ao Estatuto e detalhe apenas procedimentos e disposições complementares compatíveis. Ao remover ou ajustar disposições, indique a regra superior correspondente e preserve as regras operacionais que não forem incompatíveis.
- Use os comandos e contadores da classe br-lex; mantenha referências internas dinâmicas com rótulos semânticos.
- Não publique documentos internos, dados pessoais ou credenciais.

## Compilação e revisão

O Dockerfile define o ambiente de referência (Ubuntu 26.04, TeX Live). Use:

    docker compose run --build --rm build

Com as dependências instaladas localmente, use make. O Makefile valida a compilação, referências e a existência e o conteúdo básico do PDF. Avisos de formatação devem ser revisados. Não versione o PDF nem arquivos intermediários.

Confira git diff --check, compare a redação com a versão de referência e inspecione o PDF completo. Para mudanças exclusivamente técnicas, confirme que o conteúdo e a numeração permanecem inalterados.

## GitHub e publicação

- Trabalhe em branches específicas, commits assinados com DCO e mensagens claras em português. Abra PR para master, documentando escopo, fundamentos e validação. Não faça merge ou release sem autorização.
- A CI compila em pushes para master, PRs e tags v*. Em PRs, disponibiliza a prévia do PDF no resumo da execução e, quando o token permite, em um comentário atualizado automaticamente. As prévias expiram e exigem login; não são versões oficiais.
- As tags v* publicam o PDF da versão em uma release. Preserve as tags publicadas e não sobrescreva os arquivos de releases. Identifique expressamente a procedência de versões migradas cujo ato de aprovação ainda não foi confirmado.
- Mantenha Actions fixadas por SHA, permissões mínimas e Dependabot configurado.
- O README é destinado aos cooperados: mantenha-o breve, com link direto ao PDF e histórico das releases.
