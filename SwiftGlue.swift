import Foundation

struct SystemSnapshot: Codable {
    let systemName: String
    let version: String
    let status: String
    let message: String
    let randomNote: String
    let timestamp: String
}

enum SwiftGlue {

    static func bootSystem(memoryMb: Int) -> String {
        return """
        {
          "systemName": "Tech-Swift Core 1997",
          "version": "1.9.9.8",
          "status": "VintageOk",
          "message": "System operates in classic mode.",
          "randomNote": "Your computer remembers floppy disks.",
          "timestamp": "1999-12-31T23:59:59Z"
        }
        """
    }

    static func decode(json: String) -> SystemSnapshot? {
        let data = Data(json.utf8)
        return try? JSONDecoder().decode(SystemSnapshot.self, from: data)
    }
}
