//
//  HeaderProfileView.swift
//  Clone_ABA-UI
//
//  Created by So Chetra on 8/9/25.
//
import SwiftUI
import Foundation

struct CustomProfileView: View {
    let image: String
    let name: String
    let subtitle: String
    let image2: String
    let image3: String
    @Binding var showQR: Bool
    var body: some View {
        HStack {
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(width: 70, height: 70)
                .clipShape(Circle())
                .overlay(
                    Circle().stroke(Color.blue, lineWidth: 2)
                )
            VStack(alignment: .leading) {
                Text(name)
                    .foregroundStyle(.white)
                    .font(.title3)
                    .fontWeight(.bold)
                
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundColor(.white)
            }
            .padding(.leading, 6)
            Spacer()
            Image(image2)
                .resizable()
                .scaledToFit()
                .frame(width: 30,height: 30)
                .padding(.horizontal,8)
            Button(action: {
                showQR.toggle()
            }){
                Image(image3)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30,height: 30)
            }
        }
        .frame(width: 380)
    }
}
