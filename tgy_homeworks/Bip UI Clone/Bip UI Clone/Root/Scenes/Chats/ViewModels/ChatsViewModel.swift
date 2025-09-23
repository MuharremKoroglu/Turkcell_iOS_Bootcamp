//
//  ChatsViewModel.swift
//  Bip UI Clone
//
//  Created by Assistant on 22.09.2025.
//

import Foundation

final class ChatsViewModel {
	private(set) var chats: [Chat] = []
	
	init() {
		loadMockData()
	}
	
	private func loadMockData() {
		let now = Date()
		chats = [
            Chat(
                id: UUID(),
                title: "BiP Support",
                lastMessagePreview: "Hello! How can we help you?",
                lastMessageTime: now.addingTimeInterval(
                    -600
                ),
                unreadCount: 2
            ),
            Chat(
                id: UUID(),
                title: "John Appleseed",
                lastMessagePreview: "See you tonight.",
                lastMessageTime: now.addingTimeInterval(
                    -86400
                ),
                unreadCount: 0
            ),
            Chat(
                id: UUID(),
                title: "Family",
                lastMessagePreview: "Shared the photos.",
                lastMessageTime: now.addingTimeInterval(
                    -172800
                ),
                unreadCount: 5
            ),
            Chat(
                id: UUID(),
                title: "Office",
                lastMessagePreview: "Meeting at 2PM.",
                lastMessageTime: now.addingTimeInterval(
                    -172800
                ),
                unreadCount: 0
            )
		]
	}

	func addChat(_ chat: Chat) {
		chats.insert(chat, at: 0)
	}
}
