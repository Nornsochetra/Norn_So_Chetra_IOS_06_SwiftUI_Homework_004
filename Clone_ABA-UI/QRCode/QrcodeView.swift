//
//  QrcodeView.swift
//  Clone_ABA-UI
//
//  Created by So Chetra on 10/9/25.
//
import Foundation
import SwiftUI

struct QrcodeView: View {
    @Binding var showKHQR: Bool
    var body: some View {
        VStack(spacing: 15) {
            HStack {
                Spacer()
                Button(action: {
                    showKHQR.toggle()
                }) {
                    Image(systemName: "xmark")
                        .foregroundColor(.white)
                        .font(.title2)
                }
            }
            .padding(.horizontal,20)
            ScrollView{
                HStack(alignment: .center) {
                    Image("ABALogo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 55,height: 55)
                    Text("QR")
                        .font(.title2)
                        .foregroundColor(.white)
                        .fontWeight(.bold)
                }
                .multilineTextAlignment(.center)
                
                VStack{
                    Text("ប្រើ QR នេះ ដើម្បីទទួលប្រាក់មិត្តភក្តិ ឬ")
                        .font(.body)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                    
                    HStack {
                        Text("ផ្ទេរប្រាក់ពីអេបធនាគារផ្សេងរបស់អ្នក")
                            .font(.body)
                            .foregroundColor(.white)
                        
                        Button(action: {}) {
                            Image(systemName: "info.circle")
                                .foregroundColor(.cyan)
                                .font(.body)
                        }
                    }
                }
                Image("KHQR")
                    .resizable()
                    .frame(width: 300, height: 400)
                    .overlay{
                        VStack(alignment: .leading, spacing: 30){
                            VStack(alignment: .leading){
                                Text("SO CHETRA")
                                Text("$ 0.00")
                            }
                            .bold()
                            QRCodeGenerater()
                         }
                         .padding(.top, 40)
                     }
                Button(action: {}) {
                    HStack {
                        Image(systemName: "plus.circle")
                            .foregroundColor(.mint)
                            .font(.title3)
                        
                        Text("បញ្ជាក់ចំនួនទឹកប្រាក់")
                            .foregroundColor(.mint)
                            .font(.body)
                    }
                    .frame(width: 250,height: 50)
                    .background(Color.gray.opacity(0.3))
                    .cornerRadius(25)
                }
                HStack{
                    Group{
                        Text("ទទួលទៅ៖")
                            .foregroundColor(.gray)
                        Text(" 003 662 790 | USD")
                            .foregroundColor(.mint)
                    }
                    .font(.subheadline)
                    .padding(.vertical,10)
                }
             
                
                HStack(spacing: 60) {
                    VStack {
                        Circle()
                            .fill(.gray.opacity(0.4))
                            .overlay{
                                Button(action: {}) {
                                    Image(systemName: "square.and.arrow.down")
                                        .foregroundColor(.white)
                                        .font(.title2)
                                }
                            }
                            .frame(width: 50, height: 50)
                        Text("ទាញយក")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    
                    VStack {
                        Circle()
                            .fill(.gray.opacity(0.4))
                            .overlay{
                                Button(action: {}) {
                                    Image(systemName: "qrcode.viewfinder")
                                        .foregroundColor(.white)
                                        .font(.title2)
                                }
                            }
                            .frame(width: 50, height: 50)
                        Text("ថតអេក្រង់")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    
                    VStack {
                        Circle()
                            .fill(.gray.opacity(0.4))
                            .overlay{
                                Button(action: {}) {
                                    Image(systemName: "link")
                                        .foregroundColor(.white)
                                        .font(.title2)
                                }
                            }
                            .frame(width: 50, height: 50)
                        Text("ផ្ញើរលីង")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.ignoresSafeArea())
    }
}
