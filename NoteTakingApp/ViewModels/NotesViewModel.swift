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
    
//    @Published var note: NotesModel?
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

//        do {
//            let encoder = JSONEncoder()
//            let data = try encoder.encode(note)
//            let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!.appendingPathComponent("notes.json")
//            try data.write(to: url)
//            self.note = note
//        }
//        catch {
//            print("Error saving notes: \(error.localizedDescription)")
//        }
    }
    
    func loadNotes() {
        
//        do {
//            let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!.appendingPathComponent("notes.json")
//            let data = try Data(contentsOf: url)
//            let decoder = JSONDecoder()
//            let note = try decoder.decode(NotesModel.self, from: data)
//            self.note = note
//        }
//        catch {
//            print("Error loading notes: \(error.localizedDescription)")
//        }
    }
    
    
    
    
}
