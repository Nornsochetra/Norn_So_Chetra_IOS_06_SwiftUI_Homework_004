//
//  SliderView.swift
//  Clone_ABA-UI
//
//  Created by So Chetra on 9/9/25.
//
import Foundation
import SwiftUI

struct SliderView: View {
    let sliderImages: [String] = ["ABA_Promote2", "ABA_Promote3", "ABA-promote_EON"]
    @State private var index = 0
        let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()
    @State private var isShowingSheet: Bool = false
    var body: some View {
        VStack(alignment: .leading){
            Text("New and Information")
                .font(.title3)
                .foregroundStyle(.white)
                .fontWeight(.semibold)
                .padding(.vertical,10)
                .padding(.horizontal,-10)
            TabView(selection: $index){
                ForEach(0..<sliderImages.count, id: \.self) { value in
                    Image(sliderImages[value])
                        .resizable()
                        .scaledToFit()
                        .tag(value)
                        .cornerRadius(15)
                        .frame(width: 350, height: 250)
                }
            }
            .frame(width: 350, height: 220)
            .cornerRadius(15)
            .tabViewStyle(.page(indexDisplayMode: .always))
            .onReceive(timer){ _ in
                withAnimation {
                    index = (index + 1) % sliderImages.count
                }
            }
        }
    }
}
