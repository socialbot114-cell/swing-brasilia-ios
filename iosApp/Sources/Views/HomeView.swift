import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var catalog: VenueCatalog

    private let starters = [
        "Quero começar pelo guia",
        "Quero entender consentimento",
        "Quero consultar os locais",
        "Quero saber como o guia funciona"
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 40) {
                    hero
                    intro
                    guidePreview
                }
                .frame(maxWidth: .infinity)
            }
            .safeAreaPadding(.bottom, 96)
            .background(SwingTheme.Palette.background)
            .toolbar {
                ToolbarItem(placement: .principal) { Brand() }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var hero: some View {
        GeometryReader { geometry in
            ZStack(alignment: .bottomLeading) {
                SwingImage.view("lounge.png")
                    .resizable()
                    .scaledToFill()
                    .frame(width: geometry.size.width, height: 560)
                    .clipped()
                    .accessibilityHidden(true)
                LinearGradient(
                    colors: [.clear, SwingTheme.Palette.overlay],
                    startPoint: .center, endPoint: .bottom
                )
                VStack(alignment: .leading, spacing: 14) {
                    Eyebrow(text: "Guia editorial · Brasília")
                        .foregroundStyle(.white)
                    Text("Um guia local, para decidir com calma.")
                        .font(.system(.largeTitle, design: .serif, weight: .bold))
                        .foregroundStyle(.white)
                        .fixedSize(horizontal: false, vertical: true)
                    Text("Informação sobre espaços, consentimento e privacidade em Brasília.")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.9))
                        .fixedSize(horizontal: false, vertical: true)
                    NavigationLink {
                        DirectoryView()
                    } label: {
                        Text("Explorar locais")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(SwingTheme.Palette.brand)
                            .padding(.vertical, 13)
                            .padding(.horizontal, 24)
                            .background(SwingTheme.Palette.background)
                            .clipShape(Capsule())
                    }
                    NavigationLink {
                        GuideView()
                    } label: {
                        Text("Ler o guia de consentimento ↗")
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(.white)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 24)
            }
            .frame(width: geometry.size.width, height: 560)
        }
        .frame(height: 560)
        .overlay(alignment: .topTrailing) {
            Text("18+")
                .font(.caption.weight(.black))
                .foregroundStyle(SwingTheme.Palette.brand)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(SwingTheme.Palette.background)
                .overlay(Capsule().stroke(SwingTheme.Palette.champagne, lineWidth: 1))
                .clipShape(Capsule())
                .padding(16)
        }
    }

    private var intro: some View {
        VStack(alignment: .leading, spacing: 18) {
            Eyebrow(text: "Informação para adultos")
            Text("Conheça o guia antes de decidir.")
                .font(.title2.weight(.bold).leading(.tight))
                .foregroundStyle(SwingTheme.Palette.textPrimary)
            Text("Consulte informações locais e conteúdos sobre consentimento e privacidade. O app não oferece perfis nem ferramentas para combinar encontros.")
                .font(.subheadline)
                .foregroundStyle(SwingTheme.Palette.textSecondary)
            VStack(spacing: 10) {
                ForEach(Array(starters.enumerated()), id: \.offset) { index, item in
                    NavigationLink {
                        if index == 2 {
                            DirectoryView()
                        } else if index == 3 {
                            AboutView()
                        } else {
                            GuideView()
                        }
                    } label: {
                        HStack {
                            Text("0\(index + 1)")
                                .font(.caption.weight(.bold))
                                .foregroundStyle(SwingTheme.Palette.brand)
                            Text(item)
                                .font(.subheadline.weight(.medium))
                                .foregroundStyle(SwingTheme.Palette.textPrimary)
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.caption.weight(.bold))
                                .foregroundStyle(SwingTheme.Palette.brand)
                        }
                        .padding(16)
                        .swingCard()
                    }
                }
            }
        }
        .padding(.horizontal, 20)
    }

    private var guidePreview: some View {
        VStack(alignment: .leading, spacing: 18) {
            Eyebrow(text: "Diretório local")
            Text("Locais com informação e contexto.")
                .font(.title2.weight(.bold).leading(.tight))
                .foregroundStyle(SwingTheme.Palette.textPrimary)
            if let featured = catalog.featuredVenue {
                NavigationLink {
                    VenueDetailView(venue: featured)
                } label: {
                    VenueCard(venue: featured)
                }
                .buttonStyle(.plain)
            }
            NavigationLink {
                DirectoryView()
            } label: {
                Text("Ver todos os lugares")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(SwingTheme.Palette.brand)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(SecondaryButtonStyle())
        }
        .padding(.horizontal, 20)
    }
}

struct VenueCard: View {
    let venue: Venue

    var body: some View {
        HStack(spacing: 14) {
            if let logo = venue.logo {
                SwingImage.view(logo)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 64, height: 64)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .accessibilityHidden(true)
            } else {
                RoundedRectangle(cornerRadius: 12)
                    .fill(SwingTheme.Palette.surfaceMuted)
                    .frame(width: 64, height: 64)
                    .overlay(
                        Text("DF")
                            .font(.caption.weight(.black))
                            .foregroundStyle(SwingTheme.Palette.brand)
                    )
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(venue.category.rawValue.uppercased())
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(SwingTheme.Palette.brand)
                Text(venue.name)
                    .font(.headline)
                    .foregroundStyle(SwingTheme.Palette.textPrimary)
                Text("\(venue.region) · DF")
                    .font(.caption)
                    .foregroundStyle(SwingTheme.Palette.textSecondary)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption.weight(.bold))
                .foregroundStyle(SwingTheme.Palette.brand)
        }
        .padding(14)
        .swingCard()
        .accessibilityElement(children: .combine)
        .accessibilityHint("Abre a ficha editorial do local")
    }
}
