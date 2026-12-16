# Swing Brasília — iOS

Guia editorial offline de Brasília para adultos. Reúne um diretório local, conteúdos sobre consentimento e privacidade e regras de um canal informativo externo. O app não oferece perfis nem ferramentas para combinar encontros; não exige conta, não exibe anúncios pagos e não coleta dados pessoais.

- Bundle identifier: `br.com.swingbrasilia.fun`
- App Store Connect ID: `6813728967`
- Team: `SRN7AW424S`
- iOS 17+, app para iPhone, classificação 18+ (age gate na primeira abertura)

## Telas

- **Início** — proposta editorial, atalhos para o guia e prévia do diretório.
- **Explorar** — diretório offline de 22 locais com busca e filtros (casas, motéis, sex shops, iniciantes).
- **Guia** — conteúdo offline sobre consentimento, privacidade e consulta aos locais, com checklist opcional privado salvo no aparelho.
- **Regras** — regras do canal informativo externo, com aceite consciente antes de abrir o WhatsApp.

O conteúdo e o diretório funcionam offline. Links externos para fontes e WhatsApp precisam de conexão e abrem serviços de terceiros.

## Desenvolvimento (macOS)

```sh
brew install xcodegen
cd iosApp
xcodegen generate
xcodebuild -project SwingBrasilia.xcodeproj -scheme SwingBrasilia \
  -sdk iphonesimulator -configuration Debug build CODE_SIGNING_ALLOWED=NO
```

No Linux, valide o conteúdo com `python3 scripts/validate_content.py`.

## Estrutura

- `iosApp/` — app SwiftUI + XcodeGen (`project.yml`), `Sources/`, `Resources/` e `Tests/`.
- `scripts/` — validação de conteúdo e criação de bundle/cert/profile no App Store Connect.
- `.github/workflows/` — `ios.yml` (build/test) e `ios-release.yml` (TestFlight).
- `docs/` — pacote de submissão, captura de screenshots e créditos de imagem.

## CI / TestFlight

Os segredos do repositório (`APPLE_API_KEY_P8`, `APPLE_API_KEY_ID`, `APPLE_API_ISSUER_ID`, `APPLE_DISTRIBUTION_CERT`, `APPLE_DISTRIBUTION_KEY`, `APPLE_PROVISIONING_PROFILE`) são usados pelo `ios-release.yml`, que arquiva, exporta e envia o IPA ao TestFlight via `altool`.
