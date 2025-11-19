//
//  MainTabView.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            TasksView()
                .tabItem {
                    Label("Tasks", systemImage: "checkmark.square.fill")
                }

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle")
                }
        }
    }
}
