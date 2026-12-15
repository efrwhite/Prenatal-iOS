//
//  InputView.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 12/4/26.
//
import SwiftUI

struct InputView: View {
    let savedName: String
    let size: String
    let watermark: String

    @Environment(SessionState.self) private var sessionState
    @State private var blockState: InputState = InputState()
    @FocusState private var isFocused: Bool

    // The String that's in the text field is intrinsic, so no args are needed
    func onChanged() {
        // TODO Could remove (by setting the state to nil) if empty, but is that worth doing here...?
        sessionState.setBlockState(key: savedName, blockState: blockState)
    }

    var body: some View {
        // TODO Make this respect the size property somehow
        TextField(watermark, text: $blockState.inputText)
            .focused($isFocused)
            // Does not fire on initial load
            .onChange(of: blockState.inputText, initial: false) { (oldText, newText) in
                // Whenever the input is changed, it's saved into the block state
                // This works even if you type and immediately press skip or save
                if oldText != newText { // This seems redundant, but just in case...
                    onChanged()
                }
            }
            .onAppear() {
                let storedState = sessionState.blockStates[savedName] as? InputState
                if (storedState != nil) {
                    blockState = storedState!
                }
            }
            .padding()
            // Assumedly a frame would help set the right height...?
            .frame(maxWidth: .infinity)
            // Background shape likely has to vary by size (a capsule looks wrong at taller heights)
            .background(Capsule().stroke(Color.gray))
    }
}
