import AppKit

enum MenuBarIcon {
    static func makeImage() -> NSImage? {
        guard let keyboard = NSImage(systemSymbolName: "keyboard", accessibilityDescription: "Typeback")?
            .withSymbolConfiguration(.init(pointSize: 14, weight: .medium)) else { return nil }

        let arrow = NSImage(systemSymbolName: "arrow.trianglehead.clockwise", accessibilityDescription: nil)
            ?? NSImage(systemSymbolName: "arrow.clockwise", accessibilityDescription: nil)
        guard let badge = arrow?.withSymbolConfiguration(.init(pointSize: 10, weight: .bold)) else {
            return keyboard
        }

        // Match keyboard.badge.eye's placement, leaving a transparent gap around the arrow.
        let image = NSImage(size: NSSize(width: 24, height: 18), flipped: false) { bounds in
            let badgeRect = NSRect(x: 14, y: 0, width: 10, height: 12)
            let keyboardClip = NSBezierPath(rect: bounds)
            keyboardClip.appendOval(in: badgeRect.insetBy(dx: -1.5, dy: -0.75))
            keyboardClip.windingRule = .evenOdd

            NSGraphicsContext.saveGraphicsState()
            keyboardClip.addClip()
            keyboard.draw(in: NSRect(x: -1, y: 4, width: 22, height: 14))
            NSGraphicsContext.restoreGraphicsState()

            badge.draw(in: badgeRect)
            return true
        }
        image.isTemplate = true
        image.accessibilityDescription = "Typeback"
        return image
    }
}
