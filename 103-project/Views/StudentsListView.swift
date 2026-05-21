//
//  StudentsListView.swift
//  103-project
//
//  Created by Jonathan Heinzman on 5/20/26.
//

import SwiftUI

struct StudentsListView: View {
    
    @State private var studentsList: [Student] = [
        Student(name: "Jonathan", grade: 98.90),
        Student(name: "Lenin", grade: 89.90),
        Student(name: "Fernanda", grade: 60.00)
    ]
    
    @State private var newStudentName: String = ""
    @State private var newStudentGrade: String = ""
    
    var body: some View {
        VStack {
            
            Text("Average Grade: \(studentAve(students: studentsList), specifier: "%.2f")")
                .font(.title)
            
            List(studentsList, id: \.name) { student in
                Text("\(student.name) - \(student.grade, specifier: "%.2f")")
            }
            
            HStack {
                // Text Field to get the Student Name and Grade
                // Button to register the Student
                TextField("Name", text: $newStudentName)
                    .padding()
                
                TextField("Grade", text: $newStudentGrade)
                    .padding()
                
                Button("Add Student") {
                    // Code/Logic
                    
                    guard let gradeValue = Double(newStudentGrade) else { return }
                    
                    // 1. Create an object with the new student information
                    let newStudent = Student(name: newStudentName, grade: gradeValue)
                    
                    // 2. Add the new student to the studentsList
                    studentsList.append(newStudent)
                    
                    newStudentName = ""
                    newStudentGrade = ""
                }
            }
            .padding(15)
        }
    }
}

#Preview {
    StudentsListView()
}
