//
//  ProfessorModel.swift
//  103-project
//
//  Created by Jonathan Heinzman on 5/23/26.
//

import Foundation

class Professor {
    // Attributes
    var fName: String
    var lName: String
    var phone: String
    
    //Initializer
    init(fName: String, lName: String, phone: String) {
        self.fName = fName
        self.lName = lName
        self.phone = phone
    }
}
