//
//  NotesViewModel.swift
//  Notes
//
//  Created by Jane Madsen on 11/30/26.
//

import SwiftUI

@Observable
class NotesViewModel {
    
    var errorMessage: String = ""
    var isShowing: Bool = false
    
    private let fileURL = URL.documentsDirectory.appending(path: "notes.json")
    
    var notes: [Note] = [] {
        didSet {
            saveNotes()
        }
    }

    init() {
        print(fileURL)
        loadNotes()
    }

    func addNote() {
        let newNote = Note(title: "New Note", body: "", lastUpdated: .now)
        notes.insert(newNote, at: 0)
    }

    func deleteNotes(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
    }
    
    func saveNotes() {
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = .prettyPrinted
            
            let notesData = try encoder.encode(notes)
            
            try notesData.write(to: fileURL)
        } catch {
            errorMessage = "Your notes couldn't be loaded"
            print("Couldn't save notes: \(error)")
        }
    }
    
    func loadNotes() {
        guard FileManager.default.fileExists(atPath: fileURL.path()) else {
            return
        }
        
        guard let savedNotes = try? Data(contentsOf: fileURL) else {
            return
        }
        
        do {
            let decoder = JSONDecoder()
            let notes = try decoder.decode([Note].self, from: savedNotes)
            self.notes = notes
        } catch {
            print("Couldn't load notes: \(error)")
        }
    }
}
