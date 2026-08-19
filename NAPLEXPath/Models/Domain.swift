import Foundation

enum ContentDomain: String, CaseIterable, Codable, Identifiable {
    case foundational = "Foundational Knowledge"
    case medicationUse = "Medication Use Process"
    case personCentered = "Person-Centered Care"
    case professional = "Professional Practice"
    case management = "Pharmacy Management"
    
    var id: String { rawValue }
    
    var weight: Double {
        switch self {
        case .foundational: return 0.25
        case .medicationUse: return 0.25
        case .personCentered: return 0.40
        case .professional: return 0.05
        case .management: return 0.05
        }
    }
    
    var shortName: String {
        switch self {
        case .foundational: return "Foundational"
        case .medicationUse: return "Med Use"
        case .personCentered: return "Patient Care"
        case .professional: return "Professional"
        case .management: return "Management"
        }
    }
    
    var icon: String {
        switch self {
        case .foundational: return "book.closed.fill"
        case .medicationUse: return "pills.fill"
        case .personCentered: return "person.2.fill"
        case .professional: return "briefcase.fill"
        case .management: return "chart.bar.fill"
        }
    }
    
    var colorName: String {
        switch self {
        case .foundational: return "DomainBlue"
        case .medicationUse: return "DomainTeal"
        case .personCentered: return "DomainIndigo"
        case .professional: return "DomainOrange"
        case .management: return "DomainPurple"
        }
    }
}
