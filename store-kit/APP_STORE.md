# Kit de Submissão — App Store Connect

App: **Guia Brasília 18+** (antes "Swing Brasília")

Versão 1.0, build 3 (a versão com os builds anteriores foi rejeitada em 1.1.4, 2.3.6 e 4.3.0). Use este arquivo para preencher o App Store Connect. As capturas devem vir do artifact do build atual (workflow `iOS Screenshots`); não reutilize as da versão anterior.

## O que mudou desde a rejeição

| Motivo | Alteração no app / metadados |
|---|---|
| 1.1.4 Conteúdo questionável | Imagem de capa com pessoas e roupas sensuais trocada por uma cena de lounge sem pessoas. Nome, textos e ícone sem a palavra "swing". Removidos "comunidade", o link do grupo de WhatsApp e a categoria de sex shops (11 fichas). |
| 2.3.6 Metadados precisos | Capturas regeradas do build atual (antes mostravam abas "Comunidade" e "Tecnologia" que não existem). Descrição, palavras-chave e notas descrevem só o que o app faz. |
| 4.3.0 Spam | Conteúdo próprio: guia de consentimento e privacidade, checklist offline e fichas com fonte. Sem links para grupos externos. |

## Informações do App

- Nome: `Guia Brasília 18+`
- Subtítulo: `Guia local 18+ de Brasília`
- Categoria principal: `Lifestyle`
- Categoria secundária: `Reference`
- Preço: `Gratuito`
- Bundle ID: `br.com.swingbrasilia.fun` (identificador interno; não aparece para o usuário)
- Apple ID: `6813728967`
- SKU: `swing-brasilia-casais` (interno)
- Copyright: `2026 <CONFERIR titular>`
- Público: `Adultos (18+)`

## Texto promocional

Guia editorial offline de Brasília para adultos, com fontes à vista e um checklist privado sobre consentimento e privacidade.

## Descrição

Guia Brasília 18+ é um guia editorial e offline de Brasília para adultos.

O app reúne um diretório de estabelecimentos para o público adulto, como motéis, suítes e casas noturnas, e conteúdos sobre consentimento, privacidade e consulta responsável a informações públicas.

Recursos:

- Diretório offline com busca e filtros por categoria.
- Ficha informativa com região, estado editorial e a fonte consultada (site ou perfil oficial).
- Guia offline sobre consentimento e privacidade.
- Checklist opcional de consulta segura, salvo apenas no seu aparelho.

O app não oferece perfis, busca de pessoas, mensagens, grupos, reservas, pagamentos nem intermediação de encontros ou companhia. A seleção é editorial e não é paga. Não há conteúdo explícito, conta, anúncios, analytics ou envio de dados pessoais. A confirmação de idade e as marcações do checklist ficam somente no aparelho. Links externos abrem fontes públicas e exigem conexão.

## Palavras-chave

brasilia,guia,locais,motel,suites,consentimento,privacidade,editorial,adulto,referencia

## Novidades desta versão

Versão revisada do guia editorial.

- Novo nome e identidade visual.
- Diretório offline com busca e filtros.
- Guia de consentimento e privacidade.
- Checklist de consulta segura salvo localmente.
- Aba "Sobre" com os princípios editoriais e contato.

## URLs

- Suporte: `https://www.swingbrasilia.fun`
- Marketing: `https://www.swingbrasilia.fun`
- Política de privacidade: `https://socialbot114-cell.github.io/swing-brasilia-ios/` *(publicada via GitHub Pages a partir de `site-privacidade/index.html`; atualizar o texto em `docs/PRIVACY_POLICY.md` e regenerar a página quando mudar)*

## Privacidade

Selecione `Data Not Collected`. O app não tem conta, analytics, publicidade ou backend. A confirmação de idade e as marcações do checklist ficam no aparelho e podem ser apagadas pelo usuário. Abrir fontes ou e-mail leva o usuário a serviços externos.

## Classificação etária

Em `Mature or Suggestive Themes`, selecione `Frequent` e use `Override to a Higher Age Rating` para definir `18+`. O age gate do app não substitui a classificação do App Store Connect.

## Conformidade de exportação

Declare que o app não usa criptografia além da padrão do sistema (`ITSAppUsesNonExemptEncryption = false`).

## Direitos de conteúdo

As imagens estão listadas, com autoria e autorização, em `docs/content/image-credits.json`.

## ⚠️ Pendências antes de reenviar

- Informar no App Store Connect a URL da política: `https://socialbot114-cell.github.io/swing-brasilia-ios/` (já publicada e respondendo 200 em HTTPS).
- Alterar o **nome do app** para `Guia Brasília 18+` e conferir subtítulo, descrição e palavras-chave acima no App Store Connect.
- Atualizar a classificação etária (`Frequent` + override 18+).
- Substituir **todas** as capturas pelas do build atual e remover as antigas.
- Selecionar o build 3 (ou o mais recente `VALID`) na versão 1.0.
- A página pública `swingbrasilia.fun` ainda usa a identidade antiga ("Swing", "conexões", 2 registros). Revisores abrem essa URL; alinhe o texto (ver `docs/MARKETING_SITE_ALIGNMENT.md`).
- Confirmar o titular do copyright.

## Notas de revisão

Olá,

O Guia Brasília 18+ (antes "Swing Brasília") é um guia editorial e offline de Brasília para adultos. Não há perfis, busca de pessoas, mensagens, grupos, reservas, pagamentos ou conteúdo gerado por usuários. A seleção dos locais é editorial e sem contrapartida financeira.

Alterações desde a revisão anterior: removemos a categoria de sex shops, o link do grupo de WhatsApp e a seção de comunidade; trocamos a imagem de capa por uma cena sem pessoas; renomeamos o app; e as capturas de tela agora correspondem ao build enviado.

Para testar:

1. Abra o app e confirme a idade (18+).
2. Em `Início`, veja a apresentação do guia.
3. Em `Explorar`, use a busca e os filtros (Casas, Motéis, Iniciantes) e toque em um local para ver a ficha e a fonte consultada.
4. Em `Guia`, leia o conteúdo sobre consentimento e abra o checklist opcional (use `Limpar marcações` para apagar).
5. Em `Sobre`, veja os princípios editoriais e o contato.

Não é necessário criar conta nem conceder permissões. Tudo funciona offline; links externos abrem fontes públicas ou o e-mail.

Obrigado.

## Resposta ao Resolution Center (colar ao reenviar)

Obrigado pela análise. Segue o que foi corrigido neste envio:

- **1.1.4:** removemos a categoria de sex shops, o link do grupo externo e a seção de comunidade; substituímos a imagem de capa por uma cena sem pessoas; renomeamos o app. O app não contém conteúdo explícito e tem classificação etária 18+.
- **2.3.6:** capturas de tela, nome, descrição e palavras-chave foram atualizados para refletir exatamente o app enviado.
- **4.3.0:** o app é um guia editorial com conteúdo próprio (guia de consentimento e privacidade, checklist offline e fichas com fonte consultada). Não é uma variação de outro app nosso. *(Confirme que este é o único app seu com este conteúdo antes de enviar esta frase.)*

## Capturas de tela

Pasta: `store-kit/screenshots/iphone/`. O workflow `iOS Screenshots` gera o slot de 6,5" em 1242×2688 px.

Ordem recomendada:

1. Início (apresentação do guia).
2. Explorar (busca e filtros).
3. Ficha de local (fonte e estado editorial).
4. Guia (consentimento e privacidade).
5. Checklist privado, sem conta.
6. Sobre (princípios editoriais).

O age gate fica fora da primeira posição.
