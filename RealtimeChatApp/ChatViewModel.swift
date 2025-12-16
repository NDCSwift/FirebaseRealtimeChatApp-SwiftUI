//
    // Project: RealtimeChatApp
    //  File: ChatViewModel.swift
    //  Created by Noah Carpenter
    //  🐱 Follow me on YouTube! 🎥
    //  https://www.youtube.com/@NoahDoesCoding97
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Fun Fact: Cats have five toes on their front paws, but only four on their back paws! 🐾
    //  Dream Big, Code Bigger
    

import Foundation
import FirebaseFirestore
import Combine

class ChatViewModel: ObservableObject {
    
    @Published var messages: [Message] = []
    
    private let db = Firestore.firestore()
    private var listener: ListenerRegistration?
    
    func startListening() {
        if listener != nil { return }
        
        listener = db.collection("messages")
            .order(by: "timestamp")
            .addSnapshotListener { snapshot, _ in
            
                guard let documents = snapshot?.documents else { return }
                
                let newMessages: [Message] = documents.map { doc in
                    let data = doc.data()
                    
                    return Message(
                        id: doc.documentID,
                        text: data["text"] as? String ?? "",
                        senderID: data["senderID"] as? String ?? "",
                        timestamp: (data["timestamp"] as? Timestamp)?.dateValue() ?? Date()
                    )
                }
                
                DispatchQueue.main.async {
                    self.messages = newMessages
                }
            }
    }
    
    func sendMessage(text: String, senderID: String){
        db.collection("messages").addDocument(data: [
            "text": text,
            "senderID": senderID,
            "timestamp": Timestamp()
        ])
    }
    
    
}
