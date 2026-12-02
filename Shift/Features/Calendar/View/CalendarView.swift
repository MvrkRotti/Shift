
import SwiftUI

struct CalendarView: View {
    @State private var currentMonth = Date()
    
    var body: some View {
        VStack(spacing: 24) {
            CalendarHeaderView()
            
            MonthNavigationView(currentMonth: $currentMonth)
            Spacer()
        }
        .padding(.horizontal, 24)
    }
}

#Preview {
    CalendarView()
}
