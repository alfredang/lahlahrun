import SwiftUI

/// The LahLah family look: warm paper, dark ink and one ember accent, with white cards.
///
/// The app forces `.light` appearance (see `RunTrackGPSApp`), so these are fixed
/// sRGB values rather than semantic system colors — the previous all-black look
/// came from `Color(.systemBackground)` following the device's dark mode. Use
/// `Theme.canvas` for screen backgrounds and `Theme.card` for raised surfaces.
enum Theme {

    /// Warm light-grey page background.
    static let canvas = Color(red: 0.953, green: 0.945, blue: 0.922)      // #F3F1EB
    /// Raised surface (cards, rows, sheets).
    static let card = Color.white
    /// A slightly tinted surface for nested/secondary fills inside a card.
    static let cardMuted = Color(red: 0.988, green: 0.984, blue: 0.973)   // #FCFBF8

    /// Primary brand accent. Follows the palette chosen in Settings (default the
    /// LahLah ember, #E8743B) — computed rather than `let` so every view
    /// picks up a theme change immediately.
    static var accent: Color { AppSettings.shared.accentTheme.color }
    /// Deep ink used for headline text on the light canvas.
    static let ink = Color(red: 0.11, green: 0.106, blue: 0.098)           // #1C1B19
    /// Muted secondary text.
    static let inkSecondary = Color(red: 0.42, green: 0.41, blue: 0.38)     // #6B6961

    /// Supporting hues for status chips and stats.
    static let success = Color(red: 0.180, green: 0.667, blue: 0.400)     // #2EAA66
    static let warning = Color(red: 0.945, green: 0.686, blue: 0.192)     // #F1AF31
    static let danger  = Color(red: 0.878, green: 0.267, blue: 0.267)     // #E04444
    static let info    = Color(red: 0.204, green: 0.478, blue: 0.902)     // #347AE6

    /// The brand ember, fixed (the logo ring keeps it whatever accent is chosen).
    static let ember = Color(red: 0.91, green: 0.455, blue: 0.231)     // #E8743B

    /// Standard corner radius for cards.
    static let cornerRadius: CGFloat = 18
    /// Soft ambient shadow used by `.cardStyle()`.
    static let shadow = Color.black.opacity(0.06)
}

// MARK: - Reusable surface styling

extension View {

    /// Wraps the view in the standard white elevated card.
    func cardStyle(padding: CGFloat = 16,
                   cornerRadius: CGFloat = Theme.cornerRadius) -> some View {
        self
            .padding(padding)
            .background(Theme.card, in: RoundedRectangle(cornerRadius: cornerRadius,
                                                        style: .continuous))
            .shadow(color: Theme.shadow, radius: 10, x: 0, y: 4)
    }

    /// Applies the warm-grey page canvas behind the view.
    func canvasBackground() -> some View {
        self.background(Theme.canvas.ignoresSafeArea())
    }
}

// MARK: - Logo

/// The logo: a runner inside an ember ring, as on the app icon.
struct LahLahMark: View {
    var size: CGFloat = 60

    var body: some View {
        Image(systemName: "figure.run")
            .font(.system(size: size * 0.48, weight: .bold))
            .foregroundStyle(Theme.ink)
            .frame(width: size, height: size)
            .background(.white, in: Circle())
            .overlay { Circle().strokeBorder(Theme.ember, lineWidth: max(1.5, size * 0.07)) }
            .accessibilityHidden(true)
    }
}
