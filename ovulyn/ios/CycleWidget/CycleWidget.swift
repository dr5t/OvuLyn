import WidgetKit
import SwiftUI

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), cycleData: "Day 1", cyclePhase: "Open app to log data")
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = SimpleEntry(date: Date(), cycleData: "Day 14", cyclePhase: "Ovulation")
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        var entries: [SimpleEntry] = []
        
        let userDefaults = UserDefaults(suiteName: "group.com.example.ovulyn")
        let cycleData = userDefaults?.string(forKey: "cycleData") ?? "Day 1"
        let cyclePhase = userDefaults?.string(forKey: "cyclePhase") ?? "Open app to log data"
        
        let entry = SimpleEntry(date: Date(), cycleData: cycleData, cyclePhase: cyclePhase)
        entries.append(entry)

        let timeline = Timeline(entries: entries, policy: .atEnd)
        completion(timeline)
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let cycleData: String
    let cyclePhase: String
}

struct CycleWidgetEntryView : View {
    var entry: Provider.Entry

    var body: some View {
        VStack(spacing: 4) {
            Text("Current Cycle")
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.secondary)
            
            Text(entry.cycleData)
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(Color(red: 1.0, green: 0.25, blue: 0.5)) // Pink accent
            
            Text(entry.cyclePhase)
                .font(.caption2)
                .foregroundColor(.gray)
        }
    }
}

@main
struct CycleWidget: Widget {
    let kind: String = "CycleWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            CycleWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Cycle Tracker")
        .description("Keep track of your current cycle day.")
    }
}
