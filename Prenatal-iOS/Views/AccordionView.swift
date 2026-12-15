//
//  AccordionView.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 12/1/26.
//
import SwiftUI

struct AccordionView: View {

    let displayType: DisplayType
    let choices: [AccordionChoice]
    let defaultElements: [PageBlock]

    // Scales based on user-selected text size; can't be static (fails in runtime)
    // body used as the baseline arbitrarily here, but that sounds fine...?
    @ScaledMetric(relativeTo: .body) var scaledMargin = SessionView.margin // Can't go in environment itself, sadly

    @State var currentChoice: AccordionChoice? = nil
    @State private var maxCardHeight: CGFloat = 0

    func onPressed(choice: AccordionChoice) {
        if currentChoice == choice {
            currentChoice = nil
        }
        else {
            currentChoice = choice
        }
    }

    var body: some View {
        DisplayTypeView(displayType: displayType) {
            ForEach (choices) { choice in
                // A manually-created binding, since toggle state is temporary and shared
                let selected = Binding<Bool>(
                    get: { currentChoice == choice },
                    set: { currentChoice = $0 ? choice : nil }
                )

                Toggle(choice.label, isOn: selected)
                    .toggleStyle(TabledToggleButtonStyle() {
                        DisplayTypeSubview(displayType: displayType) {
                            // Spacers seem to be necessary, or else the stretched space isn't clickable
                            Spacer()
                            Text("TODO").bold() // TODO replace with icon?
                            Text(choice.label) // TODO this wraps too much for some reason
                            //.fixedSize(horizontal: false, vertical: true)
                            //.multilineTextAlignment(.center)
                            //.padding()
                            //.minimumScaleFactor(0.5)
                            //.lineLimit(2)
                            Spacer()
                        }
                    })
            }
        }
        // Fixed-height Row + "infinite" height buttons = buttons as tall as their tallest sibling
        // That said, for some reason the excess interact range fails outside the HStack...
        .fixedSize(horizontal: false, vertical: true)

        // Spacer between the choices and information
        Spacer().frame(height: scaledMargin) // Will be this height, not infinite

        // The shown information (either from a chosen choice, or the default)
        // Docs say to use sections to group items in a LazyVStack,
        // though admittedly I'm not 100% sure this is what they meant...
        Section {
            // TODO This is incredibly similar to SessionView; can we modularize it?
            ForEach(currentChoice?.elements ?? defaultElements) { element in
                PageBlockView(block: element)
                Spacer().frame(height: scaledMargin) // Will be this height, not infinite
            }
        }
    }
}
