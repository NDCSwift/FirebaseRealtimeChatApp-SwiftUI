//
    // Project: RealtimeChatApp
    //  File: AuthViewModel.swift
    //  Created by Noah Carpenter
    //  🐱 Follow me on YouTube! 🎥
    //  https://www.youtube.com/@NoahDoesCoding97
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Fun Fact: Cats have five toes on their front paws, but only four on their back paws! 🐾
    //  Dream Big, Code Bigger
    

import Foundation
import FirebaseAuth
import Combine

class AuthViewModel: ObservableObject {
    
    @Published var userID: String?
    
    init() {
        if let user = Auth.auth().currentUser {
            self.userID = user.uid
        } else {
            signInAnonymously()
        }
    }
    func signInAnonymously() {
        Auth.auth().signInAnonymously { result, error in
            if let user = result?.user {
                DispatchQueue.main.async {
                    self.userID = user.uid
                    
                }
            }
            else if let error = error {
                print("Auth Failed \(error.localizedDescription)")
            }
        }
    }
    
}
