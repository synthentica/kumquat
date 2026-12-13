import AVFoundation
import CoreGraphics
import PDFKit
import XCTest
@testable import KumquatCore

/// The third bug-hunting round, before 0.1.2.
final class BugRoundThreeTests: XCTestCase {
    var dir: URL!

    override func setUpWithError() throws {
        dir = try FileManager.default.makeTemporaryDirectory()
    }

    override func tearDownWithError() throws {
        try? FileManager.default.removeItem(at: dir)
    }

    var context: OperationContext { OperationContext(outputDirectory: dir) }

    // MARK: Spreadsheets

    func testStoredNumbersShowAsExcelShowsThem() {
        XCTAssertEqual(XLSX.number("0.30000000000000004"), "0.3")
        XCTAssertEqual(XLSX.number("45.200000000000003"), "45.2")
        XCTAssertEqual(XLSX.number("1.5"), "1.5")
        XCTAssertEqual(XLSX.number("12345"), "12345")
        // Long whole numbers are often IDs and stay digit for digit.
        XCTAssertEqual(XLSX.number("12345678901234567890"), "12345678901234567890")
        XCTAssertEqual(XLSX.number(""), "")
        XCTAssertEqual(XLS.format(0.1 + 0.2), "0.3")
        XCTAssertEqual(XLS.format(-0.1 - 0.2), "-0.3")
        XCTAssertEqual(XLS.format(42), "42")
        XCTAssertEqual(XLS.format(1.25), "1.25")
    }

    func testPhoneticReadingsAreLeftOut() throws {
        let xml = """
        <si xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"><t>東京</t>\
        <rPh sb="0" eb="2"><t>トウキョウ</t></rPh><phoneticPr fontId="1"/></si>
        """
        let item = try XCTUnwrap(try XMLDocument(xmlString: xml, options: []).rootElement())
        XCTAssertEqual(XLSX.text(of: item), "東京")
        let runs = """
        <si xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"><r><t>Bold</t></r><r><t xml:space="preserve"> text</t></r></si>
        """
        XCTAssertEqual(XLSX.text(of: try XCTUnwrap(try XMLDocument(xmlString: runs, options: []).rootElement())), "Bold text")
    }

    // MARK: Subtitles

    func testWebVTTBecomesPlainSRT() throws {
        let vtt = """
        WEBVTT

        00:00:01.000 --> 00:00:02.000
        <v Bob>Tom &amp; Jerry &lt;3</v>

        00:00:03.000 --> 00:00:04.000
        <c.yellow>Say</c> <b>this</b> &amp;lt;
        """
        let url = dir.appendingPathComponent("talk.vtt")
        try vtt.write(to: url, atomically: true, encoding: .utf8)
        let srt = try String(contentsOf: try Subtitles.convert(url, to: .srt, context: context))
        XCTAssertTrue(srt.contains("Tom & Jerry <3\n"), srt)
        XCTAssertTrue(srt.contains("Say <b>this</b> &lt;\n"), srt)
        XCTAssertFalse(srt.contains("<v"), srt)
        // VTT to VTT isn't offered, but its text would stay as it is.
        XCTAssertEqual(Subtitles.parse(vtt)[0].text, "<v Bob>Tom &amp; Jerry &lt;3</v>")
    }

    // MARK: FFmpeg

    func testMKVTakesOnlyPictureSoundAndSubtitles() {
        let attempts = FFmpegEngine.attempts(for: .mkv, codec: "h264")
        XCTAssertEqual(attempts.count, 2)
        XCTAssertFalse(attempts[0].contains("0"), "no bare -map 0, which takes data tracks too")
        XCTAssertTrue(attempts[0].contains("0:s?"))
        XCTAssertFalse(attempts[1].contains("0:s?"))
        XCTAssertNil(FFmpegEngine.missingEncoder(for: .mkv, ffmpeg: URL(fileURLWithPath: "/nonexistent")))
    }

    /// A MOV with a timecode track, like the ones cameras and iPhones make, and an MP4 with subtitles.
    func testBundledFFmpegMakesMKVFromCameraFiles() async throws {
        guard let path = ProcessInfo.processInfo.environment["KUMQUAT_FFMPEG"], FileManager.default.isExecutableFile(atPath: path) else {
            throw XCTSkip("Set KUMQUAT_FFMPEG to the bundled FFmpeg to run this test.")
        }
        let ffmpeg = URL(fileURLWithPath: path)
        // The app's FFmpeg is built without lavfi's test sources, so the picture comes from AVFoundation.
        let clip = try await makeVideo()
        let mov = dir.appendingPathComponent("camera.mov")
        try await Shell.run(path, [
            "-hide_banner", "-loglevel", "error", "-nostdin", "-y", "-i", clip.path,
            "-c", "copy", "-timecode", "01:00:00:00", mov.path,
        ])
        let srt = dir.appendingPathComponent("words.srt")
        try "1\n00:00:00,000 --> 00:00:01,000\nhello\n".write(to: srt, atomically: true, encoding: .utf8)
        let subtitled = dir.appendingPathComponent("subtitled.mp4")
        try await Shell.run(path, [
            "-hide_banner", "-loglevel", "error", "-nostdin", "-y", "-i", mov.path, "-i", srt.path,
            "-map", "0:v", "-map", "1", "-c:v", "copy", "-c:s", "mov_text", subtitled.path,
        ])
        let context = OperationContext(outputDirectory: dir, ffmpeg: ffmpeg)
        for input in [mov, subtitled] {
            let output = try await FFmpegEngine.convert(input, to: .mkv, context: context)
            XCTAssertGreaterThan(FileManager.default.fileSize(output), 1_000, input.lastPathComponent)
        }
    }

    func makeVideo() async throws -> URL {
        let url = dir.appendingPathComponent("clip.mp4")
        let writer = try AVAssetWriter(outputURL: url, fileType: .mp4)
        let input = AVAssetWriterInput(mediaType: .video, outputSettings: [
            AVVideoCodecKey: AVVideoCodecType.h264, AVVideoWidthKey: 160, AVVideoHeightKey: 120,
        ])
        let adaptor = AVAssetWriterInputPixelBufferAdaptor(assetWriterInput: input, sourcePixelBufferAttributes: [
            kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
            kCVPixelBufferWidthKey as String: 160, kCVPixelBufferHeightKey as String: 120,
        ])
        writer.add(input)
        writer.startWriting()
        writer.startSession(atSourceTime: .zero)
        for frame in 0..<30 {
            while !input.isReadyForMoreMediaData { try await Task.sleep(nanoseconds: 1_000_000) }
            var buffer: CVPixelBuffer?
            CVPixelBufferPoolCreatePixelBuffer(nil, adaptor.pixelBufferPool!, &buffer)
            CVPixelBufferLockBaseAddress(buffer!, [])
            memset(CVPixelBufferGetBaseAddress(buffer!), Int32(frame * 8), CVPixelBufferGetDataSize(buffer!))
            CVPixelBufferUnlockBaseAddress(buffer!, [])
            adaptor.append(buffer!, withPresentationTime: CMTime(value: CMTimeValue(frame), timescale: 30))
        }
        input.markAsFinished()
        await writer.finishWriting()
        XCTAssertEqual(writer.status, .completed, writer.error?.localizedDescription ?? "")
        return url
    }

    // MARK: PDF

    /// The color at a pixel, by name. Color matching moves the values a little, so each channel is only high or low.
    func color(_ image: CGImage, x: Int, y: Int) throws -> String {
        let context = try XCTUnwrap(ImageEngine.makeContext(width: image.width, height: image.height, alpha: true))
        context.draw(image, in: CGRect(x: 0, y: 0, width: image.width, height: image.height))
        let pixels = try XCTUnwrap(context.data).bindMemory(to: UInt8.self, capacity: context.bytesPerRow * image.height)
        let offset = y * context.bytesPerRow + x * 4
        let rgb = (pixels[offset] > 128, pixels[offset + 1] > 128, pixels[offset + 2] > 128)
        switch rgb {
        case (true, false, false): return "red"
        case (false, true, false): return "green"
        case (false, false, true): return "blue"
        case (true, true, false): return "yellow"
        case (false, false, false): return "black"
        case (true, true, true): return "white"
        default: return "rgb(\(pixels[offset]), \(pixels[offset + 1]), \(pixels[offset + 2]))"
        }
    }

    /// A page turned a quarter, with a crop box away from the corner: each quarter of the crop box has its own color,
    /// and the image shows them where Preview does.
    func testTurnedPagesWithACropBox() throws {
        let url = dir.appendingPathComponent("turned.pdf")
        var media = CGRect(x: 0, y: 0, width: 300, height: 200)
        let pdf = try XCTUnwrap(CGContext(url as CFURL, mediaBox: &media, nil))
        let crop = CGRect(x: 100, y: 50, width: 120, height: 100)
        pdf.beginPDFPage([kCGPDFContextCropBox: withUnsafeBytes(of: crop) { Data($0) } as CFData] as CFDictionary)
        pdf.setFillColor(CGColor(gray: 0, alpha: 1))
        pdf.fill(media)
        let quarters: [(CGRect, CGColor)] = [
            (CGRect(x: 100, y: 50, width: 60, height: 50), CGColor(red: 1, green: 0, blue: 0, alpha: 1)),   // bottom left: red
            (CGRect(x: 160, y: 50, width: 60, height: 50), CGColor(red: 0, green: 1, blue: 0, alpha: 1)),   // bottom right: green
            (CGRect(x: 100, y: 100, width: 60, height: 50), CGColor(red: 0, green: 0, blue: 1, alpha: 1)),  // top left: blue
            (CGRect(x: 160, y: 100, width: 60, height: 50), CGColor(red: 1, green: 1, blue: 0, alpha: 1)),  // top right: yellow
        ]
        for (rect, color) in quarters {
            pdf.setFillColor(color)
            pdf.fill(rect)
        }
        pdf.endPDFPage()
        pdf.closePDF()

        let page = try XCTUnwrap(PDFDocument(url: url)?.page(at: 0))
        let upright = try PDFEngine.render(page, dpi: 72)
        XCTAssertTrue((upright.width, upright.height) == (120, 100))
        // Rows of the bitmap run from the top.
        XCTAssertEqual(try color(upright, x: 2, y: 2), "blue", "top left blue")
        XCTAssertEqual(try color(upright, x: 117, y: 97), "green", "bottom right green")

        // A quarter turn clockwise: the left edge becomes the top.
        page.rotation = 90
        let turned = try PDFEngine.render(page, dpi: 72)
        XCTAssertTrue((turned.width, turned.height) == (100, 120))
        XCTAssertEqual(try color(turned, x: 2, y: 2), "red", "top left red")
        XCTAssertEqual(try color(turned, x: 97, y: 2), "blue", "top right blue")
        XCTAssertEqual(try color(turned, x: 97, y: 117), "yellow", "bottom right yellow")
        XCTAssertEqual(try color(turned, x: 2, y: 117), "green", "bottom left green")
    }

    /// A page with bleed: a 200 pt media box around a 100 pt crop box, with a red frame in the bleed.
    func testPageImagesShowTheCropBoxOnly() throws {
        let url = dir.appendingPathComponent("bleed.pdf")
        var media = CGRect(x: 0, y: 0, width: 200, height: 200)
        let pdf = try XCTUnwrap(CGContext(url as CFURL, mediaBox: &media, nil))
        let crop = CGRect(x: 50, y: 50, width: 100, height: 100)
        let box = withUnsafeBytes(of: crop) { Data($0) }
        pdf.beginPDFPage([kCGPDFContextCropBox: box as CFData] as CFDictionary)
        pdf.setFillColor(CGColor(red: 1, green: 0, blue: 0, alpha: 1))
        pdf.fill(media)
        pdf.setFillColor(CGColor(red: 0, green: 0, blue: 1, alpha: 1))
        pdf.fill(crop)
        pdf.endPDFPage()
        pdf.closePDF()

        let page = try XCTUnwrap(PDFDocument(url: url)?.page(at: 0))
        XCTAssertEqual(page.bounds(for: .cropBox).width, 100, accuracy: 0.5)
        let image = try PDFEngine.render(page, dpi: 72)
        XCTAssertEqual(image.width, 100)
        XCTAssertEqual(image.height, 100)
        // Every corner is the page's blue, none the red of the bleed.
        let context = try XCTUnwrap(ImageEngine.makeContext(width: image.width, height: image.height, alpha: true))
        context.draw(image, in: CGRect(x: 0, y: 0, width: image.width, height: image.height))
        let pixels = try XCTUnwrap(context.data).bindMemory(to: UInt8.self, capacity: context.bytesPerRow * image.height)
        for (x, y) in [(1, 1), (98, 1), (1, 98), (98, 98)] {
            let offset = y * context.bytesPerRow + x * 4
            XCTAssertLessThan(pixels[offset], 60, "red at \(x), \(y)")
            XCTAssertGreaterThan(pixels[offset + 2], 200, "blue at \(x), \(y)")
        }
    }

    // MARK: Audio

    func makeTone(sampleRate: Double, amplitude: Float, seconds: Double = 0.5, settings: [String: Any] = AudioEngine.Encoding.wav.settings,
                  name: String = "tone.wav") throws -> URL {
        let url = dir.appendingPathComponent(name)
        var settings = settings
        settings[AVSampleRateKey] = sampleRate
        settings[AVNumberOfChannelsKey] = 2
        let file = try AVAudioFile(forWriting: url, settings: settings, commonFormat: .pcmFormatFloat32, interleaved: false)
        let frames = AVAudioFrameCount(sampleRate * seconds)
        let buffer = try XCTUnwrap(AVAudioPCMBuffer(pcmFormat: file.processingFormat, frameCapacity: frames))
        buffer.frameLength = frames
        for channel in 0..<2 {
            for frame in 0..<Int(frames) {
                buffer.floatChannelData![channel][frame] = amplitude * Float(sin(Double(frame) * 2 * .pi * 440 / sampleRate))
            }
        }
        try file.write(from: buffer)
        return url
    }

    func testNormalizeNeverMakesAudioQuieter() throws {
        let loud = try makeTone(sampleRate: 44_100, amplitude: 1)
        XCTAssertThrowsError(try AudioEngine.normalize(loud, context: context))
        let quiet = try makeTone(sampleRate: 44_100, amplitude: 0.3, name: "quiet.wav")
        XCTAssertNoThrow(try AudioEngine.normalize(quiet, context: context))
    }

    func testCompressHandlesHighSampleRates() throws {
        let hiRes = try makeTone(sampleRate: 96_000, amplitude: 0.5, seconds: 1)
        let output = try AudioEngine.compress(hiRes, context: context)
        let file = try AVAudioFile(forReading: output)
        XCTAssertEqual(file.fileFormat.sampleRate, 48_000)
        XCTAssertGreaterThan(file.length, 40_000)
    }

    func testAppleLosslessStaysLossless() throws {
        let alac = try makeTone(sampleRate: 44_100, amplitude: 0.3, settings: AudioEngine.Encoding.alac.settings, name: "song.m4a")
        let mono = try AudioEngine.mono(alac, context: context)
        let file = try AVAudioFile(forReading: mono)
        XCTAssertEqual((file.fileFormat.settings[AVFormatIDKey] as? NSNumber)?.uint32Value, kAudioFormatAppleLossless)
        XCTAssertEqual(file.fileFormat.channelCount, 1)
        XCTAssertEqual(mono.pathExtension, "m4a")
    }

    // MARK: Archives

    func testNamesStartingWithADashAreArchived() async throws {
        let folder = dir.appendingPathComponent("in")
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        let dash = folder.appendingPathComponent("-x notes.txt")
        let other = folder.appendingPathComponent("b.txt")
        try "dash".write(to: dash, atomically: true, encoding: .utf8)
        try "bee".write(to: other, atomically: true, encoding: .utf8)
        for kind in [ArchiveEngine.Kind.zip, .tarGz, .tar] {
            let archive = try await ArchiveEngine.compress([dash, other], as: kind, context: context)
            let extracted = try await ArchiveEngine.extract(archive, context: context)
            let names = try FileManager.default.contentsOfDirectory(atPath: extracted.path).sorted()
            XCTAssertEqual(names, ["-x notes.txt", "b.txt"], "\(kind)")
            XCTAssertEqual(try String(contentsOf: extracted.appendingPathComponent("-x notes.txt")), "dash")
        }
    }
}
