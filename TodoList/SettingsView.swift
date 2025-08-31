//
//  SettingsView.swift
//  TodoList
//
//  Created by Mahmoud Alame on 31.08.25.
//

import SwiftUI


    struct SettingsView: View {
        var body: some View {
            VStack(alignment: .leading, spacing: 20) {
                Text("الإعدادات")
                    .font(.title)
                    .bold()

                Text("الوضع الليلي: قيد التفعيل")
                    .foregroundColor(.gray)

                Button("إعادة تعيين المهام") {
                    print("مهمة إعادة التعيين")
                }
                .padding()
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .padding()
            .navigationTitle("الإعدادات")
        }
    }


#Preview {
    SettingsView()
}
