import Foundation

let marketDaysJSON = """
[
    { "location": "Thanksgiving Point", "opensAt": "2026-12-05T16:00:00Z", "closesAt": "2026-12-05T21:00:00Z" },
    { "location": "Lehi Legacy Center", "opensAt": "2026-12-12T16:00:00Z", "closesAt": "2026-12-12T21:00:00Z" }
]
"""
let marketDaysData = Data(marketDaysJSON.utf8)


/*:
## Exercise - Dates

 Make a struct named `MarketDay` with `location: String`, `opensAt: Date` and `closesAt: Date`. Decode `marketDaysData` into `[MarketDay]` with a plain `JSONDecoder()` and run the playground. The console should show an error that starts with `typeMismatch` and says it expected a `Double` but found a string.
 */
struct MarketDay: Codable {
    var location: String
    var opensAt: Date
    var closesAt: Date
}

do {
    let decoder = JSONDecoder()
    decoder.dateDecodingStrategy = .iso8601
    
    let decoded = try decoder.decode([MarketDay].self, from: marketDaysData)
    
    for marketDay in decoded {
        print("\(marketDay.location): \(marketDay.opensAt.formatted(date: .abbreviated, time: .shortened)) \(marketDay.closesAt.formatted(date: .omitted, time: .shortened))")
    }
} catch {
    print(error)
}



/*:
 Set the decoder's `dateDecodingStrategy` to `.iso8601` and run it again. It should decode both market days.

 Print each market day. Use `formatted(date: .abbreviated, time: .shortened)` for `opensAt` and `formatted(date: .omitted, time: .shortened)` for `closesAt`. In Mountain Time your output looks like this. If your Mac is set to a different time zone, the times will be different, and that's fine.

     Thanksgiving Point: Dec 5, 2026 at 9:00 AM to 2:00 PM
     Lehi Legacy Center: Dec 12, 2026 at 9:00 AM to 2:00 PM
 */





/*:
 [Previous](@previous)  |  page 5 of 9  |  [Next: Exercise - Follow the Coding Path](@next)
 */
