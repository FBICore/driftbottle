import Foundation

struct BottleResponse: Codable {
    let id: String
    let text: String
    let passedCount: Int
}

struct NetworkClient {
    static let shared = NetworkClient()

    private static let defaultBase = URL(string: "http://localhost:8080") ?? URL(fileURLWithPath: "/")

    private let base: URL = {
        let host = ProcessInfo.processInfo.environment["DRIFTBOTTLE_API"] ?? "http://localhost:8080"
        return URL(string: host) ?? NetworkClient.defaultBase
    }()

    func randomBottle() async throws -> BottleResponse {
        let url = base.appendingPathComponent("api/v1/bottles/random")
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode(BottleResponse.self, from: data)
    }

    func relay(id: String) async throws -> BottleResponse {
        var request = URLRequest(url: base.appendingPathComponent("api/v1/bottles/\(id)/relay"))
        request.httpMethod = "POST"
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode(BottleResponse.self, from: data)
    }
}
