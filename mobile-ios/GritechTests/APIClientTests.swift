import Foundation
import Testing
@testable import Gritech

@Test func baseURLAppendsPath() {
    let client = APIClient(baseURL: URL(string: "http://localhost:8080/api")!)
    #expect(client.baseURL.appending(path: "health").absoluteString == "http://localhost:8080/api/health")
}
