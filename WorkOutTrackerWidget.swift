import WidgetKit
import SwiftUI

@main
struct WorkOutTrackerWidget: Widget {
    let kind: String = "WorkOutTrackerWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: WorkoutProvider()) { entry in
            WorkoutWidgetView(entry: entry)
        }
        .configurationDisplayName("Workout Tracker")
        .description("Shows your daily workout tasks.")
    }
}