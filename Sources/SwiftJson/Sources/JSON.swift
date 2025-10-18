//
//  JSON.swift
//  SwiftJson
//
//  Created by Александр on 18.10.2025.
//

import Foundation

public class JSON {
    /**
         Parses Codable comfortable struct from raw Data.
     
    ## Example
     ```swift
     struct Test: Codable {}
     // Tries to encode struct into Data
     let data: Data = try JSON.stringify(Test())
     
     // Type annotation is required, because Swift compiler can not
     // use explicit generics for static functions.
     let backParsed: Test = try JSON.parse(data)
     ```
     */
    public static func parse<ParseRes: Codable>(_ raw: Data) throws -> ParseRes {
        let decoder = JSONDecoder()
        let result: ParseRes = try decoder.decode(ParseRes.self, from: raw)
        return result
    }
    
    /**
    Converts any codable struct into Data.
     
    ## Example
    ```swift
     struct Test: Codable {}
     // Tries to encode struct into Data
     let data: Data = try JSON.stringify(Test())
    ```
     */
    public static func stringify(_ obj: any Codable) throws -> Data {
        let encoder = JSONEncoder()
        let data: Data = try encoder.encode(obj)
        return data
    }
    
    /**
    Converts any codable struct into String.
     
    ## Example
    ```swift
     let data: String = try JSON.stringify(Test(id: "first"))
     #expect(data == "{\"id\":\"first\"}")
    ```
     */
    public static func stringify(_ obj: any Codable, encoding: String.Encoding = .utf8) throws -> String {
        let data: Data = try JSON.stringify(obj)
        
        if let str = String(data: data, encoding: encoding) {
            return str
        }
        else {
            throw JSONError.convertingIntoString
        }
    }
}

public enum JSONError: Error {
    case convertingIntoString
}
