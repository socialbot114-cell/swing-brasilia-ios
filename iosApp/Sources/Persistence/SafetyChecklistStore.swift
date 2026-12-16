import Combine
import Foundation

enum SafetyChecklistItem: String, CaseIterable, Identifiable {
    case source
    case rules
    case boundaries
    case privacy
    case returnPlan = "return-plan"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .source: return "Conferi a fonte"
        case .rules: return "Li as regras do local"
        case .boundaries: return "Revisei meus limites"
        case .privacy: return "Vou preservar a privacidade"
        case .returnPlan: return "Planejei minha volta"
        }
    }

    var detail: String {
        switch self {
        case .source:
            return "Vou confirmar endereço, horário e informações atuais diretamente com o estabelecimento."
        case .rules:
            return "Regras e condições podem variar entre estabelecimentos e eventos."
        case .boundaries:
            return "Posso pausar, mudar de ideia ou encerrar qualquer experiência a qualquer momento."
        case .privacy:
            return "Não vou fotografar, gravar ou compartilhar informações de outras pessoas sem autorização."
        case .returnPlan:
            return "Vou escolher uma forma independente e segura de retornar."
        }
    }
}

final class SafetyChecklistStore: ObservableObject {
    @Published private(set) var completedItems: Set<SafetyChecklistItem>

    private let defaults: UserDefaults
    private static let keyPrefix = "swing.safety-checklist"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        completedItems = Set(
            SafetyChecklistItem.allCases.filter { defaults.bool(forKey: Self.key(for: $0)) }
        )
    }

    var completedCount: Int { completedItems.count }

    func isCompleted(_ item: SafetyChecklistItem) -> Bool {
        completedItems.contains(item)
    }

    func setCompleted(_ completed: Bool, for item: SafetyChecklistItem) {
        guard isCompleted(item) != completed else { return }
        defaults.set(completed, forKey: Self.key(for: item))
        if completed {
            completedItems.insert(item)
        } else {
            completedItems.remove(item)
        }
    }

    func clear() {
        for item in SafetyChecklistItem.allCases {
            defaults.removeObject(forKey: Self.key(for: item))
        }
        completedItems.removeAll()
    }

    private static func key(for item: SafetyChecklistItem) -> String {
        "\(keyPrefix).\(item.rawValue)"
    }
}
