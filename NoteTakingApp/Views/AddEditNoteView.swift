//
//  AddEditNoteView.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//
//  Add / edit note

import SwiftUI

struct AddEditNoteView: View {
    var note: Note
    var body: some View {
        VStack {

            HStack{

                Spacer()
                Button("Save"){
                    
                }
            }
            
            HStack{
                // Title of View: Edit
                Text("Edit Note")
                    .font(.largeTitle)
                    .bold()
                
//                TextField(note.title, text: note.title)
//                    .textFieldStyle(RoundedBorderTextFieldStyle())
              
                Spacer()
            }
                 
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    AddEditNoteView(note: Note(title: "Hello"))
}
