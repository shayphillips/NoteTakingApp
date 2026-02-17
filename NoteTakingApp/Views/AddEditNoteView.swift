//
//  AddEditNoteView.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//
//  Add / edit note

import SwiftUI

struct AddEditNoteView: View {
    
    @EnvironmentObject var noteViewModel: NotesViewModel
    @Environment(\.dismiss) var dismiss
    
    var note: Note?
    
    @State private var noteTitle: String = ""
    @State private var noteContent: String = ""
    @State private var errorMessage: String? = nil
    

    var body: some View {
        VStack {

            // Save Button
            HStack{
                Text("New Note")
                    .font(.title)
                    .foregroundColor(.blue)
                
                Spacer()
                
                Button("Save"){
                    if noteTitle.isEmpty{
                        errorMessage = "Task title cannot be blank."
                    } else {
                        noteViewModel.addNote(title: noteTitle, content: noteContent)
                        dismiss()
                    }
                }
                .padding(.vertical, 10)
            }
            
            // Error message
            if let errorMessage = errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
            }
            

                Form {
                    Section {
                        TextField("Note Title", text: $noteTitle)
                        TextEditor(text: $noteContent)
                    }
                }

            

            
            Spacer()
        }
        .padding()
    }
}


#Preview {
    AddEditNoteView(note: Note(title: "Task 1", content: "to do list"))
}
