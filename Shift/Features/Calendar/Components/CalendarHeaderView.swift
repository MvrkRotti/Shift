
import SwiftUI

struct CalendarHeaderView: View {
    var body: some View {
        HStack {
            
            Color.clear
                .frame(width: 48, height: 48)
            
            Spacer()
            
            Text("Календарь")
                .font(Typography.titleLarge)
                .foregroundStyle(AppColors.textPrimary)
            
            Spacer()
            
            Button {
                
            } label: {
                Image(systemName: "slider.horizontal.3")
                    .font(Typography.headline)
                    .foregroundStyle(AppColors.textPrimary)
                    .frame(width: 48, height: 48)
                    .background(AppColors.textPrimary.opacity(0.04))
                    .clipShape(Circle())
            }
        }
    }
}

#Preview {
    CalendarHeaderView()
}
