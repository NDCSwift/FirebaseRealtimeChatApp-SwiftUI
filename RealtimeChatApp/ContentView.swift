//
    // Project: RealtimeChatApp
    //  File: ContentView.swift
    //  Created by Noah Carpenter
    //  🐱 Follow me on YouTube! 🎥
    //  https://www.youtube.com/@NoahDoesCoding97
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Fun Fact: Cats have five toes on their front paws, but only four on their back paws! 🐾
    //  Dream Big, Code Bigger
    

import SwiftUI

struct ContentView: View {
    @StateObject private var authVM = AuthViewModel()
    @StateObject private var chatVM = ChatViewModel()
    @State private var messageText = ""
    var body: some View {
        VStack {
            ScrollView{
                LazyVStack(alignment: .leading){
                    ForEach(chatVM.messages) { message in
                        MessageBubble(message: message, isMe: message.senderID == authVM.userID)
                    }
                }
                
            }
            HStack{
                TextField("Message...", text: $messageText)
                    .textFieldStyle(.roundedBorder)
                
                Button("Send"){
                    chatVM.sendMessage(text: messageText, senderID: authVM.userID!)
                    messageText = ""
                }
                .disabled(authVM.userID == nil || messageText.isEmpty)
            }

        }
        .padding()
        .task {
            if authVM.userID != nil {
                chatVM.startListening()
            }
        }
        .onChange(of: authVM.userID) {
            uid in
            
            if uid != nil {
                chatVM.startListening()
            }
        }
    }
}

#Preview {
    ContentView()
}
