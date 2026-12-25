import SwiftUI

struct AboutView: View {
    @Environment(\.openURL) private var openURL

    private let principles = [
        "O guia é editorial e informativo: reúne dados públicos de estabelecimentos de Brasília.",
        "Cada ficha indica a fonte consultada e o estado editorial do registro.",
        "A seleção é editorial. Não há pagamento por destaque nem anúncios.",
        "O app não tem perfis, busca de pessoas, mensagens, reservas ou pagamentos.",
        "O conteúdo é destinado a maiores de 18 anos.",
        "Nenhum dado pessoal é coletado ou enviado; a confirmação de idade e o checklist ficam apenas neste aparelho."
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    header
                    principlesList
                    contactCard
                }
                .padding(20)
            }
            .safeAreaPadding(.bottom, 96)
            .background(SwingTheme.Palette.background)
            .navigationTitle("Sobre")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 10) {
            Eyebrow(text: "Como o guia funciona")
            Text("Informação clara, com a fonte à vista.")
                .font(.title2.weight(.bold).leading(.tight))
                .foregroundStyle(SwingTheme.Palette.textPrimary)
            Text("O \(AppConfig.appName) é um guia local de consulta. Ele não intermedia encontros nem apresenta pessoas.")
                .font(.subheadline)
                .foregroundStyle(SwingTheme.Palette.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var principlesList: some View {
        VStack(spacing: 10) {
            ForEach(Array(principles.enumerated()), id: \.offset) { index, principle in
                HStack(alignment: .top, spacing: 12) {
                    Text(String(format: "%02d", index + 1))
                        .font(.caption.weight(.bold))
                        .foregroundStyle(SwingTheme.Palette.brand)
                    Text(principle)
                        .font(.subheadline)
                        .foregroundStyle(SwingTheme.Palette.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                    Spacer()
                }
                .padding(16)
                .swingCard()
            }
        }
    }

    private var contactCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Eyebrow(text: "Contato")
            Text("Encontrou um erro ou quer corrigir um registro?")
                .font(.headline)
                .foregroundStyle(SwingTheme.Palette.textPrimary)
            Text("Escreva para a equipe editorial. Pedidos de correção ou remoção de fichas são analisados por e-mail.")
                .font(.subheadline)
                .foregroundStyle(SwingTheme.Palette.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
            Button {
                if let mail = URL(string: "mailto:\(AppConfig.contactEmail)") {
                    openURL(mail)
                }
            } label: {
                Label("Enviar e-mail", systemImage: "envelope")
            }
            .buttonStyle(PrimaryButtonStyle())
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .swingCard()
    }
}
