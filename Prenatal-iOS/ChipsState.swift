//
//  ChipsState.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 10/29/26.
//
import SwiftUI
import OrderedCollections

@Observable
class ChipsState: PageBlockState {

    // Keys are the choices from the PageBlock, values are whether they are selected
    var choices: OrderedDictionary<String, Bool>

    init(choices: [String]) {
        // Populate the dictionary with the provided keys, all assumed false
        self.choices = OrderedDictionary(uniqueKeysWithValues: choices.map { ($0, false) })
    }

    // '=' shorthand for declaring this getter seems to fail due to reliance on an instance variable
    var description: String {
        get {
            // Reduces the dict to only ones that are true (e.g. selected) and then returns a concatenated string of any results
            choices.filter { $0.value }.keys.joined(separator: ", ")
        }
    }
    
    // Returns a Binding that can be used to get/set a single key's value inside the dictionary
    // (Ordered)Dictionary can't comply with MutableSet, so $ notation is not an option
    func toValueBinding(key: String) -> Binding<Bool> {
        .init(
            // In theory a non-existent key shouldn't be retrieved, but...
            get: { self.choices[key] ?? false },
            set: { self.choices[key] = $0 }
        )
    }
}
