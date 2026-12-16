# Captura de Screenshots — Swing Brasília

As capturas da App Store devem ser screenshots reais do build final. Não envie artes de referência nem imagens de uma versão anterior.

## Sequência da página da App Store

Mostre primeiro as funções centrais do guia:

| Ordem | Arquivo | Tela e conteúdo |
|---|---|---|
| 1 | `01-home.png` | Início com a proposta editorial, sem texto cortado |
| 2 | `02-explorar.png` | Diretório, busca e filtros legíveis |
| 3 | `03-ficha.png` | Ficha com região, estado de verificação e fonte |
| 4 | `04-guia.png` | Conteúdo offline sobre consentimento e privacidade |
| 5 | `05-checklist.png` | Checklist privado offline, sem dados pessoais |
| 6 | `06-regras.png` | Regras do canal informativo, com o botão inteiro visível |

O age gate é capturado como `qa-age-gate.png` para validação, mas não deve abrir a sequência da loja: a primeira imagem deve mostrar o app em uso.

## Captura automatizada

O workflow `.github/workflows/screenshots.yml` gera as telas em um simulador iPhone e envia o artifact `swing-brasilia-screenshots`. Ele seleciona um simulador da família de 6,5 polegadas e normaliza a saída para `1242 x 2688 px`. Use somente as seis imagens numeradas no conjunto da loja.

Para capturar uma ficha específica em modo `Debug`, o workflow usa `SWING_VENUE=fun-haus-club`; para abrir o checklist diretamente, usa `SWING_CHECKLIST=1`. Esses atalhos existem somente em builds `Debug`. Antes de enviar, confirme que a ficha e sua fonte correspondem ao catálogo submetido.

## Revisão visual antes do upload

- Confirme que o título do Início cabe dentro da largura do iPhone.
- Confira que a barra inferior não cobre texto, toggles ou botões.
- Mostre filtros completos e conteúdo real do build final.
- Evite rótulos de patrocínio em seleções editoriais.
- Confirme que status, fonte e informações do estabelecimento estão atualizados.
- Teste a navegação no iPhone e no iPad Air 11 usado pela revisão.
- Mantenha o contraste e o texto legíveis; não inclua conteúdo explícito.
