//
//  SheetView.swift
//  Clone_ABA-UI
//
//  Created by So Chetra on 10/9/25.
//
import Foundation
import SwiftUI
enum ThemeData: String, CaseIterable {
    case moon = "Moon Night"
    case pet = "Cute Pets"
    case angkorWat = "AngkorWat"
    case bayon = "Bayon"
    case bonTeaySrey = "BonTeaySrey"
    case khmerHeritage = "Khmer Heritage"
    case sunset = "Sunset"
    case train = "Train"
}
struct SheetView: View {
    @Binding var isSheetOpen: Bool
    @Binding var isSelected: ThemeData
    let scrollData: [String] = ["Themes","Dark Mode","Homescreen","Light Mode","Auto"]
    var body: some View {
        Button(action: {
            isSheetOpen.toggle()
        }){
            HStack{
                Image(systemName: "highlighter")
                    .foregroundStyle(Color(.systemGray2))
                    .font(.title3)
                Text("Edit Home")
                    .foregroundStyle(Color(.systemGray2))
                    .font(.headline)
            }
            .padding(.vertical,10)
            .padding(.horizontal,20)
            .background(.white)
            .cornerRadius(50)
        }
        .sheet(isPresented: $isSheetOpen) {
            NavigationStack {
                ZStack {
                    Color(.systemGray6).ignoresSafeArea()
                    VStack(alignment: .leading, spacing: 20) {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 15) {
                                ForEach(scrollData, id: \.self) { item in
                                    Text(item)
                                        .foregroundStyle(Color.gray)
                                        .padding(.vertical, 8)
                                        .padding(.horizontal, 20)
                                        .background(.white)
                                        .cornerRadius(20)
                                }
                            }
                            .padding(.horizontal)
                        }
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 15) {
                                ForEach(ThemeData.allCases, id: \.self) { theme in
                                    Button(action: {
                                        isSelected = theme
                                    }){
                                        VStack {
                                            Image(theme.rawValue)
                                                .resizable()
                                                .scaledToFill()
                                                .frame(width: 120, height: 200)
                                                .clipped()
                                                .cornerRadius(12)
                                                .overlay(
                                                    RoundedRectangle(cornerRadius: 12)
                                                        .stroke(isSelected == theme ? Color.blue : Color.white, lineWidth: 3)
                                                )
                                            Text(theme.rawValue)
                                                .font(.subheadline)
                                                .foregroundColor(.black)
                                                .fontWeight(.semibold)
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                        Spacer()
                    }
                    .padding(.top)
                }
                .navigationTitle("Appearance")
            }
            .presentationDetents([.medium])
        }
    }
}
