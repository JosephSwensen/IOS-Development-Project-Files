//
//  NoteDetailView.swift
//  Notes
//
//  Created by Jane Madsen on 11/30/26.
//

import SwiftUI

struct NoteDetailView: View {
    @Binding var note: Note

    var body: some View {
        Form {
            Section("Title") {
                TextField("Title", text: $note.title)
            }

            Section("Body") {
                TextEditor(text: $note.body)
                    .frame(minHeight: 250)
            }

            Section {
                Text("Last updated \(note.lastUpdated.formatted(date: .abbreviated, time: .shortened))")
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle(note.title.isEmpty ? "Untitled" : note.title)
        .navigationBarTitleDisplayMode(.inline)
        .onChange(of: note.title) {
            note.lastUpdated = .now
        }
        .onChange(of: note.body) {
            note.lastUpdated = .now
        }
    }
}

#Preview {
    @Previewable @State var previewNote = Note.sampleNotes[0]

    NavigationStack {
        NoteDetailView(note: $previewNote)
    }
}
