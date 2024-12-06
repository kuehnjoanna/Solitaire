//
//  NotificationViewModel.swift
//  BraidSolitaire
//
//  Created by Joanna Kühn on 04.12.24.
//

import Foundation
import UserNotifications
enum NotifcationError: Error {
    case permissionDenied
}
class NotificationViewModel: ObservableObject {
  //  @Published var authorized: Bool = false
    @Published var dailyReminder = false {
        willSet {
            if newValue != dailyReminder {
                if newValue {
                    activateDailyReminder()
                } else {
                    deactivateDailyReminder()
                }
            }
        }
//        didSet {
//            if oldValue != dailyReminder {
//                if dailyReminder {
//                    activateDailyReminder()
//                } else {
//                    deactivateDailyReminder()
//                }
//            }
//        }
    }
    private let testNotificationIdentifier = "test_notification"
    private let dailyReminderIdentifier = "daily_reminder"
    private let center = UNUserNotificationCenter.current()
    init() {
        listScheduledNotifications()
    }
    func activateDailyReminder() {
        let content = UNMutableNotificationContent()
        content.title = "Daily Reminder"
        content.body = "Vergiss nicht die App zu benutzen."
        content.sound = UNNotificationSound.default
        var date = DateComponents()
        date.hour = 10
        date.minute = 30
        let trigger = UNCalendarNotificationTrigger(dateMatching: date, repeats: false)
        let request = UNNotificationRequest(identifier: dailyReminderIdentifier, content: content, trigger: trigger)
        Task {
            do {
                try await scheduleNotification(request: request)
                print("daily reminder wurde gestartet")
            } catch NotifcationError.permissionDenied {
                print("Permission fehlt. Ändere dies in den Einstellungen wenn du Notifications bekommen möchtest.")
                self.dailyReminder = false
            } catch {
                print("Ein Fehler ist aufgetreten. Der daily reminder konnte nicht gestartet werden.")
                self.dailyReminder = false
            }
        }
    }
    func deactivateDailyReminder() {
        center.removePendingNotificationRequests(withIdentifiers: [dailyReminderIdentifier])
        print("der daily reminder wurde deaktiviert")
    }
    func startTestNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Test Notification"
        content.body = "Dies ist eine lokale Benachrichtigung!"
        content.sound = UNNotificationSound.default
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5, repeats: false)
        let request = UNNotificationRequest(identifier: testNotificationIdentifier, content: content, trigger: trigger)
        Task {
            do {
                try await scheduleNotification(request: request)
            } catch NotifcationError.permissionDenied {
                print("Permission fehlt. Ändere dies in den Einstellungen wenn du Notifications bekommen möchtest.")
            } catch {
                print("Ein Fehler ist aufgetreten.")
            }
        }
    }
    private func scheduleNotification(request: UNNotificationRequest) async throws {
        let settings = await center.notificationSettings()
        guard settings.authorizationStatus != .denied else {
            throw NotifcationError.permissionDenied
        }
        if settings.authorizationStatus == .notDetermined {
            let granted = try await center.requestAuthorization(options: [.alert, .sound, .badge])
            guard granted else {
                throw NotifcationError.permissionDenied
            }
        }
        // we have permission
        try await center.add(request)
    }
    private func listScheduledNotifications() {
        center.getPendingNotificationRequests { [weak self] notifications in
            print("Pending notifications: \(notifications.count)")
            for notification in notifications {
                print("Notification \(notification.identifier)")
                if notification.identifier == self?.dailyReminderIdentifier {
                    DispatchQueue.main.async {
                        self?.dailyReminder = true
                    }
                }
            }
        }
    }
    
    func scheduleNotifications() {
        let content = UNMutableNotificationContent()
        content.title = "Do you have a break? ☕️ "
        content.body = "Train your brain and relax in one with Braid♠️♥️♣️♦️"
        content.sound = .default
        
        let identifier = UUID().uuidString
        //notification will be send after 5 seconds, once
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5, repeats: false)
        
        let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request)
        
    }
    //request notifications - go in ui
//    func requestNotificationsAuthorisation() {
//        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]){ success, _ in
//            if success {
//                self.authorized = true
//            } else {
//                self.authorized = false
//            }
//        }
//    }
}
