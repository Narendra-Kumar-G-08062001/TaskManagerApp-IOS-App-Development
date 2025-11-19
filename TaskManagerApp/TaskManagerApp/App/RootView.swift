//
//  Root.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//


import SwiftUI

struct RootView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        Group {
            if authVM.isLoggedIn {
                MainTabView()
            } else {
                LoginView()
            }
        }
        .animation(.easeInOut, value: authVM.isLoggedIn)
    }
}
