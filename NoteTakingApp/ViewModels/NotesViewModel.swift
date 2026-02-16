//
//  NotesViewModel.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//

import Foundation
import Combine


class NotesViewModel: ObservableObject {
    private var notesData: Data?
    @Published var notes: [Note] = [] {
        didSet{
            
        }
    }
    
    init() {
        loadNotes()
    }
    
    func addNote(title: String, content: String) {
        guard !title.isEmpty else { return }
        
        let newNote = Note(title: title, content: content)
        notes.append(newNote)
    }
    
    func updateNote(note: Note, title: String, content: String) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index].title = title
            notes[index].content = content
        }
    }
    
    func toggleCompletion(note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index].isCompleted.toggle()
        }
    }
    
    func deleteNotes(at offsets: IndexSet) {
       // method to remove items at specific position
    }
    
    func saveNotes() {
        // encoding method: convert notes to savable format
        // error handling of encoding
    }
    
    func loadNotes() {
        // decoding method: retrieve saved notes
        // error handling or decoding and missing data
    }
    
    
    
    
}
