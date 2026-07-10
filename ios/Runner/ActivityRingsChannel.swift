import Flutter
import HealthKit
import UIKit

/// Reads today's Apple Activity rings — and, crucially, the *goals* the user set
/// for them in Apple Health.
///
/// These three are the only goals HealthKit exposes. There is deliberately no
/// step goal here because Apple does not have one: the Health app never asks for
/// a daily step target, and no `HKQuantityType` carries it. A "10,000 steps"
/// goal only ever lives inside whichever third-party app defined it.
///
/// This never calls `requestAuthorization`. HealthKit *queries* never present UI
/// — only an authorization request does — so an unauthorised read simply returns
/// no summary and the home screen falls back to plain, un-compared facts. That
/// is the whole reason this is safe to call while the user is just looking at
/// their home screen.
enum ActivityRingsChannel {
  static let name = "ai.daisy/activity_rings"

  private static let store = HKHealthStore()

  static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: name,
      binaryMessenger: registrar.messenger()
    )
    channel.setMethodCallHandler { call, result in
      guard call.method == "todaysRings" else {
        result(FlutterMethodNotImplemented)
        return
      }
      todaysRings(result: result)
    }
  }

  private static func todaysRings(result: @escaping FlutterResult) {
    // False on iPad, and on any device where HealthKit is unavailable.
    guard HKHealthStore.isHealthDataAvailable() else {
      result(nil)
      return
    }

    // The rings are a calendar-day concept in the user's own calendar, so the
    // summary rolls over at their midnight rather than at UTC's.
    let calendar = Calendar.current
    var components = calendar.dateComponents([.era, .year, .month, .day], from: Date())
    components.calendar = calendar

    let predicate = HKQuery.predicateForActivitySummary(with: components)
    let query = HKActivitySummaryQuery(predicate: predicate) { _, summaries, error in
      // Unauthorised, no rings recorded yet today, or a HealthKit error — all
      // mean the same thing to the caller, and none of them is worth surfacing.
      guard error == nil, let summary = summaries?.first else {
        DispatchQueue.main.async { result(nil) }
        return
      }

      let kcal = HKUnit.kilocalorie()
      let minute = HKUnit.minute()
      let count = HKUnit.count()

      // iOS 16 replaced the non-null goal properties with nullable ones, where
      // `nil` means "the user set no goal" — a state the old API flattened into
      // a goal of zero. Zero is what Dart reads as "unset", so both paths agree.
      let exerciseGoal: Double
      let standGoal: Double
      if #available(iOS 16.0, *) {
        exerciseGoal = summary.exerciseTimeGoal?.doubleValue(for: minute) ?? 0
        standGoal = summary.standHoursGoal?.doubleValue(for: count) ?? 0
      } else {
        exerciseGoal = summary.appleExerciseTimeGoal.doubleValue(for: minute)
        standGoal = summary.appleStandHoursGoal.doubleValue(for: count)
      }

      let payload: [String: Any] = [
        "moveKcal": summary.activeEnergyBurned.doubleValue(for: kcal),
        "moveGoalKcal": summary.activeEnergyBurnedGoal.doubleValue(for: kcal),
        "exerciseMinutes": summary.appleExerciseTime.doubleValue(for: minute),
        "exerciseGoalMinutes": exerciseGoal,
        "standHours": summary.appleStandHours.doubleValue(for: count),
        "standGoalHours": standGoal,
      ]

      // HKActivitySummaryQuery answers on a background queue; FlutterResult
      // must be invoked on the platform thread.
      DispatchQueue.main.async { result(payload) }
    }

    store.execute(query)
  }
}
