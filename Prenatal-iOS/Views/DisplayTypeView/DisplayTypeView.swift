//
//  DisplayTypeView.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 12/11/26.
//
import Algorithms
import SwiftUI
import Flow

struct DisplayTypeView<Content: View>: View {
    let displayType: DisplayType
    @ViewBuilder let content: Content

    var body: some View {
        switch displayType {
        case .singleRow:
            // The choice selector that determines the shown information
            // Keeps an explicit one-row configuration, rather than wrapping
            HStack(alignment: .center) {
                ForEach (subviews: content) { subview in
                    subview
                }
            }
            // Fixed-height Row + "infinite" height buttons = buttons as tall as their tallest sibling
            // That said, for some reason the excess interact range fails outside the HStack...
            .fixedSize(horizontal: false, vertical: true)
        case .singleColumn:
            // The choice selector that determines the shown information
            // Keeps an explicit one-row configuration, rather than wrapping
            VStack(alignment: .center) {
                ForEach (subviews: content) { subview in
                    subview
                }
            }
            .background(Rectangle().stroke(.blue)) // TODO remove
        case .wrappedRow:
            // Explicit two-axis alignment, so wrapped rows have proper relativity
            HFlow(horizontalAlignment: .center, verticalAlignment: .center) {
                ForEach (subviews: content) { subview in
                    subview
                }
            }
        case .table(let columns, let rows):
            // Max items in the table will be based on the rows and columns
            // There could be fewer, if the passed subview has fewer, but there cannot be more
            let tableItems = columns * rows
            
            Grid {
                // Split the passed view (should be grouped in some fashion) into its base views
                Group (subviews: content) { collection in
                    // Slice the collection of base views to cap its number of elements
                    let cappedCollection = collection[0..<tableItems]
                    // Loop through the collection in non-overlapping chunks of $columns views
                    // ID is necessary for SwiftUI ForEach, so simply using the ID of each 'first' view
                    ForEach (cappedCollection.chunks(ofCount: columns), id: \.first?.id) { chunk in
                        // Each chunk represents a single row, so simply populate it!
                        GridRow {
                            ForEach (chunk) { subview in
                                subview
                            }
                        }
                    }
                }
            }
        }
    }
}
