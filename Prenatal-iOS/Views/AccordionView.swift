//
//  AccordionView.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 12/1/26.
//
import SwiftUI

struct AccordionView: View {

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
        // The choice selector that determines the shown information
        // Keeps an explicit one-row configuration, rather than wrapping
        HStack(alignment: .center) {
            ForEach (choices) { choice in
                // It's seemingly not possible to ForEach key,value pairs, so we need to re-get the value
                let isSelected = currentChoice == choice
                let textColor = isSelected ? Color.white : Color.black
                let bgColor = isSelected ? Color.blue : Color.gray

                Button(action: { onPressed(choice: choice) }) {
                    VStack {
                        Text("TODO").bold() // TODO replace with icon?
                        Text(choice.label) // TODO this doesn't wrap for some reason
                            //.fixedSize(horizontal: false, vertical: true)
                            //.multilineTextAlignment(.center)
                            //.padding()
                            //.minimumScaleFactor(0.5)
                            //.lineLimit(2)
                    }
                    .padding()
                    // Keeps all item heights equal to the tallest item's height
                    .background {
                        GeometryReader { proxy in
                            Color.clear.preference(
                                key: AccordionCardHeight.self,
                                value: proxy.size.height
                            )
                        }
                    }
                    .onPreferenceChange(AccordionCardHeight.self) {
                        maxCardHeight = $0
                    }
                    // Keeps all item widths even (and applies above height)
                    .frame(maxWidth: .infinity, maxHeight: maxCardHeight)
                    .foregroundStyle(textColor)
                    .background(RoundedRectangle(cornerRadius: 4).fill(bgColor))
                }
            }
        }

        // Spacer between the choices and information
        Spacer().frame(height: scaledMargin) // Will be this height, not infinite

        // The shown information (either from a chosen choice, or the default)
        // Docs say to use sections to group items in a LazyVStack,
        // though admittedly I'm not 100% sure this is what they meant...
        Section {
            ForEach(currentChoice?.elements ?? defaultElements) { element in
                PageBlockView(block: element)
            }
        }
    }
}

struct AccordionCardHeight: PreferenceKey {
    static var defaultValue: CGFloat = 60 // Arbitrary

    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = max(value, nextValue())
    }
}
