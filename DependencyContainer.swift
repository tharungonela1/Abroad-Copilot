// DependencyContainer.swift
// Composition root – wires up all dependencies for AbroadCopilot

import Foundation
import SwiftData

@MainActor
@Observable
final class DependencyContainer {

    // MARK: - Singleton
    static let shared = DependencyContainer()

    // MARK: - Core Services
    let apiClient: APIClient
    let aiClient: AIClient
    let analyticsService: AnalyticsService

    // MARK: - Repositories
    let universityRepository: any UniversityRepositoryProtocol
    let documentRepository: any DocumentRepositoryProtocol
    let aiRepository: any AIRepositoryProtocol
    let visaRepository: any VisaRepositoryProtocol
    let loanRepository: any LoanRepositoryProtocol

    // MARK: - Use Cases
    let getRecommendedUniversitiesUseCase: GetRecommendedUniversitiesUseCase
    let generateStudyPlanUseCase: GenerateStudyPlanUseCase
    let buildVisaChecklistUseCase: BuildVisaChecklistUseCase

    // MARK: - Router
    let router = AppRouter()

    // MARK: - Init
    private init() {
        // Core
        self.apiClient         = APIClient()
        self.aiClient          = AIClient()
        self.analyticsService  = AnalyticsService()

        // Repositories (Remote implementations wired; swap for local/mock as needed)
        let universityRemote  = UniversityRemoteRepository(apiClient: apiClient)
        let documentRemote    = DocumentRemoteRepository(apiClient: apiClient)
        let aiRemote          = AIRemoteRepository(aiClient: aiClient)
        let visaRemote        = VisaRemoteRepository(apiClient: apiClient)
        let loanRemote        = LoanRemoteRepository(apiClient: apiClient)

        self.universityRepository = universityRemote
        self.documentRepository   = documentRemote
        self.aiRepository         = aiRemote
        self.visaRepository       = visaRemote
        self.loanRepository       = loanRemote

        // Use Cases
        self.getRecommendedUniversitiesUseCase = GetRecommendedUniversitiesUseCase(
            repository: universityRemote
        )
        self.generateStudyPlanUseCase = GenerateStudyPlanUseCase(
            repository: aiRemote
        )
        self.buildVisaChecklistUseCase = BuildVisaChecklistUseCase(
            repository: visaRemote
        )
    }
}
