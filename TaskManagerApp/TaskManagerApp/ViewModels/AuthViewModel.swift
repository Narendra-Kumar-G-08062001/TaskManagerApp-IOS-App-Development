//
//  AuthViewModel.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//

import Foundation
import Combine

@MainActor
final class AuthViewModel: ObservableObject {
    @Published private(set) var currentUser: UserModel?
    @Published var isLoggedIn: Bool = false
    @Published var errorMessage: String?

    init() {
        self.currentUser = PersistenceService.shared.loadCurrentUser()
        self.isLoggedIn = currentUser != nil
    }

    func signIn(email: String, password: String) {
        // reset
        errorMessage = nil
        do {
            let user = try AuthService.shared.signIn(email: email, password: password)
            currentUser = user
            PersistenceService.shared.saveCurrentUser(user)
            isLoggedIn = true
        } catch {
            errorMessage = error.localizedDescription
            isLoggedIn = false
        }
    }

    func signUp(email: String, password: String) {
        errorMessage = nil
        // basic checks
        guard email.contains("@"), email.contains(".") else {
            errorMessage = AuthService.AuthError.invalidEmail.localizedDescription
            return
        }
        guard password.count >= 6 else {
            errorMessage = AuthService.AuthError.weakPassword.localizedDescription
            return
        }

        do {
            let user = try AuthService.shared.register(email: email, password: password)
            currentUser = user
            PersistenceService.shared.saveCurrentUser(user)
            isLoggedIn = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func signOut() {
        currentUser = nil
        PersistenceService.shared.saveCurrentUser(nil)
        isLoggedIn = false
    }
}
