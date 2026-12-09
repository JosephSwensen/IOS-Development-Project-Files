//
//  ContentView.swift
//  SwiftDataJournal
//
//  Created by Joseph Swensen on 12/8/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var entrys: [EntryModel]
    @Query private var journals: [Journal]
    @State var showSheet: Bool = false

    var body: some View {
        NavigationSplitView {
            List {
                ForEach(journals) { journal in
                    NavigationLink {
                        JournalView(journal: journal)
                    } label: {
                        VStack {
                            Text(journal.journalTitle)
                            Text("Entry Count: \(journal.entryCount)")
                        }
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: addItem) {
                        Label("Add Item", systemImage: "plus")
                    }
                    .sheet(isPresented: $showSheet) {
                        AddJournalView()
                    }
                }
            }
        } detail: {
            Text("Select an item")
        }
    }

    private func addItem() {
            showSheet = true
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(journals[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: EntryModel.self, inMemory: true)
}
