//
//  AboutView.swift
//  TodoList
//
//  Created by Mahmoud Alame on 31.08.25.
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("مرحباً!")
                .font(.largeTitle)
                .bold()

            Text("أنا تطبيق صنعه سامي أثناء تعلمه تطوير iOS.")
                .multilineTextAlignment(.center)
                .padding()

            Image(systemName: "swift")
                .font(.system(size: 60))
                .foregroundColor(.orange)

            Text("شكراً لك على استخدامك هذا التطبيق!")
                .italic()
        }
        .navigationTitle("عن التطبيق")
        .padding()
    }
}

#Preview {
    AboutView()
}
