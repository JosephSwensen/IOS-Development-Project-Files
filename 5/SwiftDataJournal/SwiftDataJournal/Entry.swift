//
//  Entry.swift
//  SwiftDataJournal
//
//  Created by Joseph Swensen on 12/8/26.
//
import Foundation
import SwiftData

@Model
class EntryModel: Identifiable {
    var id = UUID()
    var title: String
    var body: String
    var createdAt: Date
    var updatedAt: Date
    var journal: Journal?
    
    init(id: UUID = UUID(), title: String, body: String, createdAt: Date, updatedAt: Date) {
        self.id = id
        self.title = title
        self.body = body
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.journal = journal
    }
}
