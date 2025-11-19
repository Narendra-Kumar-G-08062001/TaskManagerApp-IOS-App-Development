//
//  TaskManagerAppApp.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//

import SwiftUI

@main
struct TaskManagerAppApp: App {
    // Create one shared AuthViewModel for the whole app
    @StateObject private var authVM = AuthViewModel()
    @StateObject private var tasksVM = TasksViewModel()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(authVM)
                .environmentObject(tasksVM)
        }
    }
}
