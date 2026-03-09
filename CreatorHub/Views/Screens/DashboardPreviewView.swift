import SwiftUI
import Charts

struct DashboardPreviewView: View {
    @State private var selectedRange = 0

    private let rangeLabels = ["7天", "30天", "90天"]
    private let rangeMultipliers: [Double] = [0.7, 1.0, 1.4]

    private var chartValues: [Double] {
        AppData.chartData.map { $0 * rangeMultipliers[selectedRange] }
    }

    var body: some View {
        VStack(spacing: 0) {
            // Mockup header (browser bar)
            HStack {
                HStack(spacing: 6) {
                    Circle().fill(.red).frame(width: 10, height: 10)
                    Circle().fill(.yellow).frame(width: 10, height: 10)
                    Circle().fill(.green).frame(width: 10, height: 10)
                }
                Text("CreatorHub Dashboard")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                Spacer()
            }
            .padding(12)
            .background(Color(.systemGroupedBackground))

            // Content
            VStack(spacing: 16) {
                // Time range picker
                Picker("Time Range", selection: $selectedRange) {
                    ForEach(0..<rangeLabels.count, id: \.self) { index in
                        Text(rangeLabels[index]).tag(index)
                    }
                }
                .pickerStyle(.segmented)
                .accessibilityLabel("Dashboard time range")
                .accessibilityHint("Select the time range for the dashboard data")

                // Stats grid
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                    ForEach(AppData.dashboardStats) { stat in
                        DashboardStatCard(stat: stat)
                    }
                }

                // Chart
                ChartView(values: chartValues)
                    .accessibilityLabel("Revenue chart")
                    .accessibilityHint("Bar chart showing monthly revenue data")
            }
            .padding(16)
        }
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color(.separator), lineWidth: 0.5)
        )
        .shadow(color: .black.opacity(0.15), radius: 20, y: 10)
        .padding(.horizontal)
        .padding(.bottom, 40)
    }
}

private struct DashboardStatCard: View {
    let stat: DashboardStat

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(stat.label)
                .font(.caption)
                .foregroundStyle(.tertiary)
            Text(stat.value)
                .font(.title3.bold())
            Text("\(stat.change) vs last month")
                .font(.caption2)
                .foregroundStyle(stat.isUp ? .green : .red)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Color(.systemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

private struct ChartView: View {
    let values: [Double]

    var body: some View {
        Chart {
            ForEach(Array(zip(AppData.chartMonths, values)), id: \.0) { month, value in
                BarMark(
                    x: .value("Month", month),
                    y: .value("Revenue", value)
                )
                .foregroundStyle(
                    LinearGradient(colors: [.purple, .pink],
                                   startPoint: .bottom, endPoint: .top)
                )
                .cornerRadius(3)
            }
        }
        .chartYAxis(.hidden)
        .chartXAxis {
            AxisMarks(values: .automatic) { _ in
                AxisValueLabel()
                    .font(.system(size: 8))
            }
        }
        .frame(height: 150)
        .padding(14)
        .background(Color(.systemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .animation(.easeInOut(duration: 0.3), value: values)
    }
}
