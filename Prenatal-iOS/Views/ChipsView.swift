//
//  ChipsView.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 10/29/26.
//
import SwiftUI
import OrderedCollections
import Flow

struct ChipsView: View {

    let savedName: String
    let displayType: DisplayType
    let choices: [String]
    let multiSelect: Bool
    
    @Environment(SessionState.self) private var sessionState
    @State private var blockState : ChipsState

    // Initializer is necessary because blockState cannot be assigned referencing choices inline
    init(savedName: String, displayType: DisplayType, choices: [String], multiSelect: Bool) {
        self.savedName = savedName
        self.displayType = displayType
        self.choices = choices
        self.multiSelect = multiSelect

        blockState = ChipsState(choices: choices)
    }

    func resetSelections() {
        for choice in blockState.choices.keys {
            blockState.choices[choice] = false
        }
    }

    var body: some View {
        DisplayTypeView(displayType: displayType) {
            ForEach (blockState.choices.keys, id: \.self) { choice in
                let selected = blockState.toValueBinding(key: choice)
                Toggle(choice, isOn: selected)
                    // Does not fire on initial load
                    .onChange(of: selected.wrappedValue, initial: false) { (wasSelected, isSelected) in
                        // I think the wasSelected is redundant on a bool, but just to be sure...
                        if isSelected && !wasSelected && !multiSelect {
                            resetSelections()
                            blockState.choices[choice] = true
                        }
                        // TODO since this can update dynamically, perhaps only store if not stored yet?
                        sessionState.setBlockState(key: savedName, blockState: blockState)
                    }
                    .toggleStyle(ToggleButtonStyle() { Text(choice) })
            }
        }.onAppear() {
            let storedState = sessionState.blockStates[savedName] as? ChipsState
            if (storedState != nil) {
                blockState = storedState!
            } else {
                blockState = ChipsState(choices: choices)
            }
        }
    }
}
