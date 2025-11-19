//
//  TasksView.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//





//
//import SwiftUI
//
//struct TasksView: View {
//    @EnvironmentObject var tasksVM: TasksViewModel
//    @State private var showAddTask = false
//    @State private var editTask: Task?
//
//    var body: some View {
//        NavigationStack {
//            List {
//                ForEach(tasksVM.tasks) { task in
//                    HStack {
//                        Button {
//                            tasksVM.toggleDone(task)
//                        } label: {
//                            Image(systemName: task.isDone ? "checkmark.circle.fill" : "circle")
//                                .font(.title2)
//                        }
//                        .buttonStyle(.plain)
//
//                        VStack(alignment: .leading) {
//                            Text(task.title)
//                                .font(.headline)
//                                .strikethrough(task.isDone, color: .gray)
//                            if let d = task.dueDate {
//                                Text(d, style: .date).font(.caption)
//                            }
//                        }
//
//                        Spacer()
//
//                        Button {
//                            editTask = task
//                            showAddTask = true
//                        } label: {
//                            Image(systemName: "ellipsis.circle")
//                        }
//                        .buttonStyle(.plain)
//                    }
//                    .padding(.vertical, 6)
//                }
//                .onDelete(perform: tasksVM.delete)
//            }
//            .listStyle(.insetGrouped)
//            .navigationTitle("Tasks")
//            .toolbar {
//                ToolbarItem(placement: .navigationBarTrailing) {
//                    Button(action: { showAddTask = true }) {
//                        Image(systemName: "plus")
//                    }
//                }
//            }
//            .sheet(isPresented: $showAddTask) {
//                AddTaskView(existingTask: $editTask) { newTask in
//                    if let existing = editTask {
//                        // update
//                        tasksVM.update(newTask)
//                    } else {
//                        tasksVM.add(newTask)
//                    }
//                    editTask = nil
//                    showAddTask = false
//                }
//                .presentationDetents([.medium, .large])
//            }
//        }
//    }
//}

import SwiftUI

struct TasksView: View {
    @EnvironmentObject var tasksVM: TasksViewModel

    @State private var showAddTask = false
    @State private var editTask: Task? = nil

    // long-press / delete helpers
    @State private var taskToDelete: Task?
    @State private var showingDeleteAlert = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Header with title and top three-dots menu
                HStack {
                    Text("Tasks")
                        .font(.largeTitle).bold()

                    Spacer()

                    Menu {
                        // Selection toggle
                        Button(tasksVM.selectionMode ? "Exit selection" : "Select tasks") {
                            tasksVM.selectionMode.toggle()
                            if !tasksVM.selectionMode {
                                tasksVM.clearSelection()
                            }
                        }

                        // Sort submenu
                        Menu("Sort tasks") {
                            Button("Pinned first") { tasksVM.setSortOption(.pinnedFirst) }
                            Button("Due date ↑") { tasksVM.setSortOption(.dateAsc) }
                            Button("Due date ↓") { tasksVM.setSortOption(.dateDesc) }
                            Button("Title A → Z") { tasksVM.setSortOption(.titleAsc) }
                            Button("Title Z → A") { tasksVM.setSortOption(.titleDesc) }
                        }

                        Button("Select all") {
                            tasksVM.selectionMode = true
                            tasksVM.selectAll()
                        }

                        Button("Clear selection") {
                            tasksVM.clearSelection()
                        }

                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .font(.title2)
                    }
                    .padding(.leading, 6)
                }
                .padding(.horizontal)
                .padding(.top)

                Divider()

                // Content area
                if tasksVM.tasks.isEmpty {
                    Spacer()
                    VStack(spacing: 12) {
                        Text("No tasks yet")
                            .font(.title3).bold()
                        Text("Tap + to add your first task.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 8) {
                            ForEach(tasksVM.tasks) { task in
                                HStack(spacing: 12) {
                                    // LEFT area: selection checkbox OR completion toggle (only one visible)
                                    if tasksVM.selectionMode {
                                        // selection checkbox
                                        Button {
                                            tasksVM.toggleSelection(task)
                                        } label: {
                                            Image(systemName: tasksVM.selectedIDs.contains(task.id) ? "checkmark.circle.fill" : "circle")
                                                .font(.title2)
                                                .foregroundColor(tasksVM.selectedIDs.contains(task.id) ? .accentColor : .secondary)
                                        }
                                        .buttonStyle(.plain)
                                        .padding(.leading, 8)
                                    } else {
                                        // completion toggle (only shown when NOT in selection mode)
                                        Button {
                                            withAnimation(.spring()) {
                                                tasksVM.toggleDone(task)
                                            }
                                        } label: {
                                            Image(systemName: task.isDone ? "checkmark.circle.fill" : "circle")
                                                .font(.title2)
                                                .foregroundColor(task.isDone ? .accentColor : .secondary)
                                        }
                                        .buttonStyle(.plain)
                                        .padding(.leading, 8)
                                    }

                                    // The content view (no extra circle inside)
                                    TaskRowView(task: task,
                                                selectionMode: tasksVM.selectionMode,
                                                isSelected: tasksVM.selectedIDs.contains(task.id))
                                        .onTapGesture {
                                            if tasksVM.selectionMode {
                                                tasksVM.toggleSelection(task)
                                            } else {
                                                // Tap to edit when not in selection mode
                                                editTask = task
                                                showAddTask = true
                                            }
                                        }
                                        .contextMenu {
                                            Button {
                                                editTask = task
                                                showAddTask = true
                                            } label: {
                                                Label("Rename", systemImage: "pencil")
                                            }

                                            Button {
                                                if task.pinned {
                                                    tasksVM.unpin(task)
                                                } else {
                                                    tasksVM.pin(task)
                                                }
                                            } label: {
                                                Label(task.pinned ? "Unpin" : "Pin to top", systemImage: task.pinned ? "pin.slash" : "pin")
                                            }

                                            Button(role: .destructive) {
                                                taskToDelete = task
                                                showingDeleteAlert = true
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }

                                    Spacer()
                                    // No extra icons on the right — keep layout clean
                                }
                                .background(RoundedRectangle(cornerRadius: 12)
                                    .fill(Color(.secondarySystemBackground)))
                                .padding(.horizontal)
                                .padding(.vertical, 4)
                            }
                        }
                        .padding(.vertical, 8)
                    }
                }

                // bottom selection action bar
                if tasksVM.selectionMode && !tasksVM.selectedIDs.isEmpty {
                    HStack {
                        Text("\(tasksVM.selectedIDs.count) selected")
                            .padding(.leading)
                        Spacer()
                        Button(role: .destructive) {
                            tasksVM.deleteSelected()
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                        .padding(.trailing)
                    }
                    .frame(height: 56)
                    .background(.regularMaterial)
                    .transition(.move(edge: .bottom))
                }
            } // VStack
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAddTask = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddTask) {
                AddTaskView(existingTask: $editTask) { newTask in
                    if let _ = editTask {
                        tasksVM.update(newTask)
                    } else {
                        tasksVM.add(newTask)
                    }
                    editTask = nil
                    showAddTask = false
                }
            }
            .alert("Delete task?", isPresented: $showingDeleteAlert) {
                Button("Delete", role: .destructive) {
                    if let t = taskToDelete, let idx = tasksVM.tasks.firstIndex(where: { $0.id == t.id }) {
                        tasksVM.delete(at: IndexSet(integer: idx))
                    }
                    taskToDelete = nil
                }
                Button("Cancel", role: .cancel) {
                    taskToDelete = nil
                }
            } message: {
                if let t = taskToDelete {
                    Text("Are you sure you want to delete \"\(t.title)\"?")
                } else {
                    Text("Are you sure you want to delete the selected task?")
                }
            }
        } // NavigationStack
    }
}
