# App Store Submission Package — Swing Brasília

## App Information

- App name: `Swing Brasília`
- Subtitle: `Guia local 18+ de Brasília`
- Primary category: `Lifestyle`
- Secondary category: `Reference`
- Price: `Free`
- Copyright: `2026 <CONFIRMAR TITULAR>`
- Intended audience: `Adults (18+)`
- Bundle ID: `br.com.swingbrasilia.fun`
- App Store Connect ID: `6813728967`
- SKU: `swing-brasilia-casais`
- Version: `1.0` (build 1 rejeitado; preparar build 2)

## Promotional Text

Guia editorial offline de Brasília, com checklist privado sobre consentimento e privacidade.

## Description

Swing Brasília é um guia editorial offline de Brasília para adultos.

O app reúne um diretório local de estabelecimentos e conteúdos sobre consentimento, privacidade e consulta responsável às informações públicas.

Recursos:

- Diretório offline com busca e filtros por categoria.
- Ficha informativa com região, estado editorial e fonte consultada.
- Guia offline sobre consentimento e privacidade, com checklist pessoal opcional armazenado apenas no dispositivo.
- Regras do canal informativo externo, com aceite antes de abrir o WhatsApp.

O app não oferece perfis, busca de pessoas, matching, reservas, pagamentos ou intermediação de encontros ou companhia. A seleção editorial não é paga. O age gate confirma que o usuário tem 18 anos ou mais. Não há conteúdo explícito, conta, anúncios pagos, analytics ou transmissão de dados pessoais. As marcações do checklist e a confirmação de idade ficam somente no aparelho. O diretório e os conteúdos funcionam offline; links externos exigem conexão.

## Keywords

brasilia,guia,locais,consentimento,privacidade,editorial,adulto,cultura,referencia

## What's New

Guia editorial reorganizado para apresentar com clareza o diretório, o conteúdo de consentimento e as regras do canal informativo.

- Diretório offline com busca e filtros por categoria.
- Confirmação de idade 18+ na primeira abertura.
- Guia de consentimento e privacidade.
- Checklist de consulta segura salvo localmente.
- Regras claras para o canal informativo externo.

## URLs

- Support URL: `https://swingbrasilia.fun`
- Marketing URL: `https://swingbrasilia.fun`
- Privacy Policy URL: `https://swingbrasilia.fun/privacidade` (a URL retorna 404; publicar antes de reenviar)

## App Privacy

Selecione `Data Not Collected`.

O app não coleta, transmite, vende, compartilha ou usa dados pessoais em servidores. Não há conta, publicidade, analytics, rastreamento ou backend. A confirmação de idade e as marcações opcionais do checklist são armazenadas apenas no dispositivo (`UserDefaults`) e podem ser apagadas pelo usuário.

## Age Rating

Na classificação etária, selecione `Frequent` para `Mature or Suggestive Themes` e use `Override to a Higher Age Rating` para definir `18+`, conforme solicitado pela App Review. O age gate no app não substitui a classificação do App Store Connect.

## Export Compliance

Declare que o app não usa criptografia além da criptografia padrão fornecida pelo sistema operacional. O projeto já declara `ITSAppUsesNonExemptEncryption` como `false`.

## Content Rights

O app usa fotografias editoriais portadas do portal `swingbrasilia.fun`. Os créditos locais estão preenchidos em `docs/content/image-credits.json`; confirme que autorização e titularidade seguem válidas antes de reenviar.

## Review Notes

Olá,

O Swing Brasília é um guia editorial offline de Brasília. Não há perfis, busca de pessoas, matching, reservas ou pagamentos no app. A seleção dos locais é editorial e sem contrapartida financeira. O link externo do WhatsApp destina-se a informações e regras gerais; não é uma ferramenta de apresentação de pessoas. O app não oferece companhia remunerada.

Para testar:

1. Abra o app e confirme a idade (18+).
2. Navegue pela aba `Início`.
3. Abra `Explorar` e toque em um local para ver a ficha e a fonte consultada.
4. Use a busca e os filtros (Casas, Motéis, Sex shops, Iniciantes).
5. Abra `Guia` e teste o checklist opcional; use `Limpar marcações` para apagar o estado local.
6. Abra `Regras`, marque as duas confirmações e, se desejar, abra o grupo informativo no WhatsApp.

Não é necessário criar conta ou conceder permissões. Diretório e guia funcionam offline. Não há compras, anúncios pagos, tracking, perfis ou conteúdo gerado por usuários. Links externos abrem fontes públicas, e-mail ou o grupo informativo no WhatsApp.

Obrigado.

## Screenshot Set

Use screenshots capturadas do build final em iPhone real ou no Simulator. As capturas atuais em `store-kit/screenshots/iphone/` são da versão anterior; substitua-as pelas novas capturas reais antes do envio.

Ordem recomendada para o slot de iPhone 6,5":

1. Início com a proposta editorial completa.
2. Explorar com busca e filtros.
3. Ficha de local com fonte e status editorial.
4. Guia offline sobre consentimento e privacidade.
5. Checklist privado, sem conta ou compartilhamento.
6. Regras com a finalidade informativa do canal externo.

O workflow captura o slot iPhone de 6,5" em `1242x2688` pixels. Mantenha o age gate fora da primeira posição da página.

## Bloqueios conhecidos antes do reenvio

- A URL de privacidade retorna 404. Publique `docs/PRIVACY_POLICY.md` em `https://swingbrasilia.fun/privacidade` e confirme o acesso público em HTTPS.
- A validação local passa com 22 fichas e fontes de sites/perfis oficiais consultados. Eros Shop e Loulyta Boutique Sensual foram retiradas por falta de fonte oficial confirmada. Zeus Night Club foi retirado porque a página oficial vinculada promove uma comunidade paga de interação entre usuários. Confirme que cada fonte restante corresponde à ficha e à região exibida.
- A página de marketing pública ainda usa “conexões” e informa dois registros no diretório. Alinhe o texto e o total aos 22 locais do app.
- A classificação no App Store Connect precisa ser alterada para `Frequent` em temas maduros e override para 18+.
- As screenshots existentes pertencem ao build anterior; gere e revise o novo artifact antes do upload.

## Final Submission Checklist

- [ ] Novo build carregado e marcado `VALID` no App Store Connect.
- [ ] Selecionar o novo build para a versão 1.0.
- [ ] Enviar seis screenshots reais do app.
- [ ] Confirmar subtítulo, descrição, palavras-chave e URLs.
- [ ] Definir `Lifestyle` / `Reference` e preço gratuito.
- [ ] Completar o questionário de classificação etária (18+).
- [ ] Definir App Privacy como `Data Not Collected`.
- [ ] Responder export compliance.
- [ ] Confirmar direitos documentados em `docs/content/image-credits.json`.
- [ ] Publicar a política de privacidade na URL informada.
- [ ] Colar as review notes acima.
- [ ] Enviar para revisão.
