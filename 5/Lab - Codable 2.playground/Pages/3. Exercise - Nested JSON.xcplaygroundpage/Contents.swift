import Foundation

let orderJSON = """
{
    "orderNumber": 5521,
    "pickupBooth": 12,
    "customer": { "name": "Priya Shah", "phone": "801-555-0142" },
    "items": [
        { "product": "Honeycrisp Apples", "quantity": 6, "price": 0.95 },
        { "product": "Raw Honey (16 oz)", "quantity": 1, "price": 11.50 },
        { "product": "Salad Mix", "quantity": 2, "price": 4.25 }
    ]
}
"""
let orderData = Data(orderJSON.utf8)

/*:
## Exercise - Nested JSON

 Write one `Codable` struct for each object in the JSON: `Customer`, `OrderItem` and `Order`. `Order` must have a `customer` property of type `Customer` and an `items` property of type `[OrderItem]`.
 */
struct Customer: Codable {
    var name: String
    var phone: String
}

struct OrderItem: Codable {
    var product: String
    var quantity: Int
    var price: Double
}

struct Order: Codable {
    var orderNumber: Int
    var pickupBooth: Int
    var customer: Customer
    var items: [OrderItem]
}




/*:
 Decode `orderData` into an `Order`. Print the order using values from all three levels. Add up `quantity * price` for each item to get the total. (Hint: `total.formatted(.currency(code: "USD"))` turns a `Double` into text like `$25.70`.) Your output should match this:

     Order 5521 for Priya Shah, pick up at booth 12
     6 x Honeycrisp Apples
     1 x Raw Honey (16 oz)
     2 x Salad Mix
     Total: $25.70
 */
do {
    let decoder = JSONDecoder()
    
    let decoded = try decoder.decode(Order.self, from: orderData)
    print("Order \(decoded.orderNumber) for \(decoded.customer.name), pick up at booth \(decoded.pickupBooth)")
    var total: Double = 0
    
    for item in decoded.items {
        print("\(item.quantity) x \(item.product)")
        total += item.price * Double(item.quantity)
    }
    print("Total: \(total.formatted(.currency(code: "USD")))")
    
} catch {
    print(error)
}




/*:
 [Previous](@previous)  |  page 3 of 9  |  [Next: Exercise - Optional Fields](@next)
 */
