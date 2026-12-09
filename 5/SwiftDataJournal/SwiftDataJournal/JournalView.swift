//
//  JournalView.swift
//  SwiftDataJournal
//
//  Created by Joseph Swensen on 12/9/26.
//

import SwiftData
import SwiftUI

struct JournalView: View {
    @Environment(\.modelContext) private var modelContext
    @State var showSheet: Bool = false
    var journal: Journal?
    
    private func addItem() {
            showSheet = true
    }

    
    var body: some View {
            List {
                ForEach(journal!.entrys) { entry in
                    NavigationLink {
                        AddEditEntryView()
                       
                    } label: {
                        VStack {
                            Text(entry.title)
                            Text("\(entry.createdAt)")
                        }
                    }
                
            }
        }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: addItem) {
                        Label("Add Item", systemImage: "plus")
                    }
                    .sheet(isPresented: $showSheet) {
                        AddEditEntryView()
                    }
                }
            }
        .navigationTitle(journal!.journalTitle)
    }
}
