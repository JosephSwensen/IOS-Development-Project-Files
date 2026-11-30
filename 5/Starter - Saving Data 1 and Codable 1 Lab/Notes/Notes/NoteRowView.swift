//
//  NoteRowView.swift
//  Notes
//
//  Created by Jane Madsen on 11/30/26.
//

import SwiftUI

struct NoteRowView: View {
    let note: Note

    // This should match the toggle in SettingsView, but it doesn't yet.
    @AppStorage(SettingsKey.showBodyPreview) private var showsBodyPreview = true

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(note.title.isEmpty ? "Untitled" : note.title)
                .font(.headline)

            if showsBodyPreview && !note.body.isEmpty {
                Text(note.body)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Text(note.lastUpdated.formatted(date: .abbreviated, time: .shortened))
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    List {
        NoteRowView(note: Note.sampleNotes[0])
    }
}
