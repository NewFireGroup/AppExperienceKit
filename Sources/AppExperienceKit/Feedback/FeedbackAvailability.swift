import Foundation

enum FeedbackSettingsAvailability {
    static func showsSettingsContent(decision _: ReleaseControlDecision) -> Bool {
        true
    }

    static func showsAIAssistSettings(decision: ReleaseControlDecision) -> Bool {
        FeedbackAIAssistSettings.showsSettingsToggle(decision: decision)
    }
}

enum FeedbackFormAvailability {
    static func canSubmit(
        isWorking: Bool,
        decision _: ReleaseControlDecision,
        title: String,
        summary: String
    ) -> Bool {
        !isWorking &&
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !summary.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
