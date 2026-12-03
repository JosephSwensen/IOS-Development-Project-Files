/*:
## Exercise - CodingKeys

 The Lehi Winter Market is getting an app, and you are writing the code that reads its data. The market's server team built the API in a hurry. Some keys are in snake_case, some objects are inside other objects, some values are missing, and every date is sent as text.

 Every page in this playground gives you JSON from one part of that API, already turned into `Data`. Your job is to write `Codable` structs that decode it. Use a `do`/`catch` for every decode, and print the whole `error` in the `catch` so you can read it.

 Xcode may warn that a `Data` constant is never used. That warning goes away once you decode it.
 */


import Foundation

let vendorsJSON = """
[
    { "vendor_id": 101, "farm_name": "Ashton Acres", "booth_number": 12, "accepts_cards": true },
    { "vendor_id": 102, "farm_name": "Wasatch Honey Co.", "booth_number": 7, "accepts_cards": false },
    { "vendor_id": 103, "farm_name": "Lehi Roller Greens", "booth_number": 3, "accepts_cards": true }
]
"""
let vendorsData = Data(vendorsJSON.utf8)


//:  Make a struct named `Vendor` that conforms to `Codable`, with the properties `id: Int`, `farmName: String`, `boothNumber: Int` and `acceptsCards: Bool`. Add a `CodingKeys` enum so each property reads the right JSON key. `id` must read `"vendor_id"`.
struct Vendor: Codable {
    var id: Int
    var farmName: String
    var boothNumber: Int
    var acceptsCards: Bool
    
    enum CodingKeys: String, CodingKey {
        case id = "vendor_id"
        case farmName = "farm_name"
        case boothNumber = "booth_number"
        case acceptsCards = "accepts_cards"
    }
}




/*:
 Decode `vendorsData` into `[Vendor]`. Loop over the vendors and print one line for each. Your output should match this:

     Booth 12: Ashton Acres (cards accepted)
     Booth 7: Wasatch Honey Co. (cash only)
     Booth 3: Lehi Roller Greens (cards accepted)
 */

do {
    let vendors = try JSONDecoder().decode([Vendor].self, from: vendorsData)
    for vendor in vendors {
        let paymentMethod = vendor.acceptsCards ? "cards accepted" : "cash only"
        print("Booth \(vendor.boothNumber): \(vendor.farmName) (\(paymentMethod))")
    }
} catch {
    print(error)
}




/*:
 page 1 of 9  |  [Next: Exercise - The snake_case Shortcut](@next)
 */
