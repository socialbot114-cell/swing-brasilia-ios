import Foundation

enum VenueCategory: String, Codable, CaseIterable, Hashable {
    case casa = "Casa liberal"
    case motel = "Motel e suíte"
    case sexShop = "Sex shop e boutique"

    var label: String { rawValue }
}

enum VenueTheme: String, Codable, Hashable {
    case red
    case ivory
}

struct VenueCoordinate: Codable, Hashable {
    let latitude: Double
    let longitude: Double
}

struct Venue: Identifiable, Codable, Hashable {
    private static let searchHosts: Set<String> = [
        "google.com", "www.google.com", "google.com.br", "www.google.com.br",
        "bing.com", "www.bing.com", "duckduckgo.com", "www.duckduckgo.com",
        "search.yahoo.com"
    ]

    let slug: String
    let name: String
    let region: String
    let area: String
    let category: VenueCategory
    let summary: String
    let coordinates: VenueCoordinate
    let logo: String?
    let theme: VenueTheme
    let status: String
    let updatedAt: String
    let sourceLabel: String
    let sourceUrl: String
    let newcomerFriendly: Bool
    let gallery: [String]
    let editorialSignals: [String]
    let notes: [String]
    let featured: Bool

    var id: String { slug }

    var usesSearchResultAsSource: Bool {
        guard let source = URLComponents(string: sourceUrl) else { return false }
        guard let host = source.host?.lowercased(), Self.searchHosts.contains(host) else { return false }
        return source.path == "/search" || source.path == "/"
    }

    var sourceStatusText: String {
        if usesSearchResultAsSource {
            return "Busca pública · não verificada"
        }
        if editorialSignals.contains(where: { $0.localizedCaseInsensitiveContains("não verificado") }) {
            return "Registro não verificado"
        }
        return "Fonte oficial consultada"
    }

    var sourceActionTitle: String {
        if usesSearchResultAsSource {
            return "Abrir pesquisa pública ↗"
        }
        return sourceLabel == "Instagram oficial" ? "Abrir perfil oficial ↗" : "Abrir site oficial ↗"
    }

    enum CodingKeys: String, CodingKey {
        case slug, name, region, area, category, summary, coordinates
        case logo, theme, status, updatedAt, sourceLabel, sourceUrl
        case newcomerFriendly, gallery, editorialSignals, notes
        case featured
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        slug = try container.decode(String.self, forKey: .slug)
        name = try container.decode(String.self, forKey: .name)
        region = try container.decode(String.self, forKey: .region)
        area = try container.decode(String.self, forKey: .area)
        category = try container.decode(VenueCategory.self, forKey: .category)
        summary = try container.decode(String.self, forKey: .summary)
        coordinates = try container.decode(VenueCoordinate.self, forKey: .coordinates)
        logo = try container.decodeIfPresent(String.self, forKey: .logo)
        theme = try container.decode(VenueTheme.self, forKey: .theme)
        status = try container.decode(String.self, forKey: .status)
        updatedAt = try container.decode(String.self, forKey: .updatedAt)
        sourceLabel = try container.decode(String.self, forKey: .sourceLabel)
        sourceUrl = try container.decode(String.self, forKey: .sourceUrl)
        newcomerFriendly = try container.decode(Bool.self, forKey: .newcomerFriendly)
        gallery = try container.decode([String].self, forKey: .gallery)
        editorialSignals = try container.decode([String].self, forKey: .editorialSignals)
        notes = try container.decode([String].self, forKey: .notes)
        featured = try container.decodeIfPresent(Bool.self, forKey: .featured) ?? false
    }
}
