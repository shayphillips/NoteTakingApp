//
//  ContentView.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//
//  Note home page

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var noteViewModel: NotesViewModel
    var body: some View {
        
        NavigationStack{
            
            VStack {

                HStack{
                    // Add Note Link
                    Spacer()
                    NavigationLink(destination: AddEditNoteView()){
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
                
                
                
                List {
//                    ForEach(noteViewModel.notes) { item in
//                        
//                        NavigationLink(destination: NoteDetailView(note: Note(title: item.title, content: item.content))){
//
//            
//                        }
//                        
//                        
//                        
//                    }
                }
            
                
                
                
                
                Spacer()
            }
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
        .environmentObject(NotesViewModel())
}
