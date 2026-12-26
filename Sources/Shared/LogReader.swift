import Foundation

actor LogReader {
    private let dir: URL

    init(dir: URL) { self.dir = dir }

    // TODO: need export()... or even just copy to clipboard.

    // get all the log files, oldest first
    func logFiles(in dir: URL) throws -> [URL] {
        func modified(_ url: URL) -> Date {
            (try? url.resourceValues(forKeys: [.contentModificationDateKey])
                .contentModificationDate) ?? .distantPast
        }
        return try FileManager.default
            .contentsOfDirectory(at: dir, includingPropertiesForKeys: [.contentModificationDateKey])
            .filter { $0.lastPathComponent.hasPrefix("Copycat.log") }
            .sorted { modified($0) < modified($1) }
    }

    // last maxBytes across current and rotated files, split into lines, oldest first.
    func tail(maxBytes: Int = 256 * 1024) throws -> [String] {
        var remaining = maxBytes
        var chunks: [[String]] = []

        for url in try logFiles(in: dir).reversed() where remaining > 0 {
            let handle = try FileHandle(forReadingFrom: url)
            defer { try? handle.close() }

            let size = try handle.seekToEnd()
            let count = min(size, UInt64(remaining))
            try handle.seek(toOffset: size - count)
            let data = try handle.readToEnd() ?? Data()

            var lines = String(decoding: data, as: UTF8.self)
                .split(separator: "\n")
                .map(String.init)
            // a mid-file seek probably landed mid-line
            if count < size, !lines.isEmpty { lines.removeFirst() }

            chunks.append(lines)
            remaining -= data.count
        }
        return chunks.reversed().flatMap { $0 }
    }

    func clear() throws {
        for url in try logFiles(in: dir) {
            do {
                if url.lastPathComponent == "Copycat.log" {
                    // truncate in place since Puppy will delete it
                    let handle = try FileHandle(forWritingTo: url)
                    defer { try? handle.close() }
                    try handle.truncate(atOffset: 0)
                } else {
                    try FileManager.default.removeItem(at: url)
                }
            // it's been rotated away since we listed it!
            } catch CocoaError.fileNoSuchFile { }
        }
    }
}
