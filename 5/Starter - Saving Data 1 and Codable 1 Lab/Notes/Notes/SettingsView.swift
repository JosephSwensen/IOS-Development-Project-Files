//
//  SettingsView.swift
//  Notes
//
//  Created by Jane Madsen on 11/30/26.
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss

    // This should match the setting in NoteRowView, but it doesn't yet.
    @AppStorage(SettingsKey.showBodyPreview) private var showsBodyPreview = true

    var body: some View {
        NavigationStack {
            Form {
                Toggle("Show Note Previews", isOn: $showsBodyPreview)
            }
            .navigationTitle("Settings")
            .toolbar {
                Button("Done") {
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}
