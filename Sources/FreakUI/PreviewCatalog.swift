//
//  PreviewCatalog.swift
//  FreakUI
//

#if DEBUG

import Charts
import SwiftUI

/// Internal navigation shell used only by package previews.
struct FPreviewWrapper<Content: View>: View {
    let title: String
    let content: Content

    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        NavigationStack {
            FViewLayout(
                role: .parent,
                title: title,
                displayMode: .large,
                navigationBarStyle: .transparent
            ) {
                content
            }
        }
    }
}

private struct FPreviewModel: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let value: Double
}

// Internal
private enum FPreviewChoice: String, CaseIterable, Hashable {
    case first = "First"
    case second = "Second"
    case third = "Third"
}

private struct FComponentCatalog: View {
    @State private var count = 2
    @State private var enabled = true
    @State private var selection = FPreviewChoice.first
    @State private var input = "FreakUI"
    @State private var number = 42.0
    @State private var selected = true
    @State private var alert: FAlert?

    private let models = [
        FPreviewModel(title: "Workouts", value: 62),
        FPreviewModel(title: "Nutrition", value: 28),
        FPreviewModel(title: "Finances", value: 10)
    ]

    var body: some View {
        ZStack {
            ScrollView {
                VStack(alignment: .leading, spacing: .padding2XL) {
                    controls
                    compactComponents
                    forms
                    dataComponents
                    charts
                    hierarchy
                }
                .padding(.paddingStandard)
            }
            FToast(colorStyle: .colored, placement: .topLeft)
        }
        .background(.primaryBackground)
        .fAlert(item: $alert)
    }

    private var controls: some View {
        FSection(heading: .titleAndSubtitle(title: "Controls", subtitle: "All seven component sizes")) {
            VStack(alignment: .leading, spacing: .paddingS) {
                ForEach(Array(FComponentSize.allCases.enumerated()), id: \.offset) { _, size in
                    HStack {
                        FButton(size: size, title: size.displayName, leftIcon: "sparkles") {}
                        FButtonLabel(style: .outlined, size: size, title: "Label")
                    }
                }
                ForEach(Array(FButtonStyle.allCases.enumerated()), id: \.offset) { _, style in
                    FButton(style: style, title: String(describing: style), leftIcon: "sparkles") {}
                }
                FMenu(title: "Menu", leftIcon: "ellipsis.circle") {
                    Button("Action") {}
                }
                FToolbarAction("Save") {}
                FButton(style: .secondary, title: "Show toast") {
                    FToastManager.shared.show("Preview toast", style: .success)
                }
            }
        }
    }

    private var compactComponents: some View {
        FSection(heading: .title("Compact components")) {
            VStack(alignment: .leading, spacing: .paddingS) {
                FContainer(appearance: .elevated) { Text("Container") }
                HStack {
                    FBadge(.int(12), presentation: .circle(characters: .two))
                    FBadge(.string("Open source"), presentation: .rectangle(), style: .outlinedFilled)
                    FTag("Measurement", onRemove: {})
                }
                FIndicator("Active", state: .active)
                FStep(number: 1, label: "Configure theme", description: "Choose spacing, radius, and colors.")
                FCounter(value: $count, in: 0...10, label: .visible("Sets"))
                FDateTimeCaption(.now)
                FCallout(title: "Design system", message: "Use the shared component scale.", type: .tip)
            }
        }
    }

    private var forms: some View {
        FSection(heading: .title("Forms")) {
            VStack(alignment: .leading, spacing: .paddingS) {
                FToggle(isOn: $enabled, label: "Enabled", description: "Native switch metrics")
                FPicker(
                    selection: $selection,
                    presentation: .segmented,
                    label: .visible("Choice", placement: .top)
                ) {
                    ForEach(FPreviewChoice.allCases, id: \.self) { choice in
                        Text(choice.rawValue).tag(choice)
                    }
                }
                FPicker(
                    selection: $selection,
                    presentation: .menu,
                    label: .visible("Menu choice", placement: .left)
                ) {
                    ForEach(FPreviewChoice.allCases, id: \.self) { choice in
                        Text(choice.rawValue).tag(choice)
                    }
                }
                #if os(iOS)
                FPicker(
                    selection: $selection,
                    presentation: .wheel,
                    label: .accessibilityOnly("Wheel choice"),
                    verticalSizingMode: .fixed(120)
                ) {
                    ForEach(FPreviewChoice.allCases, id: \.self) { choice in
                        Text(choice.rawValue).tag(choice)
                    }
                }
                #endif
                FDisclosureGroup(label: "Details", icon: "info.circle") { Text("Expanded content") }
                FInput(text: $input, label: .visible("Name"))
                FInput(value: $number, label: .visible("Amount"))
                FTextEditor(text: $input, label: .visible("Notes"), verticalSizingMode: .fixed(100))
                FSelector(isSelected: $selected, label: "Selected")
                FSlider(value: $number, in: 0...100, label: "Goal", caption: .string("%"))
                FButton(style: .secondary, title: "Present alert") {
                    alert = FAlert(title: "FreakUI", message: "Typed alert presentation")
                }
            }
        }
    }

    private var dataComponents: some View {
        FSection(heading: .title("Data")) {
            VStack(alignment: .leading, spacing: .paddingS) {
                FCategory("Work", color: .purple, presentation: .outlinedFilled())
                FTransactionRow(
                    title: "Subscription",
                    amount: .double(-19.99, format: .twoDecimals),
                    date: .date(.now),
                    category: FCategory("Tools", color: .blue)
                )
                FList(models, presentation: .separated) { model in
                    FDataRow(label: .string(model.title), value: .double(model.value))
                }
                FDataLabel(
                    value: .double(2_450, format: .compact),
                    label: .string("kcal"),
                    icon: "flame.fill",
                    caption: .badge(.string("Daily"), style: .outlinedFilled)
                )
                FDataCell(value: .double(124.5), label: .string("Distance"), secondaryLabel: .string("km"))
                FDashboardCell(
                    label: .string("Completed"),
                    value: .int(18),
                    valueCaption: .string("workouts"),
                    bottomCaption: .plain(.string("This month"))
                )
                HStack(spacing: 0) {
                    FTableHeader(label: .string("Amount"), control: .sorting(.ascending))
                    FTableCell(value: .double(48.2), label: .string("USD"), layout: .split)
                }
            }
        }
    }

    private var charts: some View {
        FSection(heading: .title("Charts")) {
            VStack(alignment: .leading, spacing: .paddingL) {
                FProgress(value: 68, total: 100, accessibilityLabel: "Completion")
                FProgress(value: 68, total: 100, accessibilityLabel: "Completion", presentation: .circular(center: .percentage(label: "Done")))
                FGoalProgress(value: 82, goal: 100, accessibilityLabel: "Nutrition goal")
                FProportionBar(
                    values: chartValues,
                    total: 100,
                    legend: FChartLegend(arrangement: .rows, placement: .below, value: .percentage(format: .percentage))
                )
                FPieChart(
                    values: chartValues,
                    presentation: .donut(center: .total(label: "Total", format: .integer)),
                    annotations: .percentage(format: .percentage),
                    legend: FChartLegend(arrangement: .grid, placement: .below, value: .value(format: .integer))
                )
                Chart(models) { model in
                    BarMark(x: .value("App", model.title), y: .value("Share", model.value))
                }
                .fCartesianChart(scrolling: .disabled)
            }
        }
    }

    private var hierarchy: some View {
        VStack(alignment: .leading, spacing: .paddingL) {
            FTitle("Title", interaction: .navigation {})
            FTitleGroup(title: "Title group", subtitle: "Required subtitle")
            FSection(heading: .label("Horizontal section")) {
                FEmptyView(title: "No data", subtitle: "Add the first item.", icon: "tray")
            }
            FSection(models, heading: .title("Horizontal"), fullyVisibleItems: 1) { model in
                FContainer(appearance: .elevated) { Text(model.title) }
            }
            FBottomOverlay { FButton(title: "Bottom action") {} }
                .frame(height: 100)
        }
    }

    private var chartValues: [FChartValue] {
        [
            .init(label: "Workouts", value: 62, color: .blue),
            .init(label: "Nutrition", value: 28, color: .green),
            .init(label: "Finances", value: 10, color: .orange)
        ]
    }
}

#Preview("Component catalog — Light") {
    FPreviewWrapper(title: "FreakUI") {
        FComponentCatalog()
    }
    .preferredColorScheme(.light)
}

#Preview("Component catalog — Dark") {
    FPreviewWrapper(title: "FreakUI") {
        FComponentCatalog()
    }
    .preferredColorScheme(.dark)
}

#Preview("View layout") {
    NavigationStack {
        FViewLayout(
            role: .parent,
            title: "FreakUI",
            displayMode: .inline,
            navigationBarStyle: .transparent
        ) {
            Text("Layout content")
        }
    }
}

#endif
