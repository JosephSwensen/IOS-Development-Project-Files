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
    @Relationship(deleteRule: .cascade, inverse: \EntryModel.journal)
    var entrys: [EntryModel] = []
    
    init(id: UUID = UUID(), journalTitle: String = "", entrys: [EntryModel] = [], entryCount: Int = 0) {
        self.id = id
        self.journalTitle = journalTitle
        self.entrys = entrys
        self.entryCount = entryCount
    }
}
