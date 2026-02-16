//
//  NoteDetailView.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//
//  View note details


import SwiftUI

struct NoteDetailView: View {
//    var notesViewModel: NotesViewModel
    var note: Note
    var body: some View {
        VStack {

            // Edit Note Button
            HStack{
                Spacer()
                Button{
                    
                } label: {
                    Image(systemName: "square.and.pencil")
                        .resizable()
                        .frame(width: 30, height: 30)
                }
            }
            
            // Title of View
            HStack{
                Text("Note Details")
                    .font(.largeTitle)
                    .bold()
                Spacer()
            }
            
            // Title of note
            HStack{
                Text(note.title)
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.vertical, 10)
                Spacer()
            }
            
            HStack{
                
                Text(note.content)
                    .padding(.vertical, 10)
                Spacer()
            }
            
            
                
                 
            // Display note title and content
            Spacer()
            
            Button{
//                notesViewModel.toggleCompletion(note: note)

            } label: {
                Text(note.isCompleted ? "Mark as Incomplete" : "Mark as Complete")
            }
            
            .frame(width: 350, height: 60)
            .foregroundColor(.white)
            .background(note.isCompleted ? .red :.green)
            .cornerRadius(15)
            
            
            
            
            
        }
        .padding()
    }
}

#Preview {
    NoteDetailView(note: Note(title: "Task 1", content: "to do list"))
}
