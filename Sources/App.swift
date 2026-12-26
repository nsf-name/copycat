import Puppy
import Logging
import SwiftUI

extension EnvironmentValues {
    @Entry var logger = Logging.Logger(label: "com.nsf-name.Copycat")
    @Entry var logReader = LogReader(dir: URL.applicationSupportDirectory.appending(path: "logs"))
}

@main struct CopycatApp: App {
    private func configureLogging() throws {
        let logdir = URL.applicationSupportDirectory.appending(path: "logs")
        let logfile = logdir.appending(path: "Copycat.log")
        let conf = RotationConfig(suffixExtension: .numbering,
                                  maxFileSize: 30 * 1024 * 1024,
                                  maxArchivedFilesCount: 5)
        let console = ConsoleLogger("com.nsf-name.Copycat.console")
        let file = try FileRotationLogger("com.nsf-name.Copycat.file",
                                          logLevel: .info,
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
