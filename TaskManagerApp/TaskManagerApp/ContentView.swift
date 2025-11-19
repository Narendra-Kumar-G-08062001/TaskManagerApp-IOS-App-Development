//
//  ContentView.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        // Use this view for quick previews. It won't be the app entry if your App file uses RootView()
        VStack(spacing: 20) {
            MainTabView()
                .frame(height: 400) // preview only

            Divider()

            // updated initializer: supply selectionMode and isSelected
            TaskRowView(
                task: Task(title: "Sample task", details: "Details here", isDone: false, dueDate: Date()),
                selectionMode: false,
                isSelected: false
            )
            .padding()
            .background(.regularMaterial)
            .cornerRadius(10)
            .padding()
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(AuthViewModel())
            .environmentObject(TasksViewModel())
    }
}

