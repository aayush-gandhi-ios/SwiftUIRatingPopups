import SwiftUI

/// A lightweight, purely SwiftUI particle confetti celebration effect.
public struct ConfettiView: View {
    @State private var particles: [ConfettiParticle] = []
    let count: Int
    
    public init(count: Int = 40) {
        self.count = count
    }

    public var body: some View {
        GeometryReader { geometry in
            ZStack {
                ForEach(particles) { particle in
                    ConfettiParticleView(particle: particle)
                }
            }
            .onAppear {
                createParticles(in: geometry.size)
            }
        }
        .allowsHitTesting(false)
    }

    private func createParticles(in size: CGSize) {
        let colors: [Color] = [.pink, .purple, .blue, .yellow, .orange, .green, .indigo, .mint]
        var newParticles: [ConfettiParticle] = []
        let center = CGPoint(x: size.width / 2, y: size.height / 3)

        for _ in 0..<count {
            let angle = Double.random(in: 0...(2 * .pi))
            let speed = Double.random(in: 120...320)
            let color = colors.randomElement() ?? .yellow
            let shape = ConfettiShape.allCases.randomElement() ?? .circle
            let particleSize = CGFloat.random(in: 6...12)
            
            newParticles.append(
                ConfettiParticle(
                    startPoint: center,
                    angle: angle,
                    speed: speed,
                    color: color,
                    shape: shape,
                    size: particleSize
                )
            )
        }
        self.particles = newParticles
    }
}

private enum ConfettiShape: CaseIterable, Sendable {
    case circle, rectangle, star
}

private struct ConfettiParticle: Identifiable, Sendable {
    let id = UUID()
    let startPoint: CGPoint
    let angle: Double
    let speed: Double
    let color: Color
    let shape: ConfettiShape
    let size: CGFloat
}

private struct ConfettiParticleView: View {
    let particle: ConfettiParticle
    @State private var time: Double = 0
    @State private var opacity: Double = 1.0

    var body: some View {
        Group {
            switch particle.shape {
            case .circle:
                Circle()
                    .fill(particle.color)
            case .rectangle:
                RoundedRectangle(cornerRadius: 2)
                    .fill(particle.color)
            case .star:
                Image(systemName: "star.fill")
                    .resizable()
                    .foregroundColor(particle.color)
            }
        }
        .frame(width: particle.size, height: particle.size)
        .rotationEffect(.degrees(time * 360))
        .offset(
            x: CGFloat(cos(particle.angle) * particle.speed * time),
            y: CGFloat(sin(particle.angle) * particle.speed * time + 0.5 * 300 * time * time)
        )
        .opacity(opacity)
        .onAppear {
            withAnimation(.easeOut(duration: 1.8)) {
                time = 1.0
            }
            withAnimation(.easeIn(duration: 0.8).delay(1.0)) {
                opacity = 0.0
            }
        }
    }
}
