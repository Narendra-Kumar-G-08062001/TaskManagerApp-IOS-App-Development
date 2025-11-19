//
//  TasksViewModel.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//

import Foundation

@MainActor
final class TasksViewModel: ObservableObject {
    @Published var tasks: [Task] = []
    @Published var selectionMode: Bool = false           // whether user is selecting multiple tasks
    @Published var selectedIDs: Set<String> = []         // selected task ids

    // sort order state
    enum SortOption {
        case pinnedFirst
        case dateDesc
        case dateAsc
        case titleAsc
        case titleDesc
    }
    @Published var sortOption: SortOption = .pinnedFirst

    init() {
        load()
    }

    // MARK: - CRUD
    func add(_ task: Task) {
        tasks.insert(task, at: 0)
        applySort() // keep pinned behavior
        save()
    }

    func update(_ task: Task) {
        guard let idx = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[idx] = task
        applySort()
        save()
    }

    func delete(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
        save()
    }

    func delete(ids: [String]) {
        tasks.removeAll { ids.contains($0.id) }
        // ensure selectedIDs cleared of deleted ones
        selectedIDs.subtract(ids)
        save()
    }

    func toggleDone(_ task: Task) {
        guard let idx = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[idx].isDone.toggle()
        save()
    }

    // MARK: - Pin / Unpin
    func pin(_ task: Task) {
        guard let idx = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[idx].pinned = true
        applySort()
        save()
    }

    func unpin(_ task: Task) {
        guard let idx = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[idx].pinned = false
        applySort()
        save()
    }

    func togglePin(_ task: Task) {
        guard let idx = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[idx].pinned.toggle()
        applySort()
        save()
    }

    // MARK: - Selection
    func toggleSelection(_ task: Task) {
        if selectedIDs.contains(task.id) {
            selectedIDs.remove(task.id)
        } else {
            selectedIDs.insert(task.id)
        }
    }

    func clearSelection() {
        selectedIDs.removeAll()
        selectionMode = false
    }

    func selectAll() {
        selectedIDs = Set(tasks.map { $0.id })
    }

    // Bulk delete convenience
    func deleteSelected() {
        let ids = Array(selectedIDs)
        delete(ids: ids)
        clearSelection()
    }

    // MARK: - Sorting
    func setSortOption(_ option: SortOption) {
        sortOption = option
        applySort()
        save()
    }

    func applySort() {
        // stable sort: pinned tasks first (preserve relative order if multiple pinned)
        switch sortOption {
        case .pinnedFirst:
            tasks.sort { lhs, rhs in
                if lhs.pinned != rhs.pinned { return lhs.pinned && !rhs.pinned }
                // then by createdAt desc
                return lhs.createdAt > rhs.createdAt
            }
        case .dateDesc:
            tasks.sort { lhs, rhs in
                let ld = lhs.dueDate ?? Date.distantFuture
                let rd = rhs.dueDate ?? Date.distantFuture
                if lhs.pinned != rhs.pinned { return lhs.pinned && !rhs.pinned }
                return ld > rd
            }
        case .dateAsc:
            tasks.sort { lhs, rhs in
                let ld = lhs.dueDate ?? Date.distantFuture
                let rd = rhs.dueDate ?? Date.distantFuture
                if lhs.pinned != rhs.pinned { return lhs.pinned && !rhs.pinned }
                return ld < rd
            }
        case .titleAsc:
            tasks.sort { lhs, rhs in
                if lhs.pinned != rhs.pinned { return lhs.pinned && !rhs.pinned }
                return lhs.title.lowercased() < rhs.title.lowercased()
            }
        case .titleDesc:
            tasks.sort { lhs, rhs in
                if lhs.pinned != rhs.pinned { return lhs.pinned && !rhs.pinned }
                return lhs.title.lowercased() > rhs.title.lowercased()
            }
        }
    }

    // MARK: - Persistence (uses PersistenceService from earlier)
    private func save() {
        PersistenceService.shared.saveTasks(tasks)
    }

    private func load() {
        tasks = PersistenceService.shared.loadTasks()
        applySort()
    }
}
