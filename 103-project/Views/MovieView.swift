//
//  MovieView.swift
//  103-project
//
//  Created by Jonathan Heinzman on 5/18/26.
//


/*
 Exercise: My Favorite Movies List
 1. Create a View where you display 2 Favorite Movies.
 2. The movies should be stored in a Set (don’t user array).
 3. Use a List to display the Movies
 4. Add a Text Field and a Button to add more Movies to your list.
 */

import SwiftUI

struct MovieView: View {
    @State private var favMoviesSet: Set<String> = ["Saving Private Ryan", "Mission Impossible", "Back to the Future", "We were Soldiers", "Interstellar"]
    
    @State private var newMovie: String = ""
    
    var body: some View {
        Text("My Favorite Movies")
            .font(.largeTitle)
        
        List(Array(favMoviesSet), id: \.self) { movie in
            Text(movie)
            
        }
        
        HStack {
            TextField("Add a new Movie...", text: $newMovie)
                .padding()
            
            Button {
                
                addMovie()
                
            } label: {
                Image(systemName: "arrowshape.up.circle.fill")
                    .padding()
                    .font(.largeTitle)
            }
        }
        
    }
    func addMovie(){
        
        let trimmedItem = newMovie.trimmingCharacters(in: .whitespaces)
        
        // 1. Must not be empty
        guard !trimmedItem.isEmpty else { return }
        
        // 2. Must be unique
        
        // 3. Add it to the list
        favMoviesSet.insert(trimmedItem)
        
        // 4. Clear the text field
        newMovie = ""
    }
}
#Preview {
    MovieView()
}
