//
//  CategoryDeleteAlertSheet.swift
//  3amBrainstorm
//
//  Created by Thomas Trompeter on 11/9/26.
//

import SwiftData
import SwiftUI

struct DeleteCategoryAlertSheet: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var showDeleteAlert = false
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Category Delete Alert Sheet")
            }
            .padding()
            .presentationBackground(Color.backgroundbs)
            .font(.headline)
            .foregroundStyle(.textbs)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(role: .cancel) {
                        dismiss()
                    }
                }
            }
            .alert("Delete Category?", isPresented: $showDeleteAlert) {
                Button("Delete This Category", role: .destructive) {
                    //modelContext.delete(brainstorm)
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("This will permanently delete this Category. It cannot be undone.")
            }
        }
    }
}

#Preview {
    DeleteCategoryAlertSheet()
}
