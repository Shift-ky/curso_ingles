# Grimório do Inglês

Aplicativo de estudo de inglês com visual de RPG medieval, cards, frases de prática, desafios e progresso sincronizado entre aparelhos.

## Abrir o aplicativo

Acesse: https://htmlpreview.github.io/?https://github.com/Shift-ky/curso_ingles/blob/main/index.html

## Sincronização

Crie uma conta no próprio app usando seu e-mail e uma senha. Se chegar uma mensagem de confirmação, confirme o e-mail e depois entre. Em cada aparelho, abra o mesmo endereço e entre com a mesma conta.

As palavras, observações, XP e resultados dos desafios ficam associados à conta. Sem entrar, o app salva apenas no navegador atual.

## Dados

A tabela `public.user_progress` armazena o progresso em uma linha por conta. A proteção de linha permite que cada conta acesse apenas os próprios dados. O SQL de estrutura está em `supabase/schema.sql`.

