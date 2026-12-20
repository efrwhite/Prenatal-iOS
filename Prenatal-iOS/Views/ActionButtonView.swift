//
//  ActionButtonView.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 10/30/26.
//
import SwiftUI

struct ActionButtonView: View {

    let actionButton: ActionButton // TODO maybe this can be ascertained from state instead of passed?

    @Environment(SessionState.self) private var sessionState

    var body: some View {
        VStack {
            getButton()
                .buttonStyle(TabledFilledStyle())
            Text(actionButton.subscriptText ?? "") // TODO May be a nicer way to check for this?
        }
    }

    @ViewBuilder private func getButton() -> some View {
        switch actionButton.type {
        case .next:
            Button(action: sessionState.nextPage) {
                Text(actionButton.text)
            }
        case .skipOrNext:
            HStack {
                Button(action: sessionState.skip) {
                    Text("Skip")
                }
                Button(action: sessionState.nextPage) {
                    Text(actionButton.text)
                }
            }
        case .customOrNext:
            HStack {
                if (actionButton.customText != nil) {
                    Button(action: { sessionState.goToPage(newPage: actionButton.customDestination) }) {
                        Text(actionButton.customText!)
                    }
                }
                Button(action: sessionState.nextPage) {
                    Text(actionButton.text)
                }
            }
        case .custom:
            Button(action: { sessionState.goToPage(newPage: actionButton.destination) }) {
                Text(actionButton.text)
            }
        case .finish:
            Button(action: sessionState.reset) {
                Text(/*actionButton.text*/"Reset") // TODO change the text ofc
            }
        }
    }
}
