import SwiftUI

/// About tab (Tertiary Infotech house style): app card, developer card with a
/// website link, and the app version read from the bundle.
struct AboutView: View {
    private let developerURL = URL(string: "https://www.tertiaryinfotech.com")!

    private var versionString: String {
        let info = Bundle.main.infoDictionary
        let short = info?["CFBundleShortVersionString"] as? String ?? "1.0"
        let build = info?["CFBundleVersion"] as? String ?? "1"
        return "\(short) (\(build))"
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // App card
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 12) {
                            LahLahMark(size: 48)
                            Text("LahLah Run").font(.title2.bold())
                        }
                        Text("Track your outdoor runs by GPS with a live route map, preset and custom "
                             + "distance goals, voice commands, spoken progress feedback, and calorie tracking.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(18)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Theme.card,
                                in: RoundedRectangle(cornerRadius: 18, style: .continuous))

                    // Developer card
                    Text("DEVELOPER")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                    VStack(alignment: .leading, spacing: 0) {
                        Label("Tertiary Infotech Academy Pte Ltd", systemImage: "building.2.fill")
                            .padding(.vertical, 14)
                        Divider()
                        Link(destination: developerURL) {
                            Label("tertiaryinfotech.com", systemImage: "globe")
                        }
                        .padding(.vertical, 14)
                        Divider()
                        Link(destination: URL(string: "https://www.tertiaryinfotech.com/privacy")!) {
                            Label("Privacy Policy", systemImage: "hand.raised")
                        }
                        .padding(.vertical, 14)
                        Divider()
                        Link(destination: URL(string: "https://www.tertiaryinfotech.com/terms")!) {
                            Label("Terms of Use", systemImage: "doc.text")
                        }
                        .padding(.vertical, 14)
                    }
                    .padding(.horizontal, 16)
                    .background(Theme.card,
                                in: RoundedRectangle(cornerRadius: 18, style: .continuous))

                    // Version
                    HStack {
                        Text("Version")
                        Spacer()
                        Text(versionString).foregroundStyle(.secondary)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 14)
                    .background(Theme.card,
                                in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
                .padding(20)
            }
            .canvasBackground()
            .navigationTitle("About")
        }
    }
}

#Preview {
    AboutView()
}
