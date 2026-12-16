# Kit de Submissão — App Store Connect

App: **Swing Brasília**

Use este arquivo para preencher o App Store Connect. As capturas atuais em `store-kit/screenshots/` pertencem à versão anterior e precisam ser substituídas pelo artifact do novo build.

## Informações do App

- Nome: `Swing Brasília`
- Subtítulo: `Guia local 18+ de Brasília`
- Categoria principal: `Lifestyle`
- Categoria secundária: `Reference`
- Preço: `Gratuito`
- Bundle ID: `br.com.swingbrasilia.fun`
- Apple ID: `6813728967`
- SKU: `swing-brasilia-casais`
- Copyright: `2026 <CONFERIR titular>`
- Público: `Adultos (18+)`

## Texto promocional

Guia editorial offline de Brasília, com checklist privado sobre consentimento e privacidade.

## Descrição

Swing Brasília é um guia editorial offline de Brasília para adultos.

O app reúne um diretório local de estabelecimentos e conteúdos sobre consentimento, privacidade e consulta responsável às informações públicas.

Recursos:

- Diretório offline com busca e filtros por categoria.
- Ficha informativa com região, estado editorial e fonte consultada.
- Guia offline sobre consentimento e privacidade, com checklist pessoal opcional armazenado apenas no dispositivo.
- Regras do canal informativo externo, com aceite antes de abrir o WhatsApp.

O app não oferece perfis, busca de pessoas, matching, reservas, pagamentos ou intermediação de encontros ou companhia. A seleção editorial não é paga. O age gate confirma que o usuário tem 18 anos ou mais. Não há conteúdo explícito, conta, anúncios pagos, analytics ou transmissão de dados pessoais. As marcações do checklist e a confirmação de idade ficam somente no aparelho. O diretório e os conteúdos funcionam offline; links externos exigem conexão.

## Palavras-chave

brasilia,guia,locais,consentimento,privacidade,editorial,adulto,cultura,referencia

## Novidades desta versão

Guia editorial reorganizado para apresentar com clareza o diretório, o conteúdo de consentimento e as regras do canal informativo.

- Diretório offline com busca e filtros por categoria.
- Confirmação de idade 18+ na primeira abertura.
- Guia de consentimento e privacidade.
- Checklist opcional de consulta segura, salvo localmente.
- Regras claras para o canal informativo externo.

## URLs

- Suporte: `https://swingbrasilia.fun`
- Marketing: `https://swingbrasilia.fun`
- Política de privacidade: `https://swingbrasilia.fun/privacidade` *(a URL retorna 404; publicar antes de reenviar)*

## Privacidade

Selecione `Data Not Collected` se isso continuar correspondendo ao build. O age gate e as marcações do checklist são armazenados localmente e podem ser limpos pelo usuário. O app não inclui conta, analytics, publicidade ou backend. O diretório funciona offline; abrir fontes, e-mail ou WhatsApp transfere o usuário para serviços externos, que têm suas próprias práticas de privacidade.

## Classificação etária

Na classificação etária, selecione `Frequent` para `Mature or Suggestive Themes` e use `Override to a Higher Age Rating` para definir `18+`, conforme solicitado pela App Review. O age gate no app não substitui a classificação do App Store Connect.

## Conformidade de exportação

Declare que o app não usa criptografia além da padrão do sistema (`ITSAppUsesNonExemptEncryption = false`).

## Direitos de conteúdo

O app usa fotografias editoriais portadas do portal `swingbrasilia.fun`. Os créditos (autor Richard Dantas, contato socialbot114@gmail.com, uso autorizado) estão registrados em `docs/content/image-credits.json`.

## ⚠️ Pendências antes de reenviar

- A validação local do conteúdo passa; as fontes das 22 fichas usam sites ou perfis oficiais consultados. Confirme que continuam correspondendo ao estabelecimento e à região exibida.
- Eros Shop e Loulyta Boutique Sensual foram retiradas por falta de fonte oficial confirmada. Zeus Night Club foi retirado porque a página oficial vinculada promove uma comunidade paga de interação entre usuários.
- A página de marketing pública ainda usa “conexões” e informa dois registros no diretório. Alinhe o texto e o total aos 22 locais do app antes do reenvio.
- A política ainda não está publicada: `https://swingbrasilia.fun/privacidade` retorna 404. Publique `docs/PRIVACY_POLICY.md` nesse endereço.
- Atualize a classificação no App Store Connect para `Frequent` em temas maduros e override para 18+.
- Substitua as screenshots antigas pelo artifact do build 2 e revise-as no iPhone e no iPad Air 11.
- Confirme o titular do copyright antes de enviar.

## Notas de revisão

Olá,

O Swing Brasília é um guia editorial offline de Brasília. Não há perfis, busca de pessoas, matching, reservas ou pagamentos no app. A seleção dos locais é editorial e sem contrapartida financeira. O link externo do WhatsApp destina-se a informações e regras gerais; não é uma ferramenta de apresentação de pessoas. O app não oferece companhia remunerada.

Para testar:

1. Abra o app e confirme a idade (18+).
2. Navegue pela aba Início.
3. Abra a aba Explorar e toque em um local para ver a ficha e a fonte consultada.
4. Use a busca e os filtros (Casas, Motéis, Sex shops, Iniciantes).
5. Abra a aba Guia, use o checklist opcional e limpe as marcações locais.
6. Abra Regras, marque as duas confirmações e, se desejar, abra o grupo informativo no WhatsApp.

Não é necessário criar conta ou conceder permissões. Diretório e guia funcionam offline. Não há compras, anúncios pagos, tracking, perfis ou conteúdo gerado por usuários. Links externos abrem fontes públicas, e-mail ou o grupo informativo no WhatsApp.

Obrigado.

## Screenshots

Pasta: `store-kit/screenshots/iphone/`. As imagens atualmente nessa pasta são da versão anterior e devem ser substituídas pelo artifact do novo build; não as envie novamente. O workflow gera o slot iPhone de 6,5" em 1242×2688 px.

Ordem recomendada:

1. Início (proposta editorial completa).
2. Explorar (busca e filtros).
3. Ficha de local (fonte e status editorial).
4. Guia offline (consentimento e privacidade).
5. Checklist privado, sem conta ou compartilhamento.
6. Regras (finalidade informativa do canal externo).

O age gate é mantido como captura de QA, não como primeira imagem da loja.
