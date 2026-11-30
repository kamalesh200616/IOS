import Foundation
import UserNotifications

final class NotificationService {

    static let shared = NotificationService()

    private let notificationCenter =
        UNUserNotificationCenter.current()

    private init() {}

    // Request Notification Permission
    func requestPermission(
        completion: @escaping (Bool) -> Void
    ) {
        notificationCenter.requestAuthorization(
            options: [.alert, .sound, .badge]
        ) { granted, error in

            if let error = error {
                print("Permission Error: \(error)")
            }

            DispatchQueue.main.async {
                completion(granted)
            }
        }
    }

    // Schedule Daily Reminder
    func scheduleDailyReminder(
        hour: Int = 19,
        minute: Int = 0
    ) {
        let content = UNMutableNotificationContent()

        content.title = "Vocabulary Trainer"
        content.body = "Time to learn new vocabulary! Practice today."
        content.sound = .default

        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute

        let trigger = UNCalendarNotificationTrigger(
            dateMatching: dateComponents,
            repeats: true
        )

        let request = UNNotificationRequest(
            identifier: "dailyVocabularyReminder",
            content: content,
            trigger: trigger
        )

        notificationCenter.add(request) { error in
            if let error = error {
                print("Notification Error: \(error)")
            } else {
                print("Daily reminder scheduled successfully")
            }
        }
    }

    // Cancel Daily Reminder
    func cancelDailyReminder() {
        notificationCenter.removePendingNotificationRequests(
            withIdentifiers: ["dailyVocabularyReminder"]
        )
    }
}

