//
//  User.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//

import Foundation

struct UserModel: Codable {
    var id: String = UUID().uuidString
    var email: String
    // For demo only: DON'T store plaintext password in production.
    var password: String
}
