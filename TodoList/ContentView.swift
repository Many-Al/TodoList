//
//  ContentView.swift
//  TodoList
//
//  Created by Mahmoud Alame on 31.08.25.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("tasks") private var tasksData = "[]"
    @State private var tasks: [String] = []

    var body: some View {
        NavigationView {
            VStack {
                List {
                    ForEach(tasks, id: \.self) { task in
                        HStack {
                            if task.contains("تعلم") || task.contains("بناء") {
                                Image(systemName: "book")
                            } else if task.contains("نشر") {
                                Image(systemName: "rocket")
                            } else {
                                Image(systemName: "pencil")
                            }
                            Text(task)
                        }
                    }
                    .onDelete(perform: deleteTasks)
                }

                // زر للتنقل إلى شاشة تعريف التطبيق
                NavigationLink(destination: AboutView()) {
                    Text("عن التطبيق")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .padding(.horizontal)
                }
                NavigationLink(destination: SettingsView()) {
                            
                                Text("الإعدادات")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .padding(.horizontal)
                }
                Button("أضف مهمة") {
                    let newTask = "أزور العائلة"
                    tasks.append(newTask)
                    saveTasks()
                }
                .font(.title2)
                .frame(maxWidth: .infinity)
                .padding(.horizontal)
                .padding(.vertical, 15)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(15)
                .padding(.horizontal)
            }
            .navigationTitle("قائمة المهام")
            .toolbar {
                EditButton()
            }
            .onAppear {
                loadTasks()
            }
        }
        // دعم اتجاه النص العربي
        .environment(\.layoutDirection, .rightToLeft)
    }

    // حفظ المهام
    func saveTasks() {
        if let encoded = try? JSONEncoder().encode(tasks) {
            tasksData = String(data: encoded, encoding: .utf8) ?? "[]"
        }
    }

    // تحميل المهام
    func loadTasks() {
        if
            let data = tasksData.data(using: .utf8),
            let decoded = try? JSONDecoder().decode([String].self, from: data)
        {
            tasks = decoded
        } else {
            tasks = []
        }
    }

    // حذف المهام
    func deleteTasks(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
        saveTasks()
    }
}



    


#Preview {
    ContentView()
}
