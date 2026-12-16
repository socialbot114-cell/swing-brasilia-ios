import SwiftUI

struct SafetyChecklistView: View {
    @StateObject private var checklist = SafetyChecklistStore()

    private var completedCount: Int {
        checklist.completedCount
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    introduction
                    progress
                    checklistItems
                    resetButton
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .safeAreaPadding(.bottom, 96)
            .background(SwingTheme.Palette.background)
            .navigationTitle("Checklist")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var introduction: some View {
        VStack(alignment: .leading, spacing: 10) {
            Eyebrow(text: "Privado · offline · opcional")
            Text("Consulte as informações com calma.")
                .font(.title2.weight(.bold).leading(.tight))
                .foregroundStyle(SwingTheme.Palette.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            Text("Use esta lista como lembrete pessoal. As marcações ficam somente neste dispositivo e não são enviadas nem compartilhadas.")
                .font(.subheadline)
                .foregroundStyle(SwingTheme.Palette.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var progress: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("\(completedCount) de \(SafetyChecklistItem.allCases.count) concluídos")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(SwingTheme.Palette.textPrimary)
            ProgressView(value: Double(completedCount), total: Double(SafetyChecklistItem.allCases.count))
                .tint(SwingTheme.Palette.brandAction)
                .accessibilityLabel("Progresso do checklist")
                .accessibilityValue("\(completedCount) de \(SafetyChecklistItem.allCases.count) concluídos")
        }
        .padding(16)
        .swingCard()
    }

    private var checklistItems: some View {
        VStack(spacing: 12) {
            ForEach(Array(SafetyChecklistItem.allCases.enumerated()), id: \.offset) { index, item in
                Toggle(
                    isOn: Binding(
                        get: { checklist.isCompleted(item) },
                        set: { checklist.setCompleted($0, for: item) }
                    )
                ) {
                    HStack(alignment: .top, spacing: 10) {
                        Text(String(format: "%02d", index + 1))
                            .font(.caption.weight(.bold))
                            .foregroundStyle(SwingTheme.Palette.brand)
                        VStack(alignment: .leading, spacing: 5) {
                            Text(item.title)
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(SwingTheme.Palette.textPrimary)
                            Text(item.detail)
                                .font(.caption)
                                .foregroundStyle(SwingTheme.Palette.textSecondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .tint(SwingTheme.Palette.brand)
                .accessibilityHint("Marca ou desmarca este lembrete privado")
                .padding(16)
                .swingCard()
            }
        }
    }

    private var resetButton: some View {
        Button("Limpar marcações", role: .destructive) {
            checklist.clear()
        }
        .font(.subheadline.weight(.medium))
        .frame(maxWidth: .infinity, alignment: .center)
        .disabled(completedCount == 0)
        .accessibilityHint("Apaga as marcações armazenadas localmente neste dispositivo")
    }
}
