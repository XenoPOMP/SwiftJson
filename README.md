# SwiftJson library

## Encoding

```swift
import SwiftJson

struct Test: Codable, Equatable, Identifiable {
    var id: String
}

// Can encode into both String and Data
// Specify String type explicitly!
let dataString: String = try JSON.stringify(Test(id: "first")) // "{\"id\":\"first\"}"

// Specify Data type explicitly!
let data: Data = try JSON.stringify(Test(id: "second")) // Data: 14 bytes
```

## Decoding

```swift
import SwiftJson

struct Test: Codable, Equatable, Identifiable {
    var id: String
}

let data: Data = try JSON.stringify(Test(id: "second"))
// Explicit type is required, because Swift compiler cannot calculate one
// when we using static functions.
let testObj: Test = try JSON.parse(data)
```
