//
//  AddTaskView.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//

//import SwiftUI
//
//struct AddTaskView: View {
//    @Binding var existingTask: Task?
//    @State private var title: String = ""
//    @State private var details: String = ""
//    @State private var dueDate: Date? = nil
//    @Environment(\.dismiss) var dismiss
//
//    // completion returns Task to caller
//    var onSave: (Task) -> Void
//
//    init(existingTask: Binding<Task?> = .constant(nil), onSave: @escaping (Task) -> Void) {
//        self._existingTask = existingTask
//        self.onSave = onSave
//    }
//
//    var body: some View {
//        NavigationStack {
//            Form {
//                Section("Title") {
//                    TextField("Task title", text: $title)
//                }
//                Section("Details") {
//                    TextEditor(text: $details)
//                        .frame(minHeight: 80)
//                }
//                Section("Due date (optional)") {
//                    DatePicker("Select date", selection: Binding(get: {
//                        dueDate ?? Date()
//                    }, set: { new in
//                        dueDate = new
//                    }), displayedComponents: [.date])
//                }
//            }
//            .onAppear {
//                if let t = existingTask {
//                    title = t.title
//                    details = t.details ?? ""
//                    dueDate = t.dueDate
//                }
//            }
//            .navigationTitle(existingTask == nil ? "Add Task" : "Edit Task")
//            .toolbar {
//                ToolbarItem(placement: .navigationBarLeading) {
//                    Button("Cancel") { dismiss() }
//                }
//                ToolbarItem(placement: .navigationBarTrailing) {
//                    Button("Save") {
//                        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else { return }
//                        let task = Task(id: existingTask?.id ?? UUID().uuidString,
//                                        title: title,
//                                        details: details.isEmpty ? nil : details,
//                                        isDone: existingTask?.isDone ?? false,
//                                        dueDate: dueDate,
//                                        createdAt: existingTask?.createdAt ?? Date())
//                        onSave(task)
//                        dismiss()
//                    }
//                }
//            }
//        }
//    }
//}


import SwiftUI

struct AddTaskView: View {
    @Binding var existingTask: Task?    // if non-nil, we're editing
    @State private var title: String = ""
    @State private var details: String = ""
    @State private var dueDate: Date = Date()
    @State private var hasDueDate: Bool = false
    @Environment(\.dismiss) var dismiss

    // completion returns the created/updated Task
    var onSave: (Task) -> Void

    init(existingTask: Binding<Task?> = .constant(nil), onSave: @escaping (Task) -> Void) {
        self._existingTask = existingTask
        self.onSave = onSave
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Title") {
                    TextField("Enter task title", text: $title)
                }

                Section("Details (optional)") {
                    TextEditor(text: $details)
                        .frame(minHeight: 80)
                }

                Section {
                    Toggle("Set due date", isOn: $hasDueDate.animation())
                    if hasDueDate {
                        DatePicker("Due date", selection: $dueDate, displayedComponents: [.date])
                    }
                }
            }
            .onAppear {
                if let t = existingTask {
                    title = t.title
                    details = t.details ?? ""
                    if let due = t.dueDate {
                        dueDate = due
                        hasDueDate = true
                    } else {
                        hasDueDate = false
                    }
                }
            }
            .navigationTitle(existingTask == nil ? "Add Task" : "Edit Task")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let task = Task(
                            id: existingTask?.id ?? UUID().uuidString,
                            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
                            details: details.isEmpty ? nil : details,
                            isDone: existingTask?.isDone ?? false,
                            dueDate: hasDueDate ? dueDate : nil,
                            createdAt: existingTask?.createdAt ?? Date()
                        )
                        onSave(task)
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }

                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
