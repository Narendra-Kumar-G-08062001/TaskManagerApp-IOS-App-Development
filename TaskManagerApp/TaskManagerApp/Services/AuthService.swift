//
//  AuthService.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//


import Foundation

// For demo only: local 'users database' stored in UserDefaults. Not secure.
private let demoUsersKey = "tm_demo_users_v1"

final class AuthService {
    static let shared = AuthService()
    private init() {}

    private func loadAllUsers() -> [UserModel] {
        guard let d = UserDefaults.standard.data(forKey: demoUsersKey),
              let arr = try? JSONDecoder().decode([UserModel].self, from: d) else {
            return []
        }
        return arr
    }

    private func saveAllUsers(_ users: [UserModel]) {
        guard let d = try? JSONEncoder().encode(users) else { return }
        UserDefaults.standard.set(d, forKey: demoUsersKey)
    }

    func register(email: String, password: String) throws -> UserModel {
        var users = loadAllUsers()

        // basic validation
        if users.contains(where: { $0.email.lowercased() == email.lowercased() }) {
            throw AuthError.emailAlreadyRegistered
        }

        let user = UserModel(email: email.lowercased(), password: password)
        users.append(user)
        saveAllUsers(users)
        return user
    }

    func signIn(email: String, password: String) throws -> UserModel {
        let users = loadAllUsers()
        if let u = users.first(where: { $0.email.lowercased() == email.lowercased() && $0.password == password }) {
            return u
        } else {
            throw AuthError.invalidCredentials
        }
    }

    enum AuthError: LocalizedError {
        case invalidCredentials, emailAlreadyRegistered, invalidEmail, weakPassword

        var errorDescription: String? {
            switch self {
            case .invalidCredentials: return "Invalid email or password."
            case .emailAlreadyRegistered: return "This email is already registered."
            case .invalidEmail: return "Please enter a valid email."
            case .weakPassword: return "Password must be at least 6 characters."
            }
        }
    }
}
