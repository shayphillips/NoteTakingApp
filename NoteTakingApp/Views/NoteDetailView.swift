//
//  NoteDetailView.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//
//  View note details


import SwiftUI

struct NoteDetailView: View {

    @EnvironmentObject var noteViewModel: NotesViewModel
    var note: Note
    
    var body: some View {
        
        NavigationStack{
            VStack {
                
                
                // Edit Note Link
                HStack{
                    Spacer()
                    NavigationLink(destination: AddEditNoteView()){
                        Image(systemName: "square.and.pencil")
                            .resizable()
                            .frame(width: 30, height: 30)
                    }

                }
                
                // Title of note
                HStack{
                    Text(note.title)
                        .font(.title)
                        .fontWeight(.bold)
                        .padding(.vertical, 10)
                        .strikethrough(note.isCompleted)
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
                    noteViewModel.toggleCompletion(note: note)
                    
                } label: {
                    Text(note.isCompleted ? "Mark as Incomplete" : "Mark as Complete")
                }
                
                .frame(width: 350, height: 60)
                .foregroundColor(.white)
                .background(note.isCompleted ? .orange :.green)
                .cornerRadius(15)
                
                
                
                
                
            }
            
        }
        .padding()
    }
}

#Preview {
    NoteDetailView(note: Note(title: "Task 1", content: "to do list"))
}
