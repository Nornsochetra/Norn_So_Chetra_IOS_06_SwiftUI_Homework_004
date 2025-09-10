//
//  GovermentView.swift
//  Clone_ABA-UI
//
//  Created by So Chetra on 9/9/25.
//
import SwiftUI
import Foundation
struct GovermentData: Identifiable {
    var id = UUID()
    let image: String
    let title: String
}
struct GovermentView: View {
    let govermentData: [GovermentData] = [
        GovermentData(image: "NSSF", title: "U&Me Spa And"),
        GovermentData(image: "PPSHV", title: "Metfone Service"),
        GovermentData(image: "general", title: "VET Express"),
        GovermentData(image: "foreigner", title: "CamboLink 21"),
        GovermentData(image: "publicWork", title: "Manu Life")
    ]
    var body: some View {
        VStack{
            HStack{
                Text("Government Service")
                    .foregroundStyle(.white)
                    .font(.title3)
                    .fontWeight(.semibold)
                Spacer()
                Text("VIEW ALL")
                    .foregroundStyle(.white)
                    .font(.title3)
                    .fontWeight(.semibold)
            }
            .padding(.vertical,10)
            .frame(width: 370)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(govermentData) { data in
                        VStack {
                            Image(data.image)
                                .resizable()
                                .frame(width: 80, height: 80)
                                .cornerRadius(20)
                                .padding(4)
                                .background(.white)
                                .cornerRadius(20)
                            Text(data.title)
                                .font(.caption)
                                .foregroundStyle(.white)
                        }
                    }
                }
                .padding(.horizontal, 10)
            }
            .frame(width: 360,height: 140)
            .background(.white.opacity(0.6))
            .cornerRadius(15)
        }
    }
}
