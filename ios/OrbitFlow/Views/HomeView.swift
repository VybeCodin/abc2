import SwiftUI

struct HomeView: View {
    @State private var email = ""

    var body: some View {
        NavigationStack {
            ZStack {
                OrbitBackground()

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 24) {
                        header
                        heroCard
                        metrics
                        highlights
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 12)
                    .padding(.bottom, 40)
                }
            }
            .navigationBarHidden(true)
        }
    }

    private var header: some View {
        HStack {
            HStack(spacing: 12) {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(Color.white.opacity(0.10))
                    .frame(width: 42, height: 42)
                    .overlay {
                        Text("OF")
                            .font(.headline.weight(.bold))
                    }

                VStack(alignment: .leading, spacing: 2) {
                    Text("OrbitFlow")
                        .font(.headline.weight(.semibold))
                    Text("Control room")
                        .font(.caption)
                        .foregroundStyle(OrbitPalette.body)
                }
            }

            Spacer()

            Image(systemName: "bell.badge")
                .font(.title3.weight(.semibold))
                .padding(12)
                .background(Color.white.opacity(0.08))
                .clipShape(Circle())
        }
    }

    private var heroCard: some View {
        VStack(alignment: .leading, spacing: 22) {
            Text("Human teams and AI operators, flying the same mission.")
                .font(.system(size: 38, weight: .bold, design: .rounded))
                .tracking(-1.3)

            Text("Build briefs, review signals, and move from concept to release without losing momentum.")
                .font(.body)
                .foregroundStyle(OrbitPalette.body)

            HStack(spacing: 14) {
                TextField("Enter your work email", text: $email)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding(.horizontal, 18)
                    .padding(.vertical, 16)
                    .background(Color.white.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))

                Button("Launch") {}
                    .buttonStyle(PrimaryOrbitButtonStyle())
                    .frame(maxWidth: 128)
            }

            ZStack {
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [OrbitPalette.violet.opacity(0.36), Color.white.opacity(0.02)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(height: 300)

                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(Color.black.opacity(0.34))
                    .frame(height: 230)
                    .overlay(alignment: .topLeading) {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("launch-room.ts")
                                .foregroundStyle(Color.white.opacity(0.76))
                            Text("syncSignals(teamState).renderTimeline();")
                                .font(.system(.body, design: .monospaced))
                            Text("Ship the next orbit together")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .padding(.top, 10)
                        }
                        .padding(22)
                    }

                OrbMarker(gradient: [Color(red: 1.0, green: 0.78, blue: 0.94), OrbitPalette.violet], symbol: "sparkles", size: 78)
                    .offset(x: -76, y: -92)

                OrbMarker(gradient: [Color(red: 1.0, green: 0.86, blue: 0.93), OrbitPalette.pink], symbol: "face.smiling", size: 68)
                    .offset(x: 96, y: -120)

                OrbMarker(gradient: [Color(red: 1.0, green: 0.93, blue: 0.64), OrbitPalette.amber], symbol: "bolt.fill", size: 60)
                    .offset(x: 42, y: 92)
            }
            .padding(.top, 6)
        }
        .padding(24)
        .glassPanel()
    }

    private var metrics: some View {
        HStack(spacing: 14) {
            ForEach(OrbitContent.metrics, id: \.label) { metric in
                VStack(alignment: .leading, spacing: 8) {
                    Text(metric.value)
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                    Text(metric.label)
                        .font(.subheadline)
                        .foregroundStyle(OrbitPalette.body)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(18)
                .glassPanel()
            }
        }
    }

    private var highlights: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Inside the platform")
                .font(.title2.weight(.bold))

            ForEach(OrbitContent.highlights) { feature in
                HStack(alignment: .top, spacing: 16) {
                    Image(systemName: feature.icon)
                        .font(.title3.weight(.semibold))
                        .frame(width: 46, height: 46)
                        .background(
                            LinearGradient(
                                colors: [OrbitPalette.violet.opacity(0.92), OrbitPalette.pink.opacity(0.86)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .foregroundStyle(Color.black.opacity(0.75))

                    VStack(alignment: .leading, spacing: 6) {
                        Text(feature.title)
                            .font(.headline.weight(.semibold))
                        Text(feature.body)
                            .font(.subheadline)
                            .foregroundStyle(OrbitPalette.body)
                    }

                    Spacer(minLength: 0)
                }
                .padding(18)
                .glassPanel()
            }
        }
    }
}
