//
//  CalendarView.swift
//  Explorely
//
//  Created by Bhavya on 15/12/26.
//

import SwiftUI

struct CalendarView: View {
    
    private enum DisplayDateType {
        case prev
        case current
        case next
    }
    @Environment(\.dismiss) private var dismiss
    @State private var currentDisplayDate = Date()
    @State private var currentEndDate = Date()
    @State private var selectedStartDate: Date = Date()
    @State private var selectedEndDate: Date = Date()
    private var isMultiSelectionOn: Bool = true
    private let arrDaysOfWeek: [String] = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
    private let totalCalendarGridItems: Int = 6 * 7
    private var backgroundColor: Color
    
    private var daysOfMonth: [(date: Date, type: DisplayDateType)] {
        let startWeekdayOfCurrentMonth = currentDisplayDate.weekdayOfStartDateOfMonth
        // Calculate Prev Month's Dates to be displayed
        var previousMonthDates = [(date: Date, type: DisplayDateType)]()
        if startWeekdayOfCurrentMonth != 1 { // Sunday
            let endOfPrevMonth = currentDisplayDate.endOfPreviousMonth() ?? Date()
            let startOfPrevMonth = endOfPrevMonth.getDateBeforeDays(days: (startWeekdayOfCurrentMonth - 2)) ?? Date() // -2 ; to remove upper bound and lowerbound limit
            previousMonthDates = getDates(from: startOfPrevMonth, to: endOfPrevMonth).map{ return (date: $0, type: DisplayDateType.prev) }
        }
        // Calculate Current Month's Dates to be displayed
        let currentMonthsDates = getDates(from: currentDisplayDate.startOfMonth() ?? Date(), to: currentDisplayDate.endOfMonth() ?? Date()).map{ return (date: $0, type: DisplayDateType.current) }
        // Calculate Next Month's Dates to be displayed
        let totalDaysUptoCurrentMonth = (previousMonthDates.count) + (currentMonthsDates).count + 1
        let nextMonthStartDate = currentDisplayDate.nextMonth()?.startOfMonth() ?? Date()
        let remainingNextMonthDates = nextMonthStartDate.getDateAfterDays(days: totalCalendarGridItems - (totalDaysUptoCurrentMonth)) ?? Date()
        let nextMonthDates = getDates(from: nextMonthStartDate, to: remainingNextMonthDates).map{ return (date: $0, type: DisplayDateType.next) }
        // Return complete Dates grid
        return previousMonthDates + currentMonthsDates + nextMonthDates
    }
    
    private var selectedDates: [Date] {
        selectedStartDate.dates(from: selectedStartDate, through: selectedEndDate)
    }
    
    private let columnLayout = [
        GridItem(.flexible(minimum: 32), spacing: 4, alignment: .center),
        GridItem(.flexible(minimum: 32), spacing: 4, alignment: .center),
        GridItem(.flexible(minimum: 32), spacing: 4, alignment: .center),
        GridItem(.flexible(minimum: 32), spacing: 4, alignment: .center),
        GridItem(.flexible(minimum: 32), spacing: 4, alignment: .center),
        GridItem(.flexible(minimum: 32), spacing: 4, alignment: .center),
        GridItem(.flexible(minimum: 32), spacing: 4, alignment: .center)
    ]
    private var onDatesSelected: (([Date]) -> Void)?
    
    init(backgroundColor: Color = Utility.appTheme.backgroundColor, currentDisplayDate: Date = Date(), selectedStartDate: Date?, selectedEndDate: Date?, isMultiSelectionOn: Bool, onDatesSelected: @escaping (([Date]) -> Void)) {
        self.backgroundColor = backgroundColor
        self.currentDisplayDate = currentDisplayDate.startOfMonth() ?? Date()
        self.selectedStartDate = selectedStartDate ?? currentDisplayDate
        self.selectedEndDate = selectedEndDate ?? currentDisplayDate
        self.isMultiSelectionOn = isMultiSelectionOn
        self.onDatesSelected = onDatesSelected
    }

    var body: some View {
        VStack(alignment: .center, spacing: 12) {
            Spacer()
                .frame(height: 20)
            headerView
            weekDaysView
            Divider()
            daysOfMonthView
            Divider()
            HStack {
                buttonClearSelection
                Spacer()
                buttonSaveSelection
            }
            .padding()
            Spacer()
//            Text("Selected Start : \(selectedStartDate)")
//            Text("Selected End   : \(selectedEndDate)")
//            Text("Selected Dates  : \(selectedDates.map { $0.dayString})")
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .background(backgroundColor)
    }
    
    var headerView: some View {
        HStack {
            buttonPrevMonth
            Spacer()
            monthYearView
            Spacer()
            buttonNextMonth
        }
        .foregroundStyle(Utility.appTheme.textPrimaryColor)
        .padding(.horizontal)
    }
    
    var buttonPrevMonth: some View {
        Button {
            currentDisplayDate = currentDisplayDate.startOfPreviousMonth() ?? Date()
        } label: {
            Image(systemName: "chevron.backward")
        }
    }
    
    var buttonNextMonth: some View {
        Button {
            currentDisplayDate = currentDisplayDate.nextMonth() ?? Date()
        } label: {
            Image(systemName: "chevron.forward")
        }
    }
    
    var buttonClearSelection: some View {
        Button {
            selectedStartDate = currentDisplayDate
            selectedEndDate = currentDisplayDate
        } label: {
            Text("Clear Selection")
        }
        .buttonStyle(.borderless)
    }
    
    var buttonSaveSelection: some View {
        Button {
            onDatesSelected?(selectedDates)
            dismiss.callAsFunction()
        } label: {
            Text("Save Selection")
        }
        .buttonStyle(.borderless)
    }
    
    var monthYearView: some View {
        let month = currentDisplayDate.monthName
        let year = currentDisplayDate.yearString
        return Text("\(month) \(year)")
            .font(.title)
            .bold()
    }
    
    var weekDaysView: some View {
        VStack {
            LazyVGrid(columns: columnLayout) {
                ForEach(arrDaysOfWeek, id: \.self) { day in
                    Text(day)
                        .font(.headline)
                        .foregroundStyle(Utility.appTheme.textPrimaryColor)
                }
            }
        }
    }
    
    var daysOfMonthView: some View {
        LazyVGrid(columns: columnLayout) {
            ForEach(daysOfMonth.enumerated(), id: \.self.offset) { offset, element in
                Text("\(element.date.components.day)")
                    .foregroundStyle(element.type == .current ? Utility.appTheme.textPrimaryColor : Utility.appTheme.textSecondayColor.opacity(0.7) )
                    .frame(width: 40, height: 40)
                    .background(selectedDates.contains(element.date) ? .accent.opacity(0.5) : (element.date.isToday ? .red.opacity(0.5) : .clear))
                    .clipShape(.circle)
                    .onTapGesture {
                        selectDate(date: element.date)
                    }
//                    .gesture(
//                        DragGesture()
//                            .onEnded({ gesture in
////                                gesture.location
//                                selectDate(date: element.date)
//                            })
//                        
//                    )
            }
        }
        .frame(maxWidth: .infinity)
    }
    
    // Select Dates
    func selectDate(date: Date) {
        if isMultiSelectionOn {
            if date < selectedStartDate {
                selectedStartDate = date
            } else if date.isBetweenOrEqual(selectedStartDate, and: selectedEndDate) {
                let startDiff = Calendar.current.dateComponents([.day], from: min(selectedStartDate, date), to: max(selectedStartDate, date)).day ?? 0
                let endDiff = Calendar.current.dateComponents([.day], from: min(selectedEndDate, date), to: max(selectedEndDate, date)).day ?? 0
                if startDiff < endDiff {
                    selectedStartDate = date
                } else {
                    selectedEndDate = date
                }
            } else {
                selectedEndDate = date
            }
        } else {
            selectedStartDate = date
            selectedEndDate = date
        }
    }

    /// To get an array of all dates between a start date and an end date
    func getDates(from startDate: Date, to endDate: Date) -> [Date] {
        var dates: [Date] = []
        let calendar = Calendar.current
        
        // Normalize to start of day to avoid time-of-day discrepancies
        var currentDate = calendar.startOfDay(for: startDate)
        let normalizedEndDate = calendar.startOfDay(for: endDate)
        
        while currentDate <= normalizedEndDate {
            dates.append(currentDate)
            guard let nextDate = calendar.date(byAdding: .day, value: 1, to: currentDate) else { break }
            currentDate = nextDate
        }
        
        return dates
    }
}

#Preview {
    CalendarView(selectedStartDate: Date(), selectedEndDate: Date(), isMultiSelectionOn: true, onDatesSelected: { _ in })
}
