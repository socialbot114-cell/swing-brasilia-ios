import SwiftUI

struct RulesView: View {
    @Environment(\.openURL) private var openURL

    @State private var confirmedAge = false
    @State private var acceptedRules = false

    private let rules = [
        "O grupo é informativo e moderado; não é uma ferramenta para apresentar pessoas ou formar pares.",
        "Não ofereça nem solicite companhia remunerada, pagamentos ou presentes em troca de companhia.",
        "Consentimento é obrigatório e pode ser retirado a qualquer momento.",
        "Nunca compartilhe imagens, contatos ou conversas sem autorização.",
        "Não toleramos assédio, abordagem insistente, discurso de ódio ou exposição.",
        "Qualquer referência sexualizada a menores é proibida e será denunciada.",
        "Não publique ofertas comerciais ou anúncios de companhia neste canal."
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    hero
                    rulesList
                    acceptCard
                }
                .padding(20)
            }
            .safeAreaPadding(.bottom, 96)
            .background(SwingTheme.Palette.background)
            .navigationTitle("Regras")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 10) {
            Eyebrow(text: "Regras da comunidade")
            Text("Informação e respeito vêm primeiro.")
                .font(.title2.weight(.bold).leading(.tight))
                .foregroundStyle(SwingTheme.Palette.textPrimary)
            Text("O grupo externo ao app é destinado a informações gerais e regras. Não é um serviço de encontros, não apresenta pessoas e não oferece companhia remunerada.")
                .font(.subheadline)
                .foregroundStyle(SwingTheme.Palette.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var rulesList: some View {
        VStack(spacing: 10) {
            ForEach(Array(rules.enumerated()), id: \.offset) { index, rule in
                HStack(alignment: .top, spacing: 12) {
                    Text(String(format: "%02d", index + 1))
                        .font(.caption.weight(.bold))
                        .foregroundStyle(SwingTheme.Palette.brand)
                    Text(rule)
                        .font(.subheadline)
                        .foregroundStyle(SwingTheme.Palette.textPrimary)
                    Spacer()
                }
                .padding(16)
                .swingCard()
            }
        }
    }

    private var acceptCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Eyebrow(text: "Canal informativo externo")
            Text("Você decide se quer abrir o WhatsApp.")
                .font(.headline)
                .foregroundStyle(SwingTheme.Palette.textPrimary)
            Text("A participação no grupo é opcional. O app não cria perfis nem combina encontros; o link abre um serviço de terceiros sujeito às regras do WhatsApp.")
                .font(.subheadline)
                .foregroundStyle(SwingTheme.Palette.textSecondary)
                .fixedSize(horizontal: false, vertical: true)

            Toggle(isOn: $confirmedAge) {
                Text("Confirmo que tenho 18 anos ou mais.")
                    .font(.subheadline)
                    .foregroundStyle(SwingTheme.Palette.textPrimary)
            }
            .tint(SwingTheme.Palette.brand)

            Toggle(isOn: $acceptedRules) {
                Text("Li e aceito as regras da comunidade.")
                    .font(.subheadline)
                    .foregroundStyle(SwingTheme.Palette.textPrimary)
            }
            .tint(SwingTheme.Palette.brand)

            Button {
                openURL(AppConfig.communityWhatsAppURL)
            } label: {
                Label("Abrir grupo informativo", systemImage: "arrow.up.right")
            }
            .buttonStyle(PrimaryButtonStyle())
            .disabled(!(confirmedAge && acceptedRules))
            .opacity(confirmedAge && acceptedRules ? 1 : 0.45)

            Text("O WhatsApp só é aberto após confirmar 18 anos e aceitar as regras.")
                .font(.caption2)
                .foregroundStyle(SwingTheme.Palette.textSecondary)
        }
        .padding(18)
        .swingCard()
    }
}
