//
//  Chat.swift
//  Bip UI Clone
//
//  Created by Assistant on 22.09.2025.
//

import Foundation

struct Chat: Identifiable, Equatable {
    
	let id: UUID
	let title: String
	let lastMessagePreview: String
	let lastMessageTime: Date
	let unreadCount: Int
	
	var avatarInitials: String {
		return String(title.prefix(2)).uppercased()
	}
    
}
