
import SwiftUI
import SwiftData

struct CourseListView: View {
    
    @Environment(\.modelContext) private var modelContex
    
    @Query private var courses: [Course]
    
    var body: some View {
        NavigationStack {
            List(courses) { course in
                NavigationLink {
                    StudentsView(course: course)
                    
                } label: {
                    HStack(alignment: .center) {
                        Text(course.name)
                            .font(Font.title)
                        Spacer()
                        Text("\(course.students.count)")
                    }
                }
            }
            .navigationTitle("Courses")
            .toolbar {
                NavigationLink {
                    AddCourseView()
                } label: {
                    Label("Add Student", systemImage: "plus")
                }
            }
        }
    }
}

#Preview {
    CourseListView()
}
