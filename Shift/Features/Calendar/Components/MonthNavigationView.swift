
import SwiftUI

struct MonthNavigationView: View {
    
    @Binding var currentMonth: Date
    
    private let calendar = Calendar.current
    
    private var monthTitle: String {
        let formatter = DateFormatter()
        
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.dateFormat = "LLLL yyyy"
        
        return formatter.string(from: currentMonth).capitalized
    }
    
    var body: some View {
        HStack {
            navigationButton(icon: "chevron.left", value: -1)
            
            Spacer()
            
            Text(monthTitle)
                .font(Typography.titleLarge)
                .foregroundStyle(AppColors.textPrimary)
                .contentTransition(.numericText())
            
            Spacer()
            
            navigationButton(icon: "chevron.right", value: 1)
        }
    }
    
    private func navigationButton(icon: String, value: Int) -> some View {
        Button {
            changeMonth(by: value)
        } label: {
            Image(systemName: icon)
                .font(Typography.headline)
                .foregroundStyle(AppColors.textPrimary)
                .frame(width: 44, height: 44)
                .background(AppColors.textPrimary.opacity(0.03))
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
    }
    
    private func changeMonth(by value: Int) {
        guard let newMonth = calendar.date(
            byAdding: .month,
            value: value,
            to: currentMonth
        ) else {
            return
        }
        
        withAnimation(.easeInOut(duration: 0.2)) {
            currentMonth = newMonth
        }
    }
}

#Preview {
    @State var currentMonth = Date()
    MonthNavigationView(currentMonth: $currentMonth)
}
