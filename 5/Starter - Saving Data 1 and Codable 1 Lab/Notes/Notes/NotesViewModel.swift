//
//  NotesViewModel.swift
//  Notes
//
//  Created by Jane Madsen on 11/30/26.
//

import SwiftUI

@Observable
class NotesViewModel {
    
    
    var notes: [Note] = Note.sampleNotes {
        didSet {
            saveNotes()
        }
    }

    init() {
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
            UserDefaults.standard.set(notesData, forKey: SettingsKey.savedNotes)
            let notesDataString = String(data: notesData, encoding: .utf8)
            if let notesDataString {
                print(notesDataString)
            } else {
                print("No notes Found")
            }
        } catch {
            print("Couldn't save notes: \(error)")
        }
    }
    
    func loadNotes() {
        guard let savedNotes = UserDefaults.standard.data(forKey: SettingsKey.savedNotes) else {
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
