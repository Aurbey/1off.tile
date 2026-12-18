import AppKit
import SwiftUI

struct AboutSettingsView: View {
    private let bundle = Bundle.main

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                if let icon = NSApp.applicationIconImage {
                    Image(nsImage: icon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                        .accessibilityHidden(true)
                }

                VStack(spacing: 4) {
                    Text("NoiseOFF.tangle")
                        .font(.title2.bold())
                    if let version = metadata("CFBundleShortVersionString"), let build = metadata("CFBundleVersion") {
                        Text("Version \(version) (\(build))")
                    }
                    Text("Development build")
                        .foregroundStyle(.secondary)
                }

                VStack(spacing: 4) {
                    if let version = metadata("UpstreamVersion") {
                        Text("Rectangle base: \(version)")
                    }
                    if let commit = metadata("UpstreamCommit") {
                        Text("Upstream commit: \(String(commit.prefix(7)))")
                            .monospacedDigit()
                    }
                    Text("License: MIT")
                }
                .font(.callout)
                .foregroundStyle(.secondary)

                HStack(spacing: 20) {
                    Link("GitHub", destination: URL(string: "https://github.com/Aurbey/NoiseOFF.tangle")!)
                    Link("Upstream", destination: URL(string: "https://github.com/rxhanson/Rectangle")!)
                    Link("License", destination: URL(string: "https://github.com/Aurbey/NoiseOFF.tangle/blob/main/LICENSE")!)
                }

                Text("Based on Rectangle by Ryan Hanson")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .padding(24)
        }
    }

    private func metadata(_ key: String) -> String? {
        bundle.object(forInfoDictionaryKey: key) as? String
    }
}
