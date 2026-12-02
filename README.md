# Grimório do Inglês

Aplicativo de estudo de inglês com visual de RPG medieval, cards, frases de prática, desafios e sincronização de progresso.

## Abrir em outro aparelho

1. Baixe o [app em ZIP](https://github.com/Shift-ky/curso_ingles/archive/refs/heads/main.zip).
2. Extraia os arquivos e abra `index.html` no navegador.
3. Entre com a mesma conta do app para carregar seu progresso.

## Sincronização

Crie uma conta no app com seu e-mail e uma senha. O projeto pede confirmação do e-mail antes do primeiro acesso. Use a mesma conta em todos os aparelhos. Palavras, observações, XP e resultados dos desafios são guardados na nuvem.

Sem entrar na conta, o progresso fica somente no navegador atual.

## Dados

A tabela `public.user_progress` armazena o progresso em uma linha por conta, com políticas que limitam cada conta aos próprios dados. O SQL de estrutura está em `supabase/schema.sql`.

