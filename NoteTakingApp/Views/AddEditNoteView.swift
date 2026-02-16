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
    
    @State private var noteTitle: String = ""
    @State private var noteContent: String = ""
    @State private var errorMessage: String? = nil
    var body: some View {
        VStack {

            // Save Button
            HStack{
                Spacer()
                Button("Save"){
                    if noteTitle.isEmpty{
                        errorMessage = "Task title cannot be blank."
                    } else {
                        noteViewModel.addNote(title: noteTitle, content: noteContent)
                    }
                }
                .padding(.vertical, 10)
            }
            
            
            // New Note Form
            Form {
                
                Section(header: Text("New Note")) {
                    TextField("Note Title", text: $noteTitle)
                    TextEditor(text: $noteContent)
                }
                
            }
            .onSubmit {
                print("form submitted")
            }
            

            
            Spacer()
        }
        .padding()
    }
}




#Preview {
    AddEditNoteView()
}
