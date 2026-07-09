import WidgetKit
import SwiftUI
import ActivityKit

// MARK: - Live Activity / Dynamic Island Models
struct OvulynActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var status: String // e.g. "Period starting today"
        var emoji: String // e.g. "🩸"
    }
    
    var eventName: String
}

// MARK: - Live Activity / Dynamic Island View
struct OvulynLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: OvulynActivityAttributes.self) { context in
            // Lock screen / Banner UI
            HStack {
                Text(context.state.emoji)
                    .font(.largeTitle)
                VStack(alignment: .leading) {
                    Text(context.attributes.eventName)
                        .font(.headline)
                        .foregroundColor(.purple)
                    Text(context.state.status)
                        .font(.subheadline)
                }
                Spacer()
            }
            .padding()
            .activityBackgroundTint(Color.black.opacity(0.8))
            .activitySystemActionForegroundColor(Color.white)
            
        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI
                DynamicIslandExpandedRegion(.leading) {
                    Text(context.state.emoji)
                        .font(.title2)
                        .padding(.leading, 8)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("OvuLyn")
                        .font(.caption)
                        .foregroundColor(.purple)
                        .padding(.trailing, 8)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    VStack(alignment: .leading) {
                        Text(context.attributes.eventName)
                            .font(.headline)
                            .foregroundColor(.white)
                        Text(context.state.status)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal)
                }
            } compactLeading: {
                Text(context.state.emoji)
            } compactTrailing: {
                Text("OvuLyn")
                    .font(.caption2)
                    .foregroundColor(.purple)
            } minimal: {
                Text(context.state.emoji)
            }
        }
    }
}

// MARK: - Home / Lock Screen Widget Models (Previous implementation)
struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), cycleDay: "14", message: "Period in 14 Days")
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = SimpleEntry(date: Date(), cycleDay: "14", message: "Period in 14 Days")
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        let userDefaults = UserDefaults(suiteName: "group.com.example.ovulyn")
        let cycleDay = userDefaults?.string(forKey: "cycle_day") ?? "--"
        let message = userDefaults?.string(forKey: "widget_message") ?? "Syncing..."
        
        let entry = SimpleEntry(date: Date(), cycleDay: cycleDay, message: message)
        let timeline = Timeline(entries: [entry], policy: .atEnd)
        completion(timeline)
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let cycleDay: String
    let message: String
}

// MARK: - Home / Lock Screen Widget Views
struct OvulynWidgetEntryView : View {
    var entry: Provider.Entry
    @Environment(\.widgetFamily) var family

    var body: some View {
        switch family {
        case .accessoryCircular:
            ZStack {
                Circle()
                    .stroke(Color.white.opacity(0.2), lineWidth: 4)
                Circle()
                    .trim(from: 0, to: 14.0/28.0)
                    .stroke(Color.purple, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                VStack(spacing: 0) {
                    Text("DAY")
                        .font(.system(size: 10, weight: .bold))
                    Text(entry.cycleDay)
                        .font(.system(size: 18, weight: .bold))
                }
            }
        case .accessoryRectangular:
            VStack(alignment: .leading) {
                Text("CYCLE DAY \(entry.cycleDay)")
                    .font(.headline)
                Text(entry.message)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        default:
            // Medium / Small System Widget
            ZStack {
                LinearGradient(colors: [Color.purple, Color.indigo], startPoint: .topLeading, endPoint: .bottomTrailing)
                VStack(alignment: .leading) {
                    Text("CYCLE DAY \(entry.cycleDay)")
                        .font(.caption)
                        .fontWeight(.bold)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(8)
                    Spacer()
                    Text(entry.message)
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                .padding()
            }
        }
    }
}

struct OvulynWidget: Widget {
    let kind: String = "OvulynWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            OvulynWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("OvuLyn Tracker")
        .description("Track your cycle from your home and lock screen.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular, .accessoryRectangular])
    }
}

// MARK: - Widget Bundle
@main
struct OvulynWidgetBundle: WidgetBundle {
    var body: some Widget {
        OvulynWidget()         // Home & Lock screen widgets
        OvulynLiveActivity()   // Dynamic Island & Live Activities
    }
}
