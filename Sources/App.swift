import Puppy
import Logging
import SwiftUI

extension EnvironmentValues {
    @Entry var logger = Logging.Logger.shared
    @Entry var logReader = LogReader.shared
}

struct LogFormatter: LogFormattable {
    private let timestamp = Date.ISO8601FormatStyle(
        includingFractionalSeconds: false,
        timeZone: .current
    )

    func formatMessage(_ level: LogLevel, message: String, tag: String,
                       function: String, file: String, line: UInt,
                       swiftLogInfo: [String: String], label: String,
                       date: Date, threadID: UInt64) -> String {
        let source = URL(filePath: file).lastPathComponent
        let category = swiftLogInfo["label"] ?? label
        let metadata = swiftLogInfo["metadata"].flatMap {
            $0.isEmpty || $0 == "[:]" ? nil : " \($0)"
        } ?? ""

        return "\(date.formatted(timestamp)) [\("\(level)".uppercased())] "
        + "\(category) \(source):\(line) {\(function)}: \(message)\(metadata)"
    }
}

@main struct CopycatApp: App {
    private func configureLogging() throws {
        let format = LogFormatter()
        let logdir = URL.applicationSupportDirectory.appending(path: "logs")
        let logfile = logdir.appending(path: "Copycat.log")
        // ~32MB, which stores functionally infinite logs for our needs
        let conf = RotationConfig(suffixExtension: .numbering,
                                  maxFileSize: 30 * 1024 * 1024,
                                  maxArchivedFilesCount: 5)

        let console = ConsoleLogger("com.nsf-name.Copycat.console", logFormat: format)
        let file = try FileRotationLogger("com.nsf-name.Copycat.file",
                                          logLevel: .info,
                                          logFormat: format,
                                          fileURL: logfile,
                                          rotationConfig: conf)

        let puppy = Puppy(loggers: [console, file])

        LoggingSystem.bootstrap {
            var handler = PuppyLogHandler(label: $0, puppy: puppy)
            handler.logLevel = .info
            return handler
        }
    }

    init() {
        // preserves sanity: we need this for anything useful
        do { try configureLogging() } catch {
            assertionFailure("Failed to configure logging: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
