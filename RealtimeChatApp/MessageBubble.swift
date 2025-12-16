//
    // Project: RealtimeChatApp
    //  File: MessageBubble.swift
    //  Created by Noah Carpenter
    //  🐱 Follow me on YouTube! 🎥
    //  https://www.youtube.com/@NoahDoesCoding97
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Fun Fact: Cats have five toes on their front paws, but only four on their back paws! 🐾
    //  Dream Big, Code Bigger
    

import SwiftUI

struct MessageBubble: View {
    let message: Message
    let isMe: Bool
    var body: some View {
        HStack{
            if isMe { Spacer() }
            Text(message.text)
                .padding()
                .background(isMe ? Color.blue : Color.green)
                .foregroundStyle(.white)
                .cornerRadius(12)
            if !isMe { Spacer() }
        }
        .padding(.horizontal)
    }
}

