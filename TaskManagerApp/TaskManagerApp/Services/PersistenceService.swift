//
//  PersistenceService.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//

import Foundation

enum StorageKeys {
    static let tasks = "tm_tasks_v1"
    static let currentUser = "tm_current_user_v1"
}

final class PersistenceService {
    static let shared = PersistenceService()
    private init() {}

    // Tasks
    func saveTasks(_ tasks: [Task]) {
        guard let data = try? JSONEncoder().encode(tasks) else { return }
        UserDefaults.standard.set(data, forKey: StorageKeys.tasks)
    }

    func loadTasks() -> [Task] {
        guard let data = UserDefaults.standard.data(forKey: StorageKeys.tasks),
              let arr = try? JSONDecoder().decode([Task].self, from: data) else {
            return []
        }
        return arr
    }

    // Current user
    func saveCurrentUser(_ user: UserModel?) {
        if let u = user, let data = try? JSONEncoder().encode(u) {
            UserDefaults.standard.set(data, forKey: StorageKeys.currentUser)
        } else {
            UserDefaults.standard.removeObject(forKey: StorageKeys.currentUser)
        }
    }

    func loadCurrentUser() -> UserModel? {
        guard let data = UserDefaults.standard.data(forKey: StorageKeys.currentUser),
              let u = try? JSONDecoder().decode(UserModel.self, from: data) else {
            return nil
        }
        return u
    }
}
