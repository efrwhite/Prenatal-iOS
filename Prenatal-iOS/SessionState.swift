//
//  SessionState.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 10/28/26.
//
import SwiftUI
import DequeModule

@Observable
class SessionState {

    // Already immutable
    let session: Session

    // Should only be set by methods here
    private(set) var page: SessionPage

    // Can be read freely, and in theory could be set freely, but need to ensure pages are set as well
    private(set) var blockStates: [String:PageBlockState] = [:]

    // Only used internally, to track pages of blocks when skipping
    private var blockStatePages: [String:Int] = [:]

    // TODO This assumes listen() remains; will it?
    private(set) var isListening = false

    private var history: Deque<Int>

    init(session: Session) {
        self.session = session
        self.history = Deque(minimumCapacity: self.session.pages.count)
        page = self.session.pages.first!
    }

    // There's gotta be a better way to do this
    func reset() {
        page = session.pages.first!
        history.removeAll(keepingCapacity: true)
        blockStates.removeAll(keepingCapacity: true)
        blockStatePages.removeAll(keepingCapacity: true)
        isListening = false
    }

    func previousPage() {
        if let destination = history.popFirst() {
            page = session.pages[destination]
            isListening = false
        }
    }

    func skip() {
        for skipEntry in blockStatePages.filter( { entry in entry.value == page.id } ) {
            let skipKey = skipEntry.key
            blockStates.removeValue(forKey: skipKey)
            blockStatePages.removeValue(forKey: skipKey)
        }
        nextPage()
    }

    func nextPage() {
        goToPage(newPage: page.id + 1)
    }

    func goToPage(newPage: Int?) {
        if let newPageUnwrapped = newPage {
            goToPage(newPage: newPageUnwrapped)
        }
    }

    func goToPage(newPage: Int) {
        let newPageId = newPage - 1 // Pages are 1-indexed in the JSON
        if (newPageId < session.pages.count) {
            history.prepend(page.id - 1) // Assuming page number and index are correlated; should we?
            page = session.pages[newPageId]
            isListening = false
        }
    }

    // Dummy for demo purposes, not sure if this is really the play
    func listen() {
        isListening = !isListening
    }

    func setBlockState(key: String, blockState: PageBlockState) {
        blockStates[key] = blockState
        blockStatePages[key] = page.id
    }

}
