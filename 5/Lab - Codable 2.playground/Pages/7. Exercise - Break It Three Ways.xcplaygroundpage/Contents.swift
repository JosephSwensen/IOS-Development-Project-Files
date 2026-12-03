/*:
## Exercise - Break It Three Ways

 This harvest report decodes. You are going to break it on purpose.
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


//:  Decode `harvestData` into a `Harvest` and print the whole `error` in the `catch`. Run it once to check that it decodes.
do {
    let decoder = JSONDecoder()
    
    let decoded = try decoder.decode(Harvest.self, from: harvestData)
    print(decoded.farmName)
    for crop in decoded.crops {
        print("\(crop.name) \(crop.pounds)")
    }
} catch {
    print(error)
}




/*:
 Make each change below one at a time. Run the playground and check that the first word of the error matches. Undo the change before you make the next one.

 1. Delete the `"farmName"` line. The error should start with `keyNotFound`.
 2. Change Onions to `"pounds": null`. The error should start with `valueNotFound`.
 3. Delete the comma after the Carrots object. The error should start with `dataCorrupted`.
 */


/*:
 [Previous](@previous)  |  page 7 of 9  |  [Next: Exercise - Catch One Kind of Error](@next)
 */
