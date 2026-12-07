// Copyright (c) 2026 Anton Ustinoff. All rights reserved.
// Use and redistribution are subject to LICENSE.
import AppKit
import CoreText
import ImageIO

func context(_ width: Int, _ height: Int) -> CGContext {
    CGContext(data: nil, width: width, height: height, bitsPerComponent: 8,
              bytesPerRow: width * 4, space: CGColorSpaceCreateDeviceRGB(),
              bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
}

func save(_ image: CGImage, to url: URL) throws {
    let bitmap = NSBitmapImageRep(cgImage: image)
    try bitmap.representation(using: .png, properties: [:])!.write(to: url)
}

private func color(_ rgb: UInt32, alpha: CGFloat = 1) -> CGColor {
    CGColor(srgbRed: CGFloat(rgb >> 16) / 255, green: CGFloat(rgb >> 8 & 255) / 255,
            blue: CGFloat(rgb & 255) / 255, alpha: alpha)
}

private func gradient(_ colors: [CGColor]) -> CGGradient {
    CGGradient(colorsSpace: CGColorSpace(name: CGColorSpace.sRGB)!, colors: colors as CFArray,
               locations: nil)!
}

private let storeFrame = CGRect(x: 0, y: 0, width: 2880, height: 1800)
private let windowTop: CGFloat = 238

private func drawHeading(_ title: String, in context: CGContext) {
    let style: [NSAttributedString.Key: Any] = [
        .font: NSFont.systemFont(ofSize: 92, weight: .bold),
        .foregroundColor: NSColor.white,
    ]
    let line = CTLineCreateWithAttributedString(NSAttributedString(string: title, attributes: style))
    var ascent: CGFloat = 0
    var descent: CGFloat = 0
    let width = CGFloat(CTLineGetTypographicBounds(line, &ascent, &descent, nil))
    context.textPosition = CGPoint(x: (storeFrame.width - width) / 2,
                                   y: storeFrame.height - 116 - (ascent - descent) / 2)
    CTLineDraw(line, context)
}

private func makeBackdrop() -> CGImage {
    let backdrop = context(Int(storeFrame.width), Int(storeFrame.height))
    let extend: CGGradientDrawingOptions = [.drawsBeforeStartLocation, .drawsAfterEndLocation]
    backdrop.drawLinearGradient(gradient([color(0x102039), color(0x173b51), color(0x101a2d)]),
                                start: CGPoint(x: 200, y: 1710), end: CGPoint(x: 2580, y: 60),
                                options: extend)

    // Two distant light sources give the folds different colors at each edge.
    for (x, y, radius, tint) in [
        (140, 400, 1560, 0xD78673 as UInt32),
        (2630, 1630, 1690, 0x6CE1EF as UInt32),
    ] {
        let center = CGPoint(x: x, y: y)
        backdrop.drawRadialGradient(gradient([color(tint, alpha: 0.90), color(tint, alpha: 0)]),
                                    startCenter: center, startRadius: 0, endCenter: center,
                                    endRadius: CGFloat(radius), options: [])
    }

    // Sweep from the lower left to the upper right, narrowing as the fold rises.
    let lip = CGMutablePath()
    lip.move(to: CGPoint(x: -130, y: 710))
    lip.addCurve(to: CGPoint(x: 3070, y: 1540), control1: CGPoint(x: 1440, y: 315),
                 control2: CGPoint(x: 1920, y: 1640))
    lip.addLine(to: CGPoint(x: 3070, y: 1180))
    lip.addCurve(to: CGPoint(x: -130, y: 135), control1: CGPoint(x: 1890, y: 1290),
                 control2: CGPoint(x: 1280, y: -225))
    lip.closeSubpath()

    backdrop.saveGState()
    backdrop.addPath(lip)
    backdrop.clip()
    backdrop.drawLinearGradient(gradient([
        color(0xF5BAA1, alpha: 0.74), color(0x716987, alpha: 0.60),
        color(0x4A94A9, alpha: 0.70), color(0xB6F9FC, alpha: 0.76),
    ]), start: CGPoint(x: 0, y: 170), end: CGPoint(x: 2830, y: 1300), options: extend)
    backdrop.restoreGState()

    // Slim arcs expose the color changes at the rim of the native glass.
    for offset in [0, 11, 34, 68] {
        let shift = CGFloat(offset)
        backdrop.move(to: CGPoint(x: -130, y: 710 + shift))
        backdrop.addCurve(to: CGPoint(x: 3070, y: 1540 + shift), control1: CGPoint(x: 1440, y: 315 + shift),
                          control2: CGPoint(x: 1920, y: 1640 + shift))
    }
    backdrop.setLineWidth(2)
    backdrop.setStrokeColor(color(0xDAF6F5, alpha: 0.26))
    backdrop.strokePath()
    return backdrop.makeImage()!
}

if CommandLine.arguments[1] == "--backdrop" {
    try save(makeBackdrop(), to: URL(fileURLWithPath: CommandLine.arguments[2]))
    exit(EXIT_SUCCESS)
}

func loadImage(from url: URL) -> CGImage {
    let source = CGImageSourceCreateWithURL(url as CFURL, nil)!
    return CGImageSourceCreateImageAtIndex(source, 0, nil)!
}

let captures = URL(fileURLWithPath: CommandLine.arguments[1])
let output = URL(fileURLWithPath: CommandLine.arguments[2])
let backdrop = loadImage(from: URL(fileURLWithPath: CommandLine.arguments[3]))
let sheet = context(1440, 600)
let names = ["01-history", "02-pins", "03-settings"]
let headings = [
    ["Find what you copied", "Pin what you reuse", "Make Copybara yours"],
    ["Найдите нужное в истории", "Закрепляйте важное", "Настройте Copybara под себя"],
]

for (row, locale) in ["en", "ru"].enumerated() {
    let store = output.appendingPathComponent(locale)
    try FileManager.default.createDirectory(at: store, withIntermediateDirectories: true)

    for (column, name) in names.enumerated() {
        let url = captures.appendingPathComponent("\(locale)/\(name).png")
        let image = loadImage(from: url)
        let opaque = context(2880, 1800)

        if name == "03-settings" {
            // Fit the unmodified native preferences window to the Store canvas.
            opaque.draw(backdrop, in: storeFrame)
            opaque.interpolationQuality = .high
            let bottom: CGFloat = 48
            let height = storeFrame.height - windowTop - bottom
            let width = height * CGFloat(image.width) / CGFloat(image.height)
            opaque.draw(image, in: CGRect(x: (storeFrame.width - width) / 2, y: bottom, width: width, height: height))
        } else {
            // The native capture already includes the backdrop beneath Liquid Glass.
            opaque.draw(image, in: storeFrame)
        }
        drawHeading(headings[row][column], in: opaque)
        let storeImage = opaque.makeImage()!
        try save(storeImage, to: store.appendingPathComponent("\(name).png"))

        sheet.draw(storeImage, in: CGRect(x: column * 480, y: (1 - row) * 300, width: 480, height: 300))
    }
}
try save(sheet.makeImage()!, to: output.appendingPathComponent("contact-sheet.png"))
