import Foundation

struct Question: Identifiable, Codable, Hashable {
    let id: UUID
    let domain: ContentDomain
    let topic: String
    let stem: String
    let options: [String]
    let correctAnswers: [Int]
    let explanation: String
    let difficulty: Difficulty
    let isCalculation: Bool
    let tags: [String]
    
    enum Difficulty: String, Codable, CaseIterable {
        case easy, medium, hard
    }
    
    var isMultiSelect: Bool {
        correctAnswers.count > 1
    }
    
    init(
        id: UUID = UUID(),
        domain: ContentDomain,
        topic: String,
        stem: String,
        options: [String],
        correctAnswers: [Int],
        explanation: String,
        difficulty: Difficulty = .medium,
        isCalculation: Bool = false,
        tags: [String] = []
    ) {
        self.id = id
        self.domain = domain
        self.topic = topic
        self.stem = stem
        self.options = options
        self.correctAnswers = correctAnswers
        self.explanation = explanation
        self.difficulty = difficulty
        self.isCalculation = isCalculation
        self.tags = tags
    }
}

struct AnsweredQuestion: Identifiable, Codable {
    let id: UUID
    let questionId: UUID
    let selectedAnswers: [Int]
    let isCorrect: Bool
    let timeSpent: TimeInterval
    let answeredAt: Date
    let domain: ContentDomain
}
