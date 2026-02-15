//
//  NotesViewModel.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//

import Foundation
import Combine


class NotesViewModel: ObservableObject {
    @Published var notes: [Note] = []
    
    func addNote(title: String) {
        guard !title.isEmpty else { return }
        
        let newNote = Note(title: title)
        notes.append(newNote)
    }
    
    
}
