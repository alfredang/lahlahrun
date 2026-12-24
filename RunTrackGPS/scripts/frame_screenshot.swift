// Frames a raw device screenshot on LahLah warm paper with a caption,
// output sized for App Store iPhone 6.9" (1320×2868). No alpha.
// Usage: swift scripts/frame_screenshot.swift <input.png> <output.png> "Caption text"
import AppKit
import UniformTypeIdentifiers

let args = CommandLine.arguments
guard args.count >= 4 else { fatalError("usage: in out caption") }
let inPath = args[1], outPath = args[2], caption = args[3]

let W = 1320, H = 2868
let S = CGFloat(W), HH = CGFloat(H)

let cs = CGColorSpace(name: CGColorSpace.sRGB)!
let cg = CGContext(data: nil, width: W, height: H, bitsPerComponent: 8, bytesPerRow: 0,
                   space: cs, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current = NSGraphicsContext(cgContext: cg, flipped: false)

// Background: LahLah warm paper.
let paperTop = NSColor(srgbRed: 0.985, green: 0.978, blue: 0.958, alpha: 1)
let paperBottom = NSColor(srgbRed: 0.914, green: 0.902, blue: 0.867, alpha: 1)
NSGradient(starting: paperTop, ending: paperBottom)!.draw(in: NSRect(x: 0, y: 0, width: S, height: HH), angle: -90)

// Caption near the top.
let para = NSMutableParagraphStyle(); para.alignment = .center
let capAttrs: [NSAttributedString.Key: Any] = [
    .font: NSFont.systemFont(ofSize: 96, weight: .bold),
    .foregroundColor: NSColor(srgbRed: 0.11, green: 0.106, blue: 0.098, alpha: 1),
    .paragraphStyle: para
]
let capRect = NSRect(x: 80, y: HH - 360, width: S - 160, height: 240)
(caption as NSString).draw(in: capRect, withAttributes: capAttrs)

// Device screenshot: scale to width, place below the caption with rounded corners + shadow.
guard let shot = NSImage(contentsOfFile: inPath) else { fatalError("cannot read \(inPath)") }
let targetW = S * 0.82
let scale = targetW / shot.size.width
let targetH = shot.size.height * scale
let x = (S - targetW) / 2
let y = HH - 440 - targetH   // below caption
let frame = NSRect(x: x, y: y, width: targetW, height: targetH)

cg.saveGState()
cg.setShadow(offset: CGSize(width: 0, height: -24), blur: 60,
             color: NSColor(white: 0, alpha: 0.2).cgColor)
let clip = NSBezierPath(roundedRect: frame, xRadius: 56, yRadius: 56)
clip.addClip()
shot.draw(in: frame)
cg.restoreGState()

NSGraphicsContext.restoreGraphicsState()
let img = cg.makeImage()!
let dest = CGImageDestinationCreateWithURL(URL(fileURLWithPath: outPath) as CFURL,
                                           UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(dest, img, nil)
CGImageDestinationFinalize(dest)
print("framed \(outPath)")
