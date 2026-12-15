//
//  AddJournalView.swift
//  SwiftDataJournal
//
//  Created by Joseph Swensen on 12/9/26.
//

import SwiftUI
import SwiftData

struct AddJournalView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State var AddJournalTitleText: String = ""
    var journal: Journal?
    
    var body: some View {
        NavigationStack {
            VStack {
                TextField("Add Journal Title", text: $AddJournalTitleText)
                    .frame(width: 200)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Save") {
                        if journal != nil {
                            dismiss()
                        } else {
                            
                            let newJournal = Journal(journalTitle: AddJournalTitleText)
                            modelContext.insert(newJournal)
                            
                            dismiss()
                        }
                    }
                }
            }
        }
    }
}
