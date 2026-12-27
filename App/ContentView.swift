import SwiftUI

struct ContentView: View {
    private let accent = Color(red: 0.902, green: 0.0, blue: 0.071)

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                // 品牌区
                HStack(spacing: 10) {
                    Text("H")
                        .font(.system(size: 26, weight: .heavy))
                        .foregroundStyle(.white)
                        .frame(width: 40, height: 40)
                        .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(accent))
                    VStack(alignment: .leading, spacing: 2) {
                        Text("广汽 HONDA").font(.system(size: 17, weight: .semibold)).foregroundStyle(accent)
                        Text("车主桌面小组件").font(.system(size: 12)).foregroundStyle(.secondary)
                    }
                    Spacer()
                }
                .padding(.top, 8)

                // 数据卡
                VStack(alignment: .leading, spacing: 14) {
                    Row(title: "剩余续航", value: "486 km")
                    Divider()
                    Row(title: "油量", value: "68%")
                    Divider()
                    Row(title: "距下次保养", value: "1,280 km")
                    Divider()
                    Row(title: "当前车辆", value: "雅阁 · 我的雅阁")
                }
                .padding(16)
                .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(Color(.secondarySystemBackground)))

                // 使用说明
                VStack(alignment: .leading, spacing: 10) {
                    Text("如何添加小组件").font(.system(size: 15, weight: .semibold))
                    Step(index: 1, text: "长按 iPhone 主屏幕空白处，直到图标开始抖动")
                    Step(index: 2, text: "点左上角「+」，搜索「广汽本田」")
                    Step(index: 3, text: "选中号或小号，点「添加小组件」")
                    Step(index: 4, text: "需要换数据时，修改工程里的示例数据后重新打包")
                }
                .padding(16)
                .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(Color(.secondarySystemBackground)))

                Text("说明：车辆数据为本地示例数据，广汽本田官方未开放车辆数据接口，如需真实数据需接入车机开放平台。")
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
            }
            .padding(20)
        }
    }
}

private struct Row: View {
    let title: String
    let value: String
    var body: some View {
        HStack {
            Text(title).font(.system(size: 13)).foregroundStyle(.secondary)
            Spacer()
            Text(value).font(.system(size: 15, weight: .semibold))
        }
    }
}

private struct Step: View {
    let index: Int
    let text: String
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Text("\(index)")
                .font(.system(size: 11, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 18, height: 18)
                .background(Circle().fill(Color(red: 0.902, green: 0.0, blue: 0.071)))
            Text(text).font(.system(size: 13)).foregroundStyle(.primary)
            Spacer(minLength: 0)
        }
    }
}

#Preview {
    ContentView()
}
