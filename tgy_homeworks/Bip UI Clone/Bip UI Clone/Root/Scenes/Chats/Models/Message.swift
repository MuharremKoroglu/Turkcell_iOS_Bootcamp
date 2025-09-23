//
//  Message.swift
//  Bip UI Clone
//
//  Created by Assistant on 22.09.2025.
//

import Foundation

struct Message: Identifiable, Equatable {
    
	let id: UUID
	let chatId: UUID
	let text: String
	let date: Date
	let isIncoming: Bool
    
}
