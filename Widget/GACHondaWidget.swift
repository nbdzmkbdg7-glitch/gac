import WidgetKit
import SwiftUI

// MARK: - 数据（改这里就能换数值）

struct CarSnapshot {
    var model: String
    var rangeKm: Int
    var fuelPercent: Int
    var fuelLabel: String
    var nextServiceKm: Int
    var serviceProgress: Double

    static let sample = CarSnapshot(
        model: "我的雅阁",
        rangeKm: 486,
        fuelPercent: 68,
        fuelLabel: "油量",
        nextServiceKm: 1280,
        serviceProgress: 0.72
    )
}

struct CarEntry: TimelineEntry {
    let date: Date
    let car: CarSnapshot
}

// MARK: - Timeline

struct CarProvider: TimelineProvider {
    func placeholder(in context: Context) -> CarEntry {
        CarEntry(date: Date(), car: .sample)
    }

    func getSnapshot(in context: Context, completion: @escaping (CarEntry) -> Void) {
        completion(CarEntry(date: Date(), car: .sample))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<CarEntry>) -> Void) {
        let entry = CarEntry(date: Date(), car: .sample)
        let next = Calendar.current.date(byAdding: .minute, value: 30, to: Date()) ?? Date().addingTimeInterval(1800)
        completion(Timeline(entries: [entry], policy: .after(next)))
    }
}

// MARK: - 组件

struct GACHondaWidget: Widget {
    private let kind = "GACHondaWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: CarProvider()) { entry in
            WidgetView(entry: entry)
        }
        .configurationDisplayName("广汽本田")
        .description("续航、油量与保养提醒，一眼看全。")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - 视图

struct WidgetView: View {
    @Environment(\.widgetFamily) private var family
    @Environment(\.colorScheme) private var scheme

    let entry: CarEntry

    private var accent: Color { Color(red: 0.902, green: 0.0, blue: 0.071) }
    private var primaryText: Color { scheme == .dark ? Color(white: 0.95) : Color(white: 0.07) }
    private var secondaryText: Color { scheme == .dark ? Color(white: 0.58) : Color(white: 0.55) }
    private var trackColor: Color { scheme == .dark ? Color(white: 0.18) : Color(white: 0.92) }
    private var pillBG: Color { scheme == .dark ? Color(white: 0.13) : Color(white: 0.96) }

    var body: some View {
        Group {
            if family == .systemSmall {
                smallLayout
            } else {
                mediumLayout
            }
        }
        .containerBackground(for: .widget) {
            scheme == .dark ? Color(white: 0.06) : Color.white
        }
    }

    // 中号 4×2
    private var mediumLayout: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 6) {
                BrandMark(size: 15)
                Text("广汽 HONDA")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(accent)
                Spacer(minLength: 4)
                Text(entry.car.model)
                    .font(.system(size: 11))
                    .foregroundStyle(secondaryText)
                    .lineLimit(1)
            }

            HStack(alignment: .bottom, spacing: 0) {
                VStack(alignment: .leading, spacing: 0) {
                    HStack(alignment: .firstTextBaseline, spacing: 2) {
                        Text("\(entry.car.rangeKm)")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundStyle(primaryText)
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                        Text("km")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(secondaryText)
                    }
                    Text("剩余续航")
                        .font(.system(size: 10))
                        .foregroundStyle(secondaryText)
                }

                Spacer(minLength: 12)

                VStack(alignment: .leading, spacing: 2) {
                    Text("\(entry.car.fuelPercent)%")
                        .font(.system(size: 19, weight: .bold))
                        .foregroundStyle(primaryText)
                    Text(entry.car.fuelLabel)
                        .font(.system(size: 10))
                        .foregroundStyle(secondaryText)
                }

                Spacer(minLength: 0)

                Image(systemName: "car.side.fill")
                    .font(.system(size: 28))
                    .foregroundStyle(secondaryText)
            }
            .padding(.top, 9)

            Text("距下次保养 \(entry.car.nextServiceKm) km")
                .font(.system(size: 10))
                .foregroundStyle(secondaryText)
                .padding(.top, 9)

            ProgressBar(progress: entry.car.serviceProgress, accent: accent, track: trackColor)
                .padding(.top, 4)

            Spacer(minLength: 6)

            HStack(spacing: 5) {
                Pill(icon: "bolt.fill", title: "远程启动", iconColor: accent, textColor: primaryText, bg: pillBG)
                Pill(icon: "location.fill", title: "车辆定位", iconColor: accent, textColor: primaryText, bg: pillBG)
                Pill(icon: "wrench.and.screwdriver.fill", title: "预约保养", iconColor: accent, textColor: primaryText, bg: pillBG)
                Spacer(minLength: 0)
            }
        }
    }

    // 小号 2×2
    private var smallLayout: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 5) {
                BrandMark(size: 13)
                Text("广汽 HONDA")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(accent)
                    .lineLimit(1)
                Spacer(minLength: 0)
            }

            Spacer(minLength: 6)

            Text("\(entry.car.fuelPercent)%")
                .font(.system(size: 30, weight: .bold))
                .foregroundStyle(primaryText)

            Text(entry.car.fuelLabel)
                .font(.system(size: 10))
                .foregroundStyle(secondaryText)

            ProgressBar(progress: Double(entry.car.fuelPercent) / 100.0, accent: accent, track: trackColor)
                .padding(.top, 6)

            Spacer(minLength: 6)

            Text("续航 \(entry.car.rangeKm) km")
                .font(.system(size: 10, weight: .medium))
                .foregroundStyle(secondaryText)
                .lineLimit(1)
        }
    }
}

// MARK: - 基础元素

struct BrandMark: View {
    let size: CGFloat

    var body: some View {
        Text("H")
            .font(.system(size: size * 0.66, weight: .heavy))
            .foregroundStyle(.white)
            .frame(width: size, height: size)
            .background(
                RoundedRectangle(cornerRadius: size * 0.3, style: .continuous)
                    .fill(Color(red: 0.902, green: 0.0, blue: 0.071))
            )
    }
}

struct ProgressBar: View {
    let progress: Double
    let accent: Color
    let track: Color

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(track)
                Capsule()
                    .fill(accent)
                    .frame(width: max(4, geo.size.width * min(max(progress, 0), 1)))
            }
        }
        .frame(height: 4)
    }
}

struct Pill: View {
    let icon: String
    let title: String
    let iconColor: Color
    let textColor: Color
    let bg: Color

    var body: some View {
        HStack(spacing: 3) {
            Image(systemName: icon)
                .font(.system(size: 8, weight: .bold))
                .foregroundStyle(iconColor)
            Text(title)
                .font(.system(size: 9, weight: .medium))
                .foregroundStyle(textColor)
                .lineLimit(1)
        }
        .padding(.horizontal, 7)
        .padding(.vertical, 5)
        .background(
            RoundedRectangle(cornerRadius: 9, style: .continuous).fill(bg)
        )
    }
}

#Preview(as: .systemMedium) {
    GACHondaWidget()
} timeline: {
    CarEntry(date: .now, car: .sample)
}

#Preview(as: .systemSmall) {
    GACHondaWidget()
} timeline: {
    CarEntry(date: .now, car: .sample)
}
