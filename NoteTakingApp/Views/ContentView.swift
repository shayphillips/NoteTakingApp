//
//  ContentView.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//
//  Note home page

import SwiftUI

struct ContentView: View {
    var note: Note
    var body: some View {
        
        NavigationStack{
            
            VStack {

                HStack{
                    // Add Note Link
                    Spacer()
                    NavigationLink(destination: AddEditNoteView(note: note)){
                        Image(systemName: "plus")
                            .resizable()
                            .frame(width: 20, height: 20)
                    }
                    
                }
                
                HStack{
                    // Title of View
                    Text("Notes")
                        .font(.largeTitle)
                        .bold()
                    
                    Spacer()
                }
                
                NavigationLink(destination: NoteDetailView(note: note)){
                    VStack{
                        HStack{
                            Text(note.title)
                                .fontWeight(.bold)
                            Spacer()
                        }
                        HStack{
                            Text(note.content)
                            Spacer()
                        }
                    }
                    .padding()
                }
                
                
                
                
                Spacer()
            }
            
        }
        
        
        
        .padding()
    }
}

#Preview {
    ContentView(note: Note(title: "Task 1", content: "to do list"))
        .environmentObject(NotesViewModel())
}
