import SwiftUI

struct GuideView: View {
    @State private var showsChecklistForCapture = false
    @State private var hasAppliedChecklistCapture = false

    private let sections: [(title: String, text: String)] = [
        (
            "Consentimento contínuo",
            "Consentimento deve ser livre, claro e específico. Pode ser revisto ou retirado a qualquer momento, sem pressão ou necessidade de justificativa."
        ),
        (
            "Conversa e limites",
            "Antes de qualquer experiência, conversem sobre expectativas, limites e sinais para pausar. Cada pessoa decide o que é confortável para si."
        ),
        (
            "Privacidade",
            "Não fotografe, grave ou compartilhe conversas e informações que identifiquem alguém sem autorização explícita."
        ),
        (
            "Consulta aos locais",
            "As fichas identificam a fonte e o estado editorial. Registros marcados como não verificados precisam ser confirmados diretamente com o estabelecimento."
        ),
        (
            "O que o app não faz",
            "Este é um guia editorial. O app não oferece perfis, busca de pessoas, combinações de encontros, reservas ou contratação de companhia."
        )
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    introduction
                    sectionsList
                    checklistLink
                    actions
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .safeAreaPadding(.bottom, 96)
            .background(SwingTheme.Palette.background)
            .navigationTitle("Guia")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(isPresented: $showsChecklistForCapture) {
                SafetyChecklistView()
            }
#if DEBUG
            .onAppear {
                if ProcessInfo.processInfo.environment["SWING_CHECKLIST"] == "1",
                   !hasAppliedChecklistCapture {
                    hasAppliedChecklistCapture = true
                    showsChecklistForCapture = true
                }
            }
#endif
        }
    }

    private var introduction: some View {
        VStack(alignment: .leading, spacing: 10) {
            Eyebrow(text: "Conteúdo editorial · 18+")
            Text("Informação para escolhas conscientes.")
                .font(.title2.weight(.bold).leading(.tight))
                .foregroundStyle(SwingTheme.Palette.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            Text("Orientações gerais sobre consentimento, privacidade e consulta ao diretório local. O conteúdo funciona offline.")
                .font(.subheadline)
                .foregroundStyle(SwingTheme.Palette.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var sectionsList: some View {
        VStack(spacing: 12) {
            ForEach(Array(sections.enumerated()), id: \.offset) { index, section in
                VStack(alignment: .leading, spacing: 8) {
                    HStack(alignment: .firstTextBaseline, spacing: 10) {
                        Text(String(format: "%02d", index + 1))
                            .font(.caption.weight(.bold))
                            .foregroundStyle(SwingTheme.Palette.brand)
                        Text(section.title)
                            .font(.headline)
                            .foregroundStyle(SwingTheme.Palette.textPrimary)
                    }
                    Text(section.text)
                        .font(.subheadline)
                        .foregroundStyle(SwingTheme.Palette.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(16)
                .swingCard()
            }
        }
    }

    private var actions: some View {
        VStack(spacing: 12) {
            NavigationLink {
                DirectoryView()
            } label: {
                Text("Consultar o diretório")
            }
            .buttonStyle(PrimaryButtonStyle())

            NavigationLink {
                RulesView()
            } label: {
                Text("Ler as regras da comunidade")
            }
            .buttonStyle(SecondaryButtonStyle())
        }
    }

    private var checklistLink: some View {
        NavigationLink {
            SafetyChecklistView()
        } label: {
            VStack(alignment: .leading, spacing: 8) {
                Eyebrow(text: "Ferramenta privada · offline")
                HStack(spacing: 12) {
                    Image(systemName: "checklist")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(SwingTheme.Palette.brand)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Checklist de consulta segura")
                            .font(.headline)
                            .foregroundStyle(SwingTheme.Palette.textPrimary)
                        Text("Salvo apenas neste dispositivo")
                            .font(.caption)
                            .foregroundStyle(SwingTheme.Palette.textSecondary)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(SwingTheme.Palette.brand)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .swingCard()
        }
        .buttonStyle(.plain)
        .accessibilityHint("Abre um checklist offline privado, sem conta ou compartilhamento")
    }
}
