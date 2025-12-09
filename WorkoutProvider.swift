import WidgetKit
import Foundation

struct WorkoutProvider: TimelineProvider {
    func placeholder(in context: Context) -> WorkoutEntry {
        WorkoutEntry(date: Date(), tasks: [])
    }

    func getSnapshot(in context: Context, completion: @escaping (WorkoutEntry) -> Void) {
        completion(WorkoutEntry(date: Date(), tasks: []))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<WorkoutEntry>) -> Void) {
        let url = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: "group.WorkOutTracker")!.appendingPathComponent("tasks.json")

        var tasks: [Task] = []
        if let data = try? Data(contentsOf: url),
           let decoded = try? JSONDecoder().decode([Task].self, from: data) {
            tasks = decoded
        }

        let entry = WorkoutEntry(date: Date(), tasks: tasks)
        let timeline = Timeline(entries: [entry], policy: .after(Date().addingTimeInterval(300)))
        completion(timeline)
    }
}