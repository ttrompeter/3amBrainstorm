//
//  SettingSplitView.swift
//  3amBrainstorm
//
//  Created by Thomas Trompeter on 11/27/26.
//

import SwiftData
import SwiftUI

struct SettingsSplitView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(AppState.self) var appState
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass
    @Environment(BrainstormsManager.self) private var brainstormsManager
    @Query(sort: \Category.label) private var categories: [Category]
    private var defaultCategories: [Category] {
        categories.filter { $0.label == appState.defaultCategoryLabel }
    }

    var defaultCategory: Category? {
        defaultCategories.first
    }

    @State private var selectedDefaultCategory: Category?
    @State private var selectedArchiveMonths = 3
    @State private var selectedDeletionMonths = 9
    @State private var selectedBrainstormDefaultPriority = BrainstormPriority.medium
    @State private var showDeleteCategoryConfirmation = false
    @State private var showDeletionMonthsErrorAlert = false
    @State private var errorMessage: String?
    @State private var showErrorAlert = false
    @State private var help: HelpType?
    
    var body: some View {
        NavigationSplitView {
            VStack {
                if horizontalSizeClass == .regular && verticalSizeClass == .regular {
                    // Typically an iPad in any orientation, or large window space
                    Text("Settings 3amBrainstorms")
                        .font(.system(size: 26, weight: .bold, design: .rounded))
                        .foregroundStyle(.primarybs)
                }
                VStack(alignment: .leading) {
                    Text("Key settings of the 3amBrainstorm App are shown here. You can change them to fit your needs.")
                        .padding(.bottom, 10)
                }
                .padding(.horizontal)
                .foregroundStyle(.textbs)
                List {
                    HStack {
                        Spacer()
                        Text("Default Priority")
                        Spacer()
                    }
                    .padding(.bottom, 10)
                    Text("Current Default Priority")
                        .font(.headline)
                    Text("- \(String(describing: brainstormsManager.defaultPriority.rawValue)) -")
                        .font(.headline)
                }
            }
        } detail: {
            VStack(alignment: .center) {
                Text("Set Default Priority: ")
                Picker("Brainstorm Priority", selection: $selectedBrainstormDefaultPriority) {
                    ForEach(BrainstormPriority.allCases) { priority in
                        Text(priority.label).tag(priority.label)
                    }
                }
                .pickerStyle(.segmented)
                .font(.title2)
                .onChange(of: selectedBrainstormDefaultPriority) { _, newVal in
                    do {
                        brainstormsManager.defaultPriority = newVal
                        try modelContext.save()
                    } catch {
                        print("Error saving Default Priority: ")
                    }
                }
                .onAppear {
                    UISegmentedControl.appearance().selectedSegmentTintColor = UIColor(Color(.accentbs))
                    UISegmentedControl.appearance().backgroundColor = UIColor(Color(.backgroundbs))
                    UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor(Color(.backgroundbs))], for: .selected)
                    UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor(Color(.accentbs))], for: .normal)
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .foregroundStyle(.textbs)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .foregroundStyle(.surfacebs)
            )
        }
    }
}

//#Preview {
//    SettingSplitView()
//}
