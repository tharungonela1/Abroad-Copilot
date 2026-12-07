// ContentView.swift
// AbroadCopilot – Root tab bar container

import SwiftUI

struct ContentView: View {

    @Environment(DependencyContainer.self) private var container

    var body: some View {
        @Bindable var router = container.router

        TabView(selection: $router.selectedTab) {

            // Home
            NavigationStack(path: navigationPath(for: .home)) {
                HomeView()
            }
            .tabItem { Label(Tab.home.title, systemImage: Tab.home.icon) }
            .tag(Tab.home)

            // Explore
            NavigationStack(path: navigationPath(for: .explore)) {
                UniversityExplorerView()
            }
            .tabItem { Label(Tab.explore.title, systemImage: Tab.explore.icon) }
            .tag(Tab.explore)

            // Documents
            NavigationStack(path: navigationPath(for: .documents)) {
                DocumentVaultView()
            }
            .tabItem { Label(Tab.documents.title, systemImage: Tab.documents.icon) }
            .tag(Tab.documents)

            // AI Copilot
            NavigationStack(path: navigationPath(for: .aiCopilot)) {
                AICopilotView()
            }
            .tabItem { Label(Tab.aiCopilot.title, systemImage: Tab.aiCopilot.icon) }
            .tag(Tab.aiCopilot)

            // Profile
            NavigationStack(path: navigationPath(for: .profile)) {
                ProfileView()
            }
            .tabItem { Label(Tab.profile.title, systemImage: Tab.profile.icon) }
            .tag(Tab.profile)
        }
        .tint(Color.acPrimary)
        .sheet(item: $router.sheet) { destination in
            sheetView(for: destination)
        }
    }

    private func navigationPath(for tab: Tab) -> Binding<NavigationPath> {
        Binding(
            get: {
                container.router.navigationPaths[tab] ?? NavigationPath()
            },
            set: { newPath in
                container.router.navigationPaths[tab] = newPath
            }
        )
    }

    @ViewBuilder
    private func sheetView(for destination: SheetDestination) -> some View {
        switch destination {
        case .universityDetail(let university):
            UniversityDetailView(university: university)
        case .scholarshipDetail:
            Text("Scholarship Detail – coming soon")
        case .documentUpload:
            Text("Document Upload – coming soon")
        case .visaChecklist:
            VisaChecklistView()
        case .loanTracker:
            LoanTrackerView()
        }
    }
}

#Preview {
    ContentView()
        .environment(DependencyContainer.shared)
}
