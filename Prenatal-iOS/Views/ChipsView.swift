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

    @Environment(SessionState.self) private var sessionState
    @State private var blockState: ChipsState

    let multiSelect: Bool
    let savedName: String
    let choices: [String]

    init(multiSelect: Bool, savedName: String, choices: [String]) {
        self.multiSelect = multiSelect
        self.savedName = savedName
        self.choices = choices
        blockState = ChipsState(choices: choices)
    }

    func resetSelections() {
        for choice in blockState.choices.keys {
            blockState.choices[choice] = false
        }
    }

    var body: some View {
        // Explicit two-axis alignment, so wrapped rows have proper relativity
        HFlow(horizontalAlignment: .center, verticalAlignment: .center) {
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
            }
        }
    }
}
