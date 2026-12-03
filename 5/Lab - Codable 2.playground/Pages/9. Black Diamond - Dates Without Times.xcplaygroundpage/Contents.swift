/*:
## Black Diamond - Dates Without Times

 This page is optional. The market's newest endpoint wraps its results in an object and sends dates without a time.
 */


import Foundation

let newVendorsJSON = """
{
    "count": 2,
    "results": [
        { "farm_name": "Ashton Acres", "joined_on": "2019-05-04" },
        { "farm_name": "Wasatch Honey Co.", "joined_on": "2022-06-11" }
    ]
}
"""
let newVendorsData = Data(newVendorsJSON.utf8)


/*:
 Decode it so `joinedOn` is a `Date`, not a `String`. `.iso8601` will fail, because these dates have no time. You will need a `DateFormatter` with its `dateFormat` set to `"yyyy-MM-dd"`, and the decoder's `dateDecodingStrategy` set to `.formatted(yourFormatter)`.

 Print each vendor with `formatted(date: .long, time: .omitted)`, like `Ashton Acres joined on May 4, 2019`. Then print a warning if `count` doesn't match the number of results. Change `count` to `3` and check that the warning shows.
 */





/*:
 [Previous](@previous)  |  page 9 of 9
 */
