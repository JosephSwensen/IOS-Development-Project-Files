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
    @State var showSheet: Bool = false

    var body: some View {
        NavigationSplitView {
            List {
                ForEach(entrys) { entry in
                    NavigationLink {
                        AddEditEntryView(entry: entry)
                    } label: {
                        VStack {
                            Text(entry.title)
                            Text("\(entry.createdAt)")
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
                        AddEditEntryView()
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
                modelContext.delete(entrys[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: EntryModel.self, inMemory: true)
}
