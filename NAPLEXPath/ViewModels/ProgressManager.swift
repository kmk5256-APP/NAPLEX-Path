import Foundation
import SwiftData
import SwiftUI

@Observable
class ProgressManager {
    var progress: UserProgress
    private var modelContext: ModelContext?
    
    init(progress: UserProgress = UserProgress()) {
        self.progress = progress
    }
    
    func configure(with context: ModelContext) {
        self.modelContext = context
        let descriptor = FetchDescriptor<UserProgress>()
        if let existing = try? context.fetch(descriptor).first {
            self.progress = existing
        } else {
            context.insert(progress)
            try? context.save()
        }
    }
    
    func recordAnswer(question: Question, selected: [Int], timeSpent: TimeInterval, isCorrect: Bool) {
        progress.totalAnswered += 1
        if isCorrect {
            progress.totalCorrect += 1
            if !progress.masteredQuestionIds.contains(question.id) {
                progress.masteredQuestionIds.append(question.id)
            }
            progress.missedQuestionIds.removeAll { $0 == question.id }
        } else {
            if !progress.missedQuestionIds.contains(question.id) {
                progress.missedQuestionIds.append(question.id)
            }
        }
        
        progress.totalStudyMinutes += timeSpent / 60.0
        
        let key = question.domain.rawValue
        var stat = progress.domainStats[key] ?? DomainStat(domain: question.domain)
        stat.answered += 1
        if isCorrect { stat.correct += 1 }
        stat.totalTime += timeSpent
        progress.domainStats[key] = stat
        
        updateStreak()
        save()
    }
    
    private func updateStreak() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        
        if let last = progress.lastStudyDate {
            let lastDay = calendar.startOfDay(for: last)
            let diff = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0
            
            if diff == 0 {
                // same day
            } else if diff == 1 {
                progress.currentStreak += 1
            } else {
                progress.currentStreak = 1
            }
        } else {
            progress.currentStreak = 1
        }
        
        progress.longestStreak = max(progress.longestStreak, progress.currentStreak)
        progress.lastStudyDate = Date()
    }
    
    private func save() {
        try? modelContext?.save()
    }
    
    func accuracy(for domain: ContentDomain) -> Double {
        progress.domainStats[domain.rawValue]?.accuracy ?? 0
    }
    
    func answeredCount(for domain: ContentDomain) -> Int {
        progress.domainStats[domain.rawValue]?.answered ?? 0
    }
}
