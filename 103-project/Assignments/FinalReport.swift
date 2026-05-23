//
//  FinalReport.swift
//  103-project
//
//  Created by Jonathan Heinzman on 5/23/26.
//

import SwiftUI

struct ProfessorListView: View {
    // create an array of professors (atleast 2)
    @State var professors: [Professor] = [
        Professor(fName: "Jane", lName: "Doe", phone: "123-456-7890"),
        Professor(fName: "John", lName: "Smith", phone: "098-765-4321")
    ]
    
    @State private var fName: String = ""
    @State private var lName: String = ""
    @State private var phone: String = ""
    
    // Show or not the aler -> Default: false (do not show)
    // Alert for empty fields
    @State private var showAlert: Bool = false
    // Alert for needing a different phone number
    @State private var showPhoneAlert: Bool = false

    var body: some View {
        NavigationStack {
            VStack {
                Text("Professor Directory")
                    .font(.title)
                List(professors, id: \.phone) { professor in
                    HStack {
                        Text("Professor: \(professor.lName), \(professor.fName) \n - Phone: \(professor.phone)")
                    } // END HStack
                } // END List
                VStack {
                    // Text Field to get the Student Name and Grade
                    // Button to register the Student
                    TextField("First Name", text: $fName)
                        .padding()
                    
                    TextField("Last Name", text: $lName)
                        .padding()
                    
                    TextField("Phone", text: $phone)
                        .onChange(of: phone) { oldValue, newValue in
                            phone = format(with: "XXX-XXX-XXXX", phone: newValue) // puts hyphens in the phone number
                        }
                        .padding()
                    
                    Button("Add A Professor") {
                        // Code/Logic
                        addProfessor()
                    
                    }
                }
                .padding(15)
            } // END VStack
            .navigationTitle("Add Professors")
            .navigationBarTitleDisplayMode(.inline)
            
            .alert("Invalid Input", isPresented: $showAlert) {
                Button("Got it!", role: .cancel){}
            } message: {
                Text("All fields are required.")
            }
            .alert("Invalid Phone Number", isPresented: $showPhoneAlert) {
                Button("Got it!", role: .cancel){}
            } message: {
                Text("You must have a diffent phone number than another professor.")
            }
        } // END Navigation
    } // END Body
    // MARK: - function for phone number hyphens
    func format(with mask: String, phone: String) -> String {
        let numbers = phone.replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression)
        var result = ""
        var index = numbers.startIndex
        
        for ch in mask where index < numbers.endIndex {
            if ch == "X" {
                result.append(numbers[index])
                index = numbers.index(after: index)
            } else {
                result.append(ch)
            }
        }
        return result
    }
    
    func addProfessor() {
        
        let trimmedItem = fName.trimmingCharacters(in: .whitespaces)
        let trimmedItem1 = lName.trimmingCharacters(in: .whitespaces)
        let trimmedItem2 = phone.trimmingCharacters(in: .whitespaces)
        
        
        // 1. Must not be empty
        guard !trimmedItem.isEmpty, !trimmedItem1.isEmpty, !trimmedItem2.isEmpty else {
            // Show the alert
            showAlert = true
            
            // Exit
            return
        }
        // 4. Phone number must be unique
        if professors.contains(where: { $0.phone == trimmedItem2 }) {
            showPhoneAlert = true
            return
        }
        
        let newProfessor = Professor(fName: trimmedItem, lName: trimmedItem1, phone: trimmedItem2)
        
        // 3. Add it to the list
        professors.append(newProfessor)
        
        // 4. Clear the text field
        fName = ""
        lName = ""
        phone = ""
    }
    
} // END ProfessorList View

#Preview {
    ProfessorListView()
}
