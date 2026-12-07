// AppRouter.swift
// Centralised navigation state for AbroadCopilot

import SwiftUI

// MARK: - Tab Destinations
enum Tab: Hashable, CaseIterable {
    case home
    case explore
    case documents
    case aiCopilot
    case profile

    var title: String {
        switch self {
        case .home:       return "Home"
        case .explore:    return "Explore"
        case .documents:  return "Docs"
        case .aiCopilot:  return "AI"
        case .profile:    return "Profile"
        }
    }

    var icon: String {
        switch self {
        case .home:       return "house.fill"
        case .explore:    return "magnifyingglass"
        case .documents:  return "folder.fill"
        case .aiCopilot:  return "sparkles"
        case .profile:    return "person.fill"
        }
    }
}

// MARK: - Sheet / Full-screen destinations
enum SheetDestination: Identifiable {
    case universityDetail(University)
    case scholarshipDetail(Scholarship)
    case documentUpload
    case visaChecklist
    case loanTracker

    var id: String {
        switch self {
        case .universityDetail(let u):  return "university-\(u.id)"
        case .scholarshipDetail(let s): return "scholarship-\(s.id)"
        case .documentUpload:           return "document-upload"
        case .visaChecklist:            return "visa-checklist"
        case .loanTracker:              return "loan-tracker"
        }
    }
}

// MARK: - Router
@MainActor
@Observable
final class AppRouter {

    // MARK: State
    var selectedTab: Tab = .home
    var sheet: SheetDestination?
    var navigationPaths: [Tab: NavigationPath] = Dictionary(
        uniqueKeysWithValues: Tab.allCases.map { ($0, NavigationPath()) }
    )

    // MARK: Navigation helpers
    func push<V: Hashable>(_ value: V, in tab: Tab? = nil) {
        let target = tab ?? selectedTab
        navigationPaths[target]?.append(value)
    }

    func pop(in tab: Tab? = nil) {
        let target = tab ?? selectedTab
        if !(navigationPaths[target]?.isEmpty ?? true) {
            navigationPaths[target]?.removeLast()
        }
    }

    func popToRoot(in tab: Tab? = nil) {
        let target = tab ?? selectedTab
        navigationPaths[target] = NavigationPath()
    }

    func present(_ destination: SheetDestination) {
        sheet = destination
    }

    func dismissSheet() {
        sheet = nil
    }

    func switchTab(to tab: Tab) {
        if selectedTab == tab {
            popToRoot(in: tab)
        } else {
            selectedTab = tab
        }
    }
}
