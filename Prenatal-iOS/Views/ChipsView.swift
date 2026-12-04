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

    func resetSelections(blockState: ChipsState) {
        for choice in blockState.choices.keys {
            blockState.choices[choice] = false
        }
    }

    func onPressed(choice: String) {
        guard let wasSelected = blockState.choices[choice] else {
            // Shouldn't happen, but we're in an external func so let's make sure
            return
        }
        if wasSelected {
            blockState.choices[choice] = false
        }
        else {
            if !multiSelect {
                resetSelections(blockState: blockState)
            }
            blockState.choices[choice] = true
        }
        sessionState.setBlockState(key: savedName, blockState: blockState)
    }

    var body: some View {
        // Explicit two-axis alignment, so wrapped rows have proper relativity
        HFlow(horizontalAlignment: .center, verticalAlignment: .center) {
            ForEach (blockState.choices.keys, id: \.self) { choice in
                // It's seemingly not possible to ForEach key,value pairs, so we need to re-get the value
                let isSelected = blockState.choices[choice]!
                let textColor = isSelected ? Color.white : Color.black
                let bgColor = isSelected ? Color.blue : Color.gray
                
                Button(action: { onPressed(choice: choice) }) {
                    Text(choice)
                        .fixedSize(horizontal: false, vertical: true)
                        .multilineTextAlignment(.center)
                        .padding()
                        .frame(height: 40)
                        .foregroundStyle(textColor)
                        .background(RoundedRectangle(cornerRadius: 4).fill(bgColor))
                }
            }
        }.onAppear() {
            let storedState = sessionState.blockStates[savedName] as? ChipsState
            if (storedState != nil) {
                blockState = storedState!
            }
        }
    }
}
