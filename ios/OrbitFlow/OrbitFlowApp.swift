import SwiftUI

@main
struct OrbitFlowApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}

struct RootView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Orbit", systemImage: "sparkles")
                }

            StudioView()
                .tabItem {
                    Label("Studio", systemImage: "waveform.path.ecg.rectangle")
                }
        }
        .tint(.white)
        .preferredColorScheme(.dark)
    }
}
