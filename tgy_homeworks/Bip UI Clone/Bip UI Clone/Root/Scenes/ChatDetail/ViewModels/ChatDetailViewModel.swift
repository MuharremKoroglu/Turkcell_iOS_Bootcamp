//
//  ChatDetailViewModel.swift
//  Bip UI Clone
//
//  Created by Assistant on 22.09.2025.
//

import Foundation

final class ChatDetailViewModel {
    
	let chat: Chat
    
    var messagesCount: Int { messages.count }
    
    private(set) var messages: [Message] = []
	
	init(chat: Chat) {
		self.chat = chat
		loadMockMessages()
	}
	
	private func loadMockMessages() {
		let now = Date()
		messages = [
            Message(
                id: UUID(),
                chatId: chat.id,
                text: "Hello!",
                date: now.addingTimeInterval(
                    -7200
                ),
                isIncoming: true
            ),
            Message(
                id: UUID(),
                chatId: chat.id,
                text: "Hi, how are you?",
                date: now.addingTimeInterval(
                    -7100
                ),
                isIncoming: false
            ),
            Message(
                id: UUID(),
                chatId: chat.id,
                text: "We are testing the chat detail screen.",
                date: now.addingTimeInterval(
                    -7000
                ),
                isIncoming: true
            ),
            Message(
                id: UUID(),
                chatId: chat.id,
                text: "Looks good!",
                date: now.addingTimeInterval(
                    -6900
                ),
                isIncoming: false
            )
		]
	}

    func message(at index: Int) -> Message {
        return messages[index]
    }

    func addOutgoingMessage(text: String) {
        let new = Message(
            id: UUID(),
            chatId: chat.id,
            text: text,
            date: Date(),
            isIncoming: false
        )
        messages.append(new)
    }
}
