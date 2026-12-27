import SwiftUI

/// The conversation, kept on screen: what the user said and what Freefall
/// answered, newest at the bottom, while the session lasts. Settings > Buddy
/// ("Keep what was said and answered on screen") turns it off.
struct ConversationLogView: View {
    @ObservedObject var model: BuddyModel

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Spacer()
                Button {
                    model.onCloseLog?()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 9, weight: .semibold))
                        .foregroundStyle(Theme.Palette.ink3)
                        .frame(width: 16, height: 16)
                        .floatingSurface(Circle(), material: .regularMaterial)
                }
                .buttonStyle(.plain)
                .background(GeometryReader { g in
                    Color.clear.preference(key: LogCloseFrameKey.self, value: g.frame(in: .named("overlay")))
                })
            }
            ForEach(model.log.suffix(7)) { entry in
                HStack(alignment: .top, spacing: 6) {
                    Circle()
                        .fill(entry.style == .transcript ? Theme.Palette.canopy : Theme.Palette.ink3)
                        .frame(width: 6, height: 6)
                        .padding(.top, 6)
                    Text(entry.text)
                        .font(Theme.Typography.bubble)
                        .foregroundStyle(entry.style == .transcript ? Theme.Palette.ink2 : Theme.Palette.ink)
                        .lineLimit(2)
                }
                .padding(.vertical, 5)
                .padding(.horizontal, 10)
                .floatingSurface(RoundedRectangle(cornerRadius: 12, style: .continuous), material: .regularMaterial)
                .accessibilityHidden(true)
            }
            .allowsHitTesting(false)
        }
    }
}
