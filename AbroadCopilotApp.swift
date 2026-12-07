// AbroadCopil/Users/tharun0235/Downloads/AbroadCopilot/AbroadCopilot/App/AbroadCopilotApp.swiftotApp.swift
// Entry point for AbroadCopilot – Study Abroad Copilot

import SwiftUI
import SwiftData

@main
struct AbroadCopilotApp: App {

    // MARK: - Dependencies
    @State private var container = DependencyContainer.shared

    // MARK: - SwiftData model container
    private let modelContainer: ModelContainer = {
        let schema = Schema([
            StudentProfile.self,
            University.self,
            Scholarship.self,
            Document.self,
            VisaStep.self,
            LoanStep.self,
        ])
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        do {
            return try ModelContainer(for: schema, configurations: [config])
        } catch {
            fatalError("Failed to create SwiftData ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(container)
        }
        .modelContainer(modelContainer)
    }
}
