//
//  InputView.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 12/4/26.
//
import SwiftUI

struct InputView: View {
    let size: String
    let savedName: String
    let watermark: String

    @Environment(SessionState.self) private var sessionState
    @State private var blockState: InputState = InputState()
    @FocusState private var isFocused: Bool

    // The String that's in the text field is intrinsic, so no args are needed
    func onChanged() {
        // TODO Could remove (by setting the state to nil) but is that worth doing here...?
        sessionState.setBlockState(key: savedName, blockState: blockState)
    }

    var body: some View {
        // The raw inclusion of Form makes the field look nice, but it scales infinitely vertically...
        //Form {
            // TODO Make this respect the size property somehow

            TextField(watermark, text: $blockState.inputText)
                .focused($isFocused)
                // Does not fire on initial load
                .onChange(of: isFocused, initial: false) { (wasFocused, isFocused) in
                    // We only want to process changes on focus loss
                    // I think the wasFocused is redundant on a bool, but just to be sure...
                    if !isFocused && wasFocused {
                        onChanged() // TODO This works on pressing Enter but not on pressing "Save my note"...
                    }
                }
                .onAppear() {
                    let storedState = sessionState.blockStates[savedName] as? InputState
                    if (storedState != nil) {
                        blockState = storedState!
                    }
                }
        //}
    }
}
