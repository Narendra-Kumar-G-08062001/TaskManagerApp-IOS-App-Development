//
//  HomeVIew.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var tasksVM: TasksViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("Welcome")
                    .font(.largeTitle).bold()
                    .frame(maxWidth: .infinity, alignment: .leading)

                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Total tasks")
                            .font(.caption)
                        Text("\(tasksVM.tasks.count)")
                            .font(.title2).bold()
                    }
                    .padding()
                    .background(.regularMaterial)
                    .cornerRadius(12)
                    Spacer()
                }

                List {
                    Section(header: Text("Recent")) {
                        ForEach(Array(tasksVM.tasks.prefix(5))) { task in
                            // updated initializer: supply selectionMode and isSelected
                            TaskRowView(task: task, selectionMode: false, isSelected: false)
                                .padding(.vertical, 4)
                        }
                    }
                }
                .listStyle(.insetGrouped)
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}
