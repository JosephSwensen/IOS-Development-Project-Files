//
//  Item.swift
//  SwiftDataJournal
//
//  Created by Joseph Swensen on 12/8/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
