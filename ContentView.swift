import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: TaskStore
    @State private var newTaskName = ""
    @State private var newTaskSets = "1"

    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField("New task", text: $newTaskName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    TextField("Sets", text: $newTaskSets)
                        .frame(width: 50)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .keyboardType(.numberPad)

                    Button("Add") {
                        store.addTask(name: newTaskName, sets: Int(newTaskSets) ?? 1)
                        newTaskName = ""
                        newTaskSets = "1"
                    }
                }
                .padding()

                List {
                    ForEach(store.tasks) { task in
                        TaskRow(task: task) {
                            store.toggleComplete(task)
                        }
                    }
                    .onDelete { store.delete(at: $0) }
                }

            }
            .navigationTitle("Workout Tracker")
        }
    }
}
