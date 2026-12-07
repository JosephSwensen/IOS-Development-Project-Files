import Foundation

struct Crop: Codable {
    var name: String
    var pounds: Int
}

struct Harvest: Codable {
    var farmName: String
    var crops: [Crop]
}

let harvestJSON = """
{
    "farmName": "Ashton Acres",
    "crops": [
        { "name": "Carrots", "pounds": 120 },
        { "name": "Beets", "pounds": 85 }
    ]
}
"""
let harvestData = Data(harvestJSON.utf8)


/*:
## Exercise - Catch One Kind of Error

 Decode `harvestData` into a `Harvest`, and print `farmName` when it works. Add a `catch DecodingError.keyNotFound(let key, _)` above your general `catch`. Inside it, print `"Missing key: \(key.stringValue)"`.
 */
do {
    let decoder = JSONDecoder()
    
    let decoded = try decoder.decode(Harvest.self, from: harvestData)
    print(decoded.farmName)
} catch DecodingError.keyNotFound(let key, _) {
    print("Missing key: \(key.stringValue)")
} catch {
    print(error)
}




//:  Delete the `"farmName"` line and run the playground. The console should show `Missing key: farmName`. Undo the change, and the farm name should print again.


/*:
 [Previous](@previous)  |  page 8 of 9  |  [Next: Black Diamond - Dates Without Times](@next)
 */
