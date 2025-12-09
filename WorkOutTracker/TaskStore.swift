import Foundation

class TaskStore: ObservableObject {
    @Published var tasks: [Task] = []

    let fileURL: URL = {
        let manager = FileManager.default
        let url = manager.containerURL(forSecurityApplicationGroupIdentifier: "group.WorkOutTracker")!
        return url.appendingPathComponent("tasks.json")
    }()

    init() { load() }

    func load() {
        if let data = try? Data(contentsOf: fileURL),
           let decoded = try? JSONDecoder().decode([Task].self, from: data) {
            tasks = decoded
        }
    }

    func save() {
        if let encoded = try? JSONEncoder().encode(tasks) {
            try? encoded.write(to: fileURL)
        }
    }

    func addTask(name: String, sets: Int) {
        let new = Task(id: UUID(), name: name, sets: sets, isCompleted: false)
        tasks.append(new)
        save()
    }

    func toggleComplete(_ task: Task) {
        if let i = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[i].isCompleted.toggle()
            save()
        }
    }

    func delete(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
        save()
    }
}