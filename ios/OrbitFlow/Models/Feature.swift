import Foundation

struct OrbitFeature: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let body: String
}

enum OrbitContent {
    static let metrics: [(value: String, label: String)] = [
        ("24/7", "Team presence"),
        ("3x", "Faster launch loops"),
        ("92%", "Context carried forward")
    ]

    static let highlights: [OrbitFeature] = [
        OrbitFeature(
            icon: "person.3.fill",
            title: "Live rooms",
            body: "Keep product, design, and engineering synchronized inside one focused workspace."
        ),
        OrbitFeature(
            icon: "point.3.connected.trianglepath.dotted",
            title: "Signal feed",
            body: "Review decisions, blockers, and customer pull without losing the thread."
        ),
        OrbitFeature(
            icon: "iphone.gen3.radiowaves.left.and.right",
            title: "Native handoff",
            body: "Move from web brief to SwiftUI prototype with the same system language."
        )
    ]
}
