import Testing
import Foundation
@testable import SwiftJson

@Test func intoCodable() async throws {
    let data: String = try JSON.stringify(Test(id: "first"))
    #expect(data == "{\"id\":\"first\"}")
}

@Test func parsing() async throws {
    let data: Data = try JSON.stringify(Test(id: "second"))
    let testObj: Test = try JSON.parse(data)
    #expect(testObj == Test(id: "second"))
}

fileprivate struct Test: Codable, Equatable, Identifiable {
    var id: String
}

fileprivate enum JsonTestError: Error {
    case wrongJsonData
}

fileprivate func parseJsonString(_ data: Data) throws -> String {
    if let str = String(data: data, encoding: .utf8) {
        return str
    }
    else {
        throw JsonTestError.wrongJsonData
    }
}
