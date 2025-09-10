//
//  FavouriteView.swift
//  Clone_ABA-UI
//
//  Created by So Chetra on 9/9/25.
//
import Foundation
import SwiftUI

struct FavouriteData: Identifiable{
    var id = UUID()
    let color: Color
    let shortName: String
    let name: String
}

struct FavouriteView: View {
    let favouriteData: [FavouriteData] = [
        FavouriteData(color: .blue, shortName: "SC", name: "So Chetra"),
        FavouriteData(color: .orange, shortName: "KL", name: "Kimlong"),
        FavouriteData(color: .cyan, shortName: "KD", name: "Kouern Doch"),
        FavouriteData(color: .pink, shortName: "KS", name: "Kimson"),
        FavouriteData(color: .red, shortName: "PL", name: "Phallin"),
        FavouriteData(color: .purple, shortName: "SN", name: "Sovannara"),
        FavouriteData(color: .green, shortName: "MS", name: "Mengsea"),
    ]
    var body: some View {
        VStack(alignment: .leading){
            Text("Favourite")
                .font(.title3)
                .foregroundStyle(.white)
                .fontWeight(.semibold)
                .padding(.vertical,10)
                .padding(.horizontal,-10)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(favouriteData) { data in
                        VStack {
                            Circle()
                                .fill(data.color)
                                .overlay {
                                    Text(data.shortName)
                                        .foregroundStyle(.white)
                                }
                                .overlay {
                                    Circle()
                                        .stroke(Color.black, lineWidth: 2)
                                }
                                .frame(width: 50, height: 50)
                            
                            Text(data.name)
                                .font(.system(size: 16))
                        }
                        .padding()
                        .frame(width: 120, height: 120, alignment: .top)
                        .background(.white)
                        .cornerRadius(20)
                        .shadow(radius: 2)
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
