
import SwiftUI

struct CalendarDayCell: View {
    let date: Date
    
    let currentMonth: Date
    
    //MARK: colored dots under date
    let markers: [Color]
    
    @Binding var selectedDate: Date
    
    private let calendar = Calendar.current
    
    private var isToday: Bool {
        calendar.isDateInToday(date)
    }
    
    private var isSelected: Bool {
        calendar.isDate(date, inSameDayAs: selectedDate)
    }
    
    private var isCurrentMonth: Bool {
        calendar.isDate(date, equalTo: currentMonth, toGranularity: .month)
    }
    
    private var dayNumber: Int {
        calendar.component(.day, from: date)
    }
    
    var body: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                selectedDate = date
            }
        } label: {
            VStack(spacing: 5) {
                //MARK: Day number
                ZStack {
                    if isSelected {
                        Circle()
                            .fill(AppColors.primaryGreen.opacity(0.13))
                            .frame(width: 58, height: 58)
                    }
                    
                    Circle()
                        .fill(isSelected ? AppColors.primaryGreen : Color.clear)
                        .frame(width: 44, height: 44)
                    
                    if isToday && !isSelected {
                        Circle()
                            .stroke(AppColors.primaryGreen, lineWidth: 1.5)
                            .frame(width: 44, height: 44)
                    }
                    
                    Text("\(dayNumber)")
                        .font(.system(size: 17, weight: isSelected ? .semibold : .regular))
                        .foregroundStyle(dayTextColor)
                }
                .frame(height: 58)
                
                //MARK: AActivity markers
                HStack(spacing: 4) {
                    ForEach(Array(markers.enumerated()), id: \.offset) { _, color in
                        Circle()
                            .fill(color)
                            .frame(width: 6, height: 6)
                    }
                }
                .frame(height: 6)
            }
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(
            date.formatted(
                .dateTime
                    .day()
                    .month(.wide)
                    .locale(Locale(identifier: "ru_RU"))
            )
        )
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
    
    private var dayTextColor: Color {
        if isSelected {
            return AppColors.surface
        }
        
        if isCurrentMonth {
            return AppColors.textPrimary
        }
        
        return AppColors.textSecondary.opacity(0.45)
    }
}

