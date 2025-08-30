//
//  RegistrationSwiftUIView.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 30.08.2025.
//

import SwiftUI
import UIKit

struct RegistrationSwiftUIView: View {
    
    private let viewModel: UserInformationSharedViewModel
    
    init(viewModel: UserInformationSharedViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        
        ScrollView(.vertical,showsIndicators: false) {
            VStack(spacing: 20) {
                
                VStack(spacing: 12) {
                    
                    if let userImage = viewModel.userInformation.image {
                        
                        Image(uiImage: userImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 140, height: 140)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.teal, lineWidth: 4))
                            .shadow(radius: 5)
                        
                    } else {
                        
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .frame(width: 140, height: 140)
                            .foregroundColor(.gray.opacity(0.6))
                            .shadow(radius: 5)
                        
                    }
                    
                    Text(viewModel.fullName.isEmpty ? "N/A" : viewModel.fullName)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text(viewModel.userInformation.gender?.genderTitle ?? "N/A")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    Text(viewModel.formattedDateOfBirth)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.top, 20)
                
                VStack(spacing: 16) {
                    
                    InfoCard(title: "Contact Information", rows: [
                        ("📱 Phone", viewModel.userInformation.phoneNumber ?? "N/A"),
                        ("✉️ Email", viewModel.userInformation.email ?? "N/A"),
                        ("🏠 Address", viewModel.userInformation.homeAddress ?? "N/A")
                    ])
                    
                    InfoCard(title: "Physical Information", rows: [
                        ("📏 Height", "\(viewModel.userInformation.height ?? 0) cm"),
                        ("⚖️ Weight", "\(viewModel.userInformation.weight ?? 0) kg"),
                        ("🩺 BMI", viewModel.bmi.map { String(format: "%.1f (%@)", $0.value, $0.category) } ?? "N/A"),
                        ("🩸 Blood Type", (viewModel.userInformation.antigenType?.antigenTitle ?? "N/A") + " " + (viewModel.userInformation.rhFactor?.rhFactorTitle ?? "N/A")),
                        ("💊 Medical History", viewModel.userInformation.medicalHistory ?? "N/A")
                    ])
                    
                    InfoCard(title: "Workout Information", rows: [
                        ("🎯 Goal", viewModel.userInformation.workoutGoal?.goalTitle ?? "N/A"),
                        ("📅 Days", viewModel.workoutDays),
                        ("⏱️ Duration", "\(viewModel.userInformation.workoutDuration ?? 0) min")
                    ])
                    
                }.padding(.horizontal)
                
                Spacer()
                
            }.padding(.bottom, 30)
            
        }.overlay(alignment: .center) {
            
            AnimationUIViewRepresentable(
                animationName: "final_animation",
                loopMode: .playOnce
            ).allowsHitTesting(false)
            
        }
        
    }
}

struct InfoCard: View {
    let title: String
    let rows: [(String, String)]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .padding(.bottom, 4)
            
            ForEach(rows, id: \.0) { row in
                HStack {
                    Text(row.0)
                        .foregroundColor(.secondary)
                    Spacer()
                    Text(row.1)
                        .fontWeight(.medium)
                        .multilineTextAlignment(.trailing)
                }
                Divider().padding(.vertical, 4)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.5), radius: 5, x: 0, y: 3)
        )
    }
}
