//
//  TaskRowView.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//

import SwiftUI

struct TaskRowView: View {
    let task: Task
    let selectionMode: Bool
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 12) {
            // In selectionMode the parent shows a selection indicator; this view stays content-only.
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 8) {
                    Text(task.title)
                        .font(.body)
                        .lineLimit(2)
                        .foregroundColor(task.isDone ? Color.primary.opacity(0.6) : Color.primary)

                    if task.pinned {
                        Image(systemName: "pin.fill")
                            .foregroundColor(.yellow)
                            .accessibilityLabel("Pinned")
                    }
                }

                if let d = task.dueDate {
                    Text(d, style: .date)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }

            Spacer()
            // NO completion icon here anymore — parent will handle it so there are not two circles.
        }
        .padding(.vertical, 10)
        .contentShape(Rectangle())
    }
}
