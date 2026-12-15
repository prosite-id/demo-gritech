import Foundation

struct Health: Decodable, Sendable {
    let status: String
    let version: String
}

struct APIClient: Sendable {
    let baseURL: URL

    init(baseURL: URL = APIClient.configuredBaseURL) {
        self.baseURL = baseURL
    }

    static var configuredBaseURL: URL {
        let raw = Bundle.main.object(forInfoDictionaryKey: "API_URL") as? String
        return URL(string: raw ?? "http://localhost:8080/api")!
    }

    func get<T: Decodable & Sendable>(_ path: String) async throws -> T {
        let (data, response) = try await URLSession.shared.data(from: baseURL.appending(path: path))
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode(T.self, from: data)
    }

    func health() async throws -> Health { try await get("health") }
}
