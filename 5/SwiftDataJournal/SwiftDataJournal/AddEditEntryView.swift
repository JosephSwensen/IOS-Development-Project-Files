//
//  AddEditEntryView.swift
//  SwiftDataJournal
//
//  Created by Joseph Swensen on 12/8/26.
//

import SwiftUI
import SwiftData

struct AddEditEntryView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    var entry: EntryModel?
    @State var entryTitle: String = ""
    @State var entryBody: String = ""
    @State var isSave: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack {
                TextField("Enter Title", text: $entryTitle)
                    .padding()
                    .font(.largeTitle)
                TextEditor(text: $entryBody)
                    .padding()
        }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Save") {
                        if let existing = entry {
                            dismiss()
                            
                        } else {
                            let newEntry = EntryModel(title: entryTitle, body: entryBody, createdAt: Date(), updatedAt: Date())
                            modelContext.insert(newEntry)
                            dismiss()
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    AddEditEntryView()
}
