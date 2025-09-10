//
//  ExploreView.swift
//  Clone_ABA-UI
//
//  Created by So Chetra on 9/9/25.
//

import Foundation
import SwiftUI

struct ExploreData: Identifiable {
    var id = UUID()
    let image: String
    let title: String
}
struct ExploreView: View {
    let exploreData: [ExploreData] = [
        ExploreData(image: "U&Me", title: "U&Me Spa And"),
        ExploreData(image: "metfonelogo", title: "Metfone Service"),
        ExploreData(image: "VET", title: "VET Express"),
        ExploreData(image: "cambolink", title: "CamboLink 21"),
        ExploreData(image: "manulife", title: "Manu Life")
    ]
    var body: some View {
        VStack{
            HStack{
                Text("Explore Service")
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
                    ForEach(exploreData) { data in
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
