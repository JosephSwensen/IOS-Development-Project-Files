//
//  Journal.swift
//  SwiftDataJournal
//
//  Created by Joseph Swensen on 12/9/26.
//

import Foundation
import SwiftData



@Model
class Journal: Identifiable {
    var id: UUID = UUID()
    var journalTitle: String = ""
    var entryCount: Int = 0
    var entrys: [EntryModel] = []
    @Relationship(deleteRule: .cascade, inverse: \EntryModel.journal) var entry: EntryModel
    
    init(id: UUID = UUID(), journalTitle: String = "", entrys: [EntryModel] = [], entryCount: Int = 0, entry: EntryModel) {
        self.id = id
        self.journalTitle = journalTitle
        self.entrys = entrys
        self.entryCount = entryCount
        self.entry = entry
    }
}
