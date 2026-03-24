//
//  ContentView.swift
//  Lab5.2
//
//  Created by radin on 2026-03-23.
//

import SwiftUI

struct EmojiEntry: Identifiable {
    let id = UUID() // Identifiable requirement
    let emoji: String
    let meaning: String
}

struct ContentView: View {
    let items = [
            EmojiEntry(emoji: "😂", meaning: "Laughing out loud."),
            EmojiEntry(emoji: "🥰", meaning: "Feeling loved."),
            EmojiEntry(emoji: "🔥", meaning: "Something is exciting or popular."),
            EmojiEntry(emoji: "🍕", meaning: "Food item.")
        ]
    
    var body: some View {
        NavigationStack{
            List(items){
                item in
                
                NavigationLink(destination: {DetailView(item:item)}){
                    Text(item.emoji)
                }
            }
        }
    }
}
struct DetailView: View{
    let item: EmojiEntry
    
    var body: some View{
        VStack{
            Text(item.emoji)
            Text(item.meaning)
        }
    }
}
#Preview {
    ContentView()
}
