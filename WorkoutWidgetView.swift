import SwiftUI
import WidgetKit

struct WorkoutWidgetView: View {
    let entry: WorkoutEntry

    var body: some View {
        VStack(alignment: .leading) {
            Text("Today's Workout")
                .font(.headline)

            ForEach(entry.tasks.prefix(3)) { task in
                HStack {
                    Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    Text(task.name)
                }
            }

            if entry.tasks.count > 3 {
                Text("+ more...")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .padding()
    }
}