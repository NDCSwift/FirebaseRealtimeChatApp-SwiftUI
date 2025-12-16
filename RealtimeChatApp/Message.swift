//
    // Project: RealtimeChatApp
    //  File: Message.swift
    //  Created by Noah Carpenter
    //  🐱 Follow me on YouTube! 🎥
    //  https://www.youtube.com/@NoahDoesCoding97
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Fun Fact: Cats have five toes on their front paws, but only four on their back paws! 🐾
    //  Dream Big, Code Bigger
    

import Foundation

struct Message: Identifiable {
    let id: String
    let text: String
    let senderID: String
    let timestamp: Date
}
