import SwiftUI

enum OrbitPalette {
    static let shellTop = Color(red: 0.03, green: 0.06, blue: 0.33)
    static let shellBottom = Color(red: 0.03, green: 0.06, blue: 0.14)
    static let card = Color.white.opacity(0.10)
    static let cardStrong = Color(red: 0.06, green: 0.09, blue: 0.21).opacity(0.82)
    static let line = Color.white.opacity(0.14)
    static let body = Color.white.opacity(0.72)
    static let violet = Color(red: 0.53, green: 0.43, blue: 0.99)
    static let pink = Color(red: 0.95, green: 0.46, blue: 0.83)
    static let amber = Color(red: 0.99, green: 0.70, blue: 0.34)
    static let mint = Color(red: 0.19, green: 0.78, blue: 0.46)
}

struct OrbitBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [OrbitPalette.shellTop, OrbitPalette.shellBottom],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            Circle()
                .fill(OrbitPalette.violet.opacity(0.45))
                .frame(width: 320, height: 320)
                .blur(radius: 60)
                .offset(x: 0, y: 130)

            Circle()
                .fill(OrbitPalette.amber.opacity(0.18))
                .frame(width: 180, height: 180)
                .blur(radius: 50)
                .offset(x: 110, y: 280)
        }
    }
}

struct GlassPanelModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(OrbitPalette.cardStrong)
            .overlay(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .stroke(OrbitPalette.line, lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
            .shadow(color: .black.opacity(0.22), radius: 30, y: 20)
    }
}

extension View {
    func glassPanel() -> some View {
        modifier(GlassPanelModifier())
    }
}

struct OrbMarker: View {
    let gradient: [Color]
    let symbol: String
    let size: CGFloat

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: gradient,
                        center: .topLeading,
                        startRadius: 6,
                        endRadius: size
                    )
                )
                .frame(width: size, height: size)
                .shadow(color: gradient.last?.opacity(0.4) ?? .clear, radius: 18, y: 10)

            Image(systemName: symbol)
                .font(.system(size: size * 0.32, weight: .bold))
                .foregroundStyle(Color.black.opacity(0.72))
        }
    }
}

struct PrimaryOrbitButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline.weight(.semibold))
            .foregroundStyle(.white)
            .padding(.vertical, 16)
            .frame(maxWidth: .infinity)
            .background(
                LinearGradient(
                    colors: [OrbitPalette.mint.opacity(0.95), Color(red: 0.14, green: 0.66, blue: 0.40)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
    }
}
