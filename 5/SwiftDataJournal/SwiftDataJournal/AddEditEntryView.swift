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
    private let entry: EntryModel?
    private let journal: Journal?
    @State private var entryTitle: String
    @State private var entryBody: String
    @State private var saveError: String?
    @State private var showSaveError = false

    init(entry: EntryModel? = nil, journal: Journal? = nil) {
        self.entry = entry
        self.journal = journal ?? entry?.journal
        _entryTitle = State(initialValue: entry?.title ?? "")
        _entryBody = State(initialValue: entry?.body ?? "")
    }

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
                    Button("Save", action: saveEntry)
                }
            }
            .alert("Couldn't Save Entry", isPresented: $showSaveError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(saveError ?? "Please try again.")
            }
        }
    }

    private func saveEntry() {
        let savedEntry: EntryModel
        if let entry {
            savedEntry = entry
        } else {
            savedEntry = EntryModel(
                title: entryTitle,
                body: entryBody,
                createdAt: Date(),
                updatedAt: Date()
            )
            modelContext.insert(savedEntry)
            savedEntry.journal = journal
        }
        savedEntry.title = entryTitle
        savedEntry.body = entryBody
        savedEntry.updatedAt = Date()

        do {
            try modelContext.save()
            dismiss()
        } catch {
            if entry == nil {
                modelContext.delete(savedEntry)
            }
            saveError = error.localizedDescription
            showSaveError = true
        }
    }
}

#Preview {
    AddEditEntryView()
        .modelContainer(for: Journal.self, inMemory: true)
}
