//
//  InputState.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 12/4/26.
//
import SwiftUI
import OrderedCollections

@Observable
class InputState: PageBlockState {

    var inputText: String = ""

    // = shorthand for declaring this getter seems to fail due to reliance on an instance variable
    var description: String {
        get {
            // Redundant, but this makes it work read-only via the Protocol
            inputText
        }
    }
}
