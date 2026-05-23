//
//  ShoppingListView.swift
//  103-project
//
//  Created by Jonathan Heinzman on 5/16/26.
//

import SwiftUI

struct ShoppingListView: View {
    
    @State private var shoppingList: [String] = ["Eggs", "Bacon", "Bread", "Milk"]
    @State private var newItem: String = ""
    
    // Show or not the aler -> Default: false (do not show)
    @State private var showAlert: Bool = false
    
    var body: some View {
        NavigationStack {
            
            // MARK: -Main Stack
            VStack {
                
                List(shoppingList, id: \.self) { listItem in
                    Text(listItem)                    
                }
                
                HStack {
                    TextField("Add a new Item...", text: $newItem)
                        .padding()
                    
                    Button {
                        // Call the function
                        addItem()
                        
                        // Code/Logic to add the item
                        // 1. Add the new item to the shoping list
                        //shoppingList.append(newItem)
                        // 2. Clear the text field
                        //newItem = ""
                    } label: {
                        Image(systemName: "arrowshape.up.circle.fill")
                            .padding()
                            .font(.largeTitle)
                    }
                    
                        
                }
                
            } // END: Main Stack
            .navigationTitle("Add Item")
            .navigationBarTitleDisplayMode(.inline)
            
            .toolbar{
                Menu {
                    //options
                    Button("Sort A -> Z"){
                        //code/logic
                        shoppingList.sort(by: <)
                    }
                    Button("Reversed Order"){
                        //code/logic
                        shoppingList.reverse()
                    }
                } label: {
                    Image(systemName: "arrow.up.arrow.down.circle")
                }
                
            }// END: toolbar
            
            .alert("Error", isPresented: $showAlert) {
                Button("Got it!", role: .cancel){}
            } message: {
                Text("You can't add an empty item or an item that already exists in the list")
            }
        } // END: NavigationStack
    } // END: body
    func addItem(){
        
        let trimmedItem = newItem.trimmingCharacters(in: .whitespaces)
        
        // 1. Must not be empty
        guard !trimmedItem.isEmpty else {
            // Show the alert
            showAlert = true
            
            // Exit
            return
        }
        
        // 2. Must be unique
        guard !shoppingList.contains(where:{ $0.lowercased() == trimmedItem.lowercased() }) else { return }
        
        // 3. Add it to the list
        shoppingList.append(trimmedItem)
        
        // 4. Clear the text field
        newItem = ""
    }
    
} // END: ShoppingListView

#Preview {
    ShoppingListView()
}
