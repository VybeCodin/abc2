import SwiftUI

struct StudioView: View {
    private let stages = [
        ("Brief incoming", "Shape the objective, audience, and release promise before code starts.", "text.badge.plus"),
        ("Prototype syncing", "Mirror web and iPhone screens so the visual system stays coherent.", "rectangle.on.rectangle"),
        ("Launch tracked", "Watch blockers, approvals, and runtime signals from one quiet dashboard.", "waveform.path.ecg")
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                OrbitBackground()

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Studio")
                            .font(.system(size: 40, weight: .bold, design: .rounded))
                            .padding(.top, 12)

                        Text("A matching mobile companion for the web experience, built in SwiftUI.")
                            .foregroundStyle(OrbitPalette.body)

                        ForEach(stages, id: \.0) { stage in
                            VStack(alignment: .leading, spacing: 12) {
                                HStack {
                                    Image(systemName: stage.2)
                                        .font(.headline.weight(.semibold))
                                        .frame(width: 42, height: 42)
                                        .background(Color.white.opacity(0.08))
                                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

                                    Text(stage.0)
                                        .font(.headline.weight(.semibold))
                                }

                                Text(stage.1)
                                    .foregroundStyle(OrbitPalette.body)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            .padding(20)
                            .glassPanel()
                        }

                        VStack(alignment: .leading, spacing: 12) {
                            Text("Why this app exists")
                                .font(.title3.weight(.bold))
                            Text("The mobile build is not a copy of the website. It keeps the same mood, hierarchy, and launch narrative, then adapts them to thumb-first navigation and glanceable cards.")
                                .foregroundStyle(OrbitPalette.body)
                        }
                        .padding(22)
                        .glassPanel()
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 36)
                }
            }
            .navigationBarHidden(true)
        }
    }
}
