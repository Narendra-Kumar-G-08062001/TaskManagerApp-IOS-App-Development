//
//  ProfileView.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                RoundedRectangle(cornerRadius: 16)
                    .fill(.ultraThinMaterial)
                    .frame(width: 120, height: 120)
                    .overlay(Text(initials()).font(.largeTitle).bold())

                if let user = authVM.currentUser {
                    Text(user.email).font(.title3)
                }

                Button(role: .destructive) {
                    authVM.signOut()
                } label: {
                    Text("Sign out")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(.systemRed))
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                Spacer()
            }
            .padding()
            .navigationTitle("Profile")
        }
    }

    private func initials() -> String {
        guard let email = authVM.currentUser?.email else { return "U" }
        return String(email.prefix(1)).uppercased()
    }
}
