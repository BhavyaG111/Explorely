//
//  Extensions.swift
//  Explorely
//
//  Created by Bhavya on 02/12/26.
//

import Foundation
import SwiftUI

extension String {
    
    var isEmailValid : Bool {
        let emailRegex = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return self.range(
            of: emailRegex,
            options: .regularExpression
        ) != nil
    }
    
    func toDate(format: DateFormat) -> Date {
        let formatter = DateFormatter()
        formatter.dateFormat = format.rawValue
        // Always set the locale to prevent issues with 12/24-hour user settings
        formatter.locale = Locale(identifier: "en_US_POSIX")
        // Optional: Specify timezone if the string doesn't include one
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        return formatter.date(from: self) ?? Date()
    }
}


extension Date {
    
    var isToday: Bool {
        return Calendar.current.isDateInToday(self)
    }
    
    /// Returns the full month name (e.g., "December")
        var monthName: String {
            self.formatted(.dateTime.month(.wide))
        }
        
        /// Returns the year as a string (e.g., "2026")
        var yearString: String {
            self.formatted(.dateTime.year())
        }
        
        /// Returns the day of the month (e.g., "15")
        var dayString: String {
            self.formatted(.dateTime.day())
        }
    
    /// Returns the integer values if you need them for calculations
      var components: (year: Int, month: Int, day: Int) {
          let comps = Calendar.current.dateComponents([.year, .month, .day], from: self)
          return (comps.year ?? 0, comps.month ?? 0, comps.day ?? 0)
      }
    
    func nextMonth() -> Date? {
        Calendar.current.date(byAdding: .month, value: 1, to: self)?.startOfMonth()
     }
     
     // Optional: Get the exact start of the previous month (e.g., Nov 1 at 00:00:00)
     func startOfPreviousMonth() -> Date? {
         guard let currentMonthStart = self.startOfMonth() else { return nil }
         return Calendar.current.date(byAdding: .month, value: -1, to: currentMonthStart )
     }
    
    // Optional: Get the exact end of the previous month (e.g., Nov 30 at 00:00:00)
    func endOfPreviousMonth() -> Date? {
        guard let currentMonthStart = self.startOfMonth() else { return nil }
        return Calendar.current.date(byAdding: .day, value: -1, to: currentMonthStart)

    }
    
    // Optional: Get the exact start of the previous month (e.g., Nov 1 at 00:00:00)
    func startOfNextMonth() -> Date? {
        guard let nextMonth = nextMonth() else { return nil }
        return Calendar.current.dateInterval(of: .month, for: nextMonth)?.start
    }
    
    ///  Get number of days in the given month
    var dayOfMonth: Int {
        let startDate = startOfMonth()
        return Calendar.current.range(of: .day, in: .month, for: startDate ?? self)?.count ?? 0
    }
    
    ///  Get Start Date of the Month
    func startOfMonth() -> Date? {
        let components = Calendar.current.dateComponents([.year, .month], from: self)
        return Calendar.current.date(from: components)
    }
    
    ///  Get End Date of the Month
    func endOfMonth() -> Date? {
        return Calendar.current.date(byAdding: DateComponents(month: 1, day: -1), to: self.startOfMonth() ?? Date())
    }
 
    ///  day of the week (e.g., Sunday = 1, Monday = 2) that the month starts on, extract the .weekday component from that start date:
    var weekdayOfStartDateOfMonth: Int {
        return Calendar.current.component(.weekday, from: self)
    }
    
    /// To get Date Before Given Days
    func getDateBeforeDays(days: Int) -> Date? {
        return Calendar.current.date(byAdding: .day, value: -days, to: self)
    }
    
    /// To get Date after  Given Days
    func getDateAfterDays(days: Int) -> Date? {
        return Calendar.current.date(byAdding: .day, value: days, to: self)
    }
    
    func isBetween(_ startDate: Date, and endDate: Date) -> Bool {
        return (startDate.compare(self) == .orderedAscending) && (endDate.compare(self) == .orderedDescending)
    }
    
    func isBetweenOrEqual(_ startDate: Date, and endDate: Date) -> Bool {
        return (startDate.compare(self) == .orderedAscending) || (startDate.compare(self) == .orderedSame) && (endDate.compare(self) == .orderedDescending) || (endDate.compare(self) == .orderedSame)
    }
    
    func dates(from startDate: Date, through endDate: Date) -> [Date] {
        let components = Calendar.current.dateComponents([ .year, .month, .day], from: startDate)
        let start = Calendar.current.date(from: components) ?? startDate
        let endComponents = Calendar.current.dateComponents([ .year, .month, .day], from: endDate)
        let end = Calendar.current.date(from: endComponents) ?? endDate
            guard start <= end else { return [] }
            
            var dates: [Date] = []
            var current = start
            
            while current <= end {
                dates.append(current)
                guard let next = Calendar.current.date(byAdding: .day, value: 1, to: current) else { break }
                current = next
            }
            return dates
        }
    
    func calendarDaysBetween(start: Date, end: Date) -> Int {
        let calendar = Calendar.current
        let startOfDay1 = calendar.startOfDay(for: start)
        let startOfDay2 = calendar.startOfDay(for: end)
        
        let components = calendar.dateComponents([.day], from: startOfDay1, to: startOfDay2)
        return components.day ?? 0
    }
    
    
    /// To Get Date String from Date with given date format
    func toDateString(with format: DateFormat) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format.rawValue // e.g., "2026-12-16"
        // Optional: Set locale to prevent unexpected 12/24-hour overrides on user devices
        formatter.locale = Locale(identifier: "en_US_POSIX")
        let dateString = formatter.string(from: self)
        return dateString
    }
        
}
