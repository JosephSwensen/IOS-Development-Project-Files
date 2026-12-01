//
//  NotesListView.swift
//  Notes
//
//  Created by Jane Madsen on 11/30/26.
//

import SwiftUI

struct NotesListView: View {
    @State private var viewModel = NotesViewModel()
    @State private var showingSettings = false

    var body: some View {
        NavigationStack {
            List {
                ForEach($viewModel.notes) { $note in
                    NavigationLink {
                        NoteDetailView(note: $note)
                    } label: {
                        NoteRowView(note: note)
                    }
                }
                .onDelete { offsets in
                    viewModel.deleteNotes(at: offsets)
                }
            }
            .alert("Somthing Went Wrong", isPresented: $viewModel.isShowing) {
                
            } message: {
                Text(viewModel.errorMessage)
            }
            .navigationTitle("Notes")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Settings", systemImage: "gearshape") {
                        showingSettings = true
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add Note", systemImage: "plus") {
                        viewModel.addNote()
                    }
                }
            }
            .sheet(isPresented: $showingSettings) {
                SettingsView()
            }
        }
    }
}

#Preview {
    NotesListView()
}
