import Foundation
import SwiftData

@Model
final class UserProgress {
    var totalAnswered: Int
    var totalCorrect: Int
    var currentStreak: Int
    var longestStreak: Int
    var lastStudyDate: Date?
    var totalStudyMinutes: Double
    var domainStats: [String: DomainStat]
    var missedQuestionIds: [UUID]
    var masteredQuestionIds: [UUID]
    
    init() {
        self.totalAnswered = 0
        self.totalCorrect = 0
        self.currentStreak = 0
        self.longestStreak = 0
        self.lastStudyDate = nil
        self.totalStudyMinutes = 0
        self.domainStats = [:]
        self.missedQuestionIds = []
        self.masteredQuestionIds = []
        
        for domain in ContentDomain.allCases {
            domainStats[domain.rawValue] = DomainStat(domain: domain)
        }
    }
    
    var overallAccuracy: Double {
        guard totalAnswered > 0 else { return 0 }
        return Double(totalCorrect) / Double(totalAnswered)
    }
    
    var readinessScore: Int {
        var score = 0.0
        var totalWeight = 0.0
        
        for domain in ContentDomain.allCases {
            let key = domain.rawValue
            guard let stat = domainStats[key], stat.answered >= 5 else { continue }
            let accuracy = Double(stat.correct) / Double(stat.answered)
            score += accuracy * domain.weight
            totalWeight += domain.weight
        }
        
        if totalWeight == 0 { return 0 }
        let base = (score / totalWeight) * 100
        
        let volumeBoost = min(Double(totalAnswered) / 200.0, 0.15) * 100
        let streakBoost = min(Double(currentStreak) / 14.0, 0.10) * 100
        
        return min(Int(base + volumeBoost + streakBoost), 99)
    }
}

struct DomainStat: Codable, Hashable {
    var domain: ContentDomain
    var answered: Int
    var correct: Int
    var totalTime: TimeInterval
    
    init(domain: ContentDomain) {
        self.domain = domain
        self.answered = 0
        self.correct = 0
        self.totalTime = 0
    }
    
    var accuracy: Double {
        guard answered > 0 else { return 0 }
        return Double(correct) / Double(answered)
    }
}

@Model
final class StudySession {
    var id: UUID
    var startedAt: Date
    var endedAt: Date?
    var questionsAnswered: Int
    var correctCount: Int
    var domain: String?
    var mode: String
    
    init(mode: String = "quick", domain: String? = nil) {
        self.id = UUID()
        self.startedAt = Date()
        self.endedAt = nil
        self.questionsAnswered = 0
        self.correctCount = 0
        self.domain = domain
        self.mode = mode
    }
}
