//
//  ContentView.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//
//  Note home page

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var notesViewModel: NotesViewModel
    var body: some View {
        
        NavigationStack{
            
            VStack {

                HStack{
                    Text("Notes")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    // Add Note Link
                    Spacer()
                    NavigationLink(destination: AddEditNoteView()){
                        Image(systemName: "plus")
                            .resizable()
                            .frame(width: 20, height: 20)
                    }
                }
                
                List(notesViewModel.notes) { note in
                    NoteRowView(note: note)
    
                }

                Spacer()
            }
            
        }
        .padding()
    }
}

struct NoteRowView: View {
    var note: Note
    var body: some View {
        
        NavigationView {
            VStack {
        
                NavigationLink(destination: NoteDetailView(note: note)) {
                    VStack {
                        HStack{
                            Text(note.title)
                                .fontWeight(.bold)
                                .foregroundColor(note.isCompleted ? .orange: .green)
                                .strikethrough(note.isCompleted, color: .black)
                            Spacer()
                        }
                        HStack{
                            Text(note.content)
                                .foregroundColor(.gray)
                            Spacer()
                        }
                    }
                }
                
                
            }
            
        }
        .frame(width: 300, height: 100)
    }
}

#Preview {
    ContentView()
        .environmentObject(NotesViewModel())
}
#Preview {
    NoteRowView(note: Note(title: "Note 1"))
}
