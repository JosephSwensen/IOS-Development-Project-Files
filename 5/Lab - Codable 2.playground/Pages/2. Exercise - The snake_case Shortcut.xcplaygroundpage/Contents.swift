/*:
## Exercise - The snake_case Shortcut

 This is the same JSON as the last page.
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


//:  Make a struct named `VendorSummary` with the properties `vendorId: Int`, `farmName: String`, `boothNumber: Int` and `acceptsCards: Bool`. Do not give it a `CodingKeys` enum.
struct VendorSummary: Codable {
    var vendorId: Int
    var farmName: String
    var boothNumber: Int
    var accptsCards: Bool
}




//:  Create a `JSONDecoder` and set its `keyDecodingStrategy` to `.convertFromSnakeCase`. Use it to decode `vendorsData` into `[VendorSummary]`, then print the same three lines as the last page. The output should be identical.
do {
    let decoder = JSONDecoder()
    decoder.keyDecodingStrategy = .convertFromSnakeCase
    
    let decoded = try decoder.decode([VendorSummary].self, from: vendorsData)
    for vendor in decoded {
        let paymentMethod = vendor.accptsCards ? "cards accepted" : "cash only"
        print("Booth \(vendor.boothNumber): \(vendor.farmName) (\(paymentMethod))")
    }
} catch {
    print(error)
}




/*:
 [Previous](@previous)  |  page 2 of 9  |  [Next: Exercise - Nested JSON](@next)
 */
