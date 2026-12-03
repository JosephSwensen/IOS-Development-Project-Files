/*:
## Exercise - Follow the Coding Path

 One farm sent its harvest report, and it won't decode. The structs below are correct. The JSON has one bad value.
 */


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
        { "name": "Beets", "pounds": 85 },
        { "name": "Kale", "pounds": 40 },
        { "name": "Onions", "pounds": 200 }
    ]
}
"""
let harvestData = Data(harvestJSON.utf8)


//:  Decode `harvestData` into a `Harvest`. Print the whole `error` in the `catch`. Run the playground, and use the error's kind and its `codingPath` to find the bad value.
do {
    let decoder = JSONDecoder()
    
    let decoded = try decoder.decode(Harvest.self, from: harvestData)
    var totalPounds = 0
    for crop in decoded.crops {
        totalPounds += crop.pounds
    }
    print("\(decoded.farmName) harvested \(totalPounds) pounds")
} catch {
    print(error)
}




//:  Fix the JSON, not the structs. When it decodes, add up every crop's `pounds` and print `Ashton Acres harvested 445 pounds`.


/*:
 [Previous](@previous)  |  page 6 of 9  |  [Next: Exercise - Break It Three Ways](@next)
 */
