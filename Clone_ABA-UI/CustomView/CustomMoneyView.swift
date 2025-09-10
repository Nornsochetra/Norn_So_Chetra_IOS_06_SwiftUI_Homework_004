//
//  CustomMoneyView.swift
//  Clone_ABA-UI
//
//  Created by So Chetra on 8/9/25.
//
import Foundation
import SwiftUI

struct CustomMoneyView: View {
    @State private var isShow: Bool = false
    var body: some View {
        VStack(alignment: .leading,spacing: 10) {
            HStack {
                Text("100.00$")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .blur(radius: isShow ? 0 : 3.5)
                Button(action: {
                    isShow.toggle()
                }){
                    Rectangle()
                        .frame(width: 25,height: 25)
                        .foregroundStyle(.cyan)
                        .cornerRadius(5)
                        .overlay {
                            Image(systemName: isShow ? "eye.circle" : "eye.slash.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 15,height: 15)
                                .foregroundStyle(.white)
                        }
                }
            }
            HStack {
                Text("Default")
                    .foregroundStyle(.white)
                    .font(.caption)
                    .padding(.horizontal,15)
                    .padding(.vertical,5)
                    .background(.cyan)
                    .cornerRadius(3)
                Text("Saving")
                    .foregroundStyle(.white)
                    .font(.caption)
                    .padding(.horizontal,15)
                    .padding(.vertical,5)
                    .cornerRadius(3)
            }
            Spacer()
            HStack {
                Image("receive-circle")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20,height: 20)
                Text("Receive money")
                    .foregroundStyle(.white)
                    .font(.subheadline)
                Image("send-circle")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20,height: 20)
                Text("Send money")
                    .foregroundStyle(.white)
                    .font(.subheadline)
            }
        }
        .padding()
        .frame(width: 360, height: 180, alignment: .leading)
        .background(.white.opacity(0.6))
        .cornerRadius(15)
        .padding()
    }
}
