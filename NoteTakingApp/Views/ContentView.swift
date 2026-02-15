//
//  ContentView.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//
//  Note home page

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {

            HStack{
                // Add New Note Button
                Spacer()
                Button{
                    
                } label: {
                    Image(systemName: "plus")
                        .resizable()
                        .frame(width: 20, height: 20)
                }
            }
            
            HStack{
                // Title
                Text("Notes")
                    .font(.largeTitle)
                    .bold()
                
                Spacer()
            }
            
            
            
            
            
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
