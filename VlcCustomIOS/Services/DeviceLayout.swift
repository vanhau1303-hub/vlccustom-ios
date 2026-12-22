import SwiftUI
import UIKit

/// What differs between iPhone and iPad. One app for both: the iPhone keeps its layout, the iPad gets more columns,
/// larger rows, controls and subtitles, and Cài đặt side by side.
enum DeviceLayout {
    static let isPad = UIDevice.current.userInterfaceIdiom == .pad

    /// Player buttons, list rows, artwork.
    static let scale: CGFloat = isPad ? 1.3 : 1
    /// The app's subtitle line: an iPad is held further away and its picture is about 1.6 times as wide.
    static let subtitleScale: CGFloat = isPad ? 1.6 : 1

    /// Columns of the card grids (Mạng, Yêu thích). iPhone: 2 upright, 4 in landscape. iPad: as many as fit the
    /// chosen thumbnail size — 11-inch upright 2 / 3 / 4, landscape 3 / 5 / 6 for large / medium / small — and the
    /// phone's 2 when the app has only a narrow part of the screen (Split View, Slide Over).
    static func gridColumns(_ size: CGSize, thumbnails: ThumbnailSize) -> Int {
        guard isPad else { return size.width > size.height ? 4 : 2 }
        let wanted: CGFloat
        switch thumbnails {
        case .small: wanted = 175
        case .medium: wanted = 220
        case .large: wanted = 330
        }
        return max(2, Int((size.width - 32 + 12) / (wanted + 12)))
    }
}

/// Keyboard keys for the player (iPad with a Magic Keyboard, or any Bluetooth one): space = play / pause, ← → =
/// the double-tap jump, ↑ ↓ = volume, Esc = close.
struct PlayerKeyboardShortcuts: View {
    let toggle: () -> Void
    let skip: (Int) -> Void
    let volume: (Float) -> Void
    let close: () -> Void

    var body: some View {
        Group {
            Button("Phát / dừng", action: toggle).keyboardShortcut(.space, modifiers: [])
            Button("Tua lùi") { skip(-1) }.keyboardShortcut(.leftArrow, modifiers: [])
            Button("Tua tới") { skip(1) }.keyboardShortcut(.rightArrow, modifiers: [])
            Button("Tăng âm lượng") { volume(0.06) }.keyboardShortcut(.upArrow, modifiers: [])
            Button("Giảm âm lượng") { volume(-0.06) }.keyboardShortcut(.downArrow, modifiers: [])
            Button("Đóng", action: close).keyboardShortcut(.cancelAction)
        }
        .opacity(0)
        .frame(width: 0, height: 0)
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}
