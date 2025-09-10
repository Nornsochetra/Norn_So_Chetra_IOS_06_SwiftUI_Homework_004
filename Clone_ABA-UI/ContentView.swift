//
//  ContentView.swift
//  Clone_ABA-UI
//
//  Created by So Chetra on 8/9/25.
//

import SwiftUI
import Foundation

struct DragDropData: Identifiable, Transferable, Codable, Equatable {
    var id = UUID()
    var image: String
    var text: String
    
    static var transferRepresentation: some TransferRepresentation {
        CodableRepresentation(contentType: .data)
    }
}

struct ContentView: View {
    @State private var dragDropData: [DragDropData] = [
        DragDropData(image: "wallet", text: "Accounts"),
        DragDropData(image: "bill", text: "Pay bills"),
        DragDropData(image: "transericon", text: "Transfer"),
        DragDropData(image: "favorite", text: "Favorites"),
        DragDropData(image: "scan-fill", text: "ABA Scan"),
        DragDropData(image: "service", text: "Service")
    ]
    @State private var draggingItem: DragDropData?
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    @State private var selectThemes: ThemeData = .moon
    @State private var openSheet: Bool = false
    @State private var isShow: Bool = false
    var body: some View {
        ZStack{
            Image(selectThemes.rawValue)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .ignoresSafeArea()
            VStack{
                CustomProfileView(image: "itachi", name: "Hell, So Chetra!", subtitle: "View Profile", image2: "notificatioIcon", image3: "IconGoToQR",showQR: $isShow)
                ScrollView(showsIndicators: false){   
                    CustomMoneyView()
                    
                    // drag drop section
                    VStack{
                        LazyVGrid(columns: columns, spacing: 10) {
                            ForEach(dragDropData) { item in
                                DragDropView(image: item.image, text: item.text)
                                    .onDrag {
                                        draggingItem = item
                                        return NSItemProvider(object: item.text as NSString)
                                    }
                                    .onDrop(of: [.text],
                                            delegate: DragDropDelegate(
                                                currentItem: item,
                                                items: $dragDropData,
                                                draggedItem: $draggingItem
                                            )
                                    )
                            }
                            
                        }
                        .padding()
                    }
                    .frame(width: 360, height: 250, alignment: .leading)
                    .background(.white.opacity(0.6))
                    .cornerRadius(15)
                    
                    // slider section
                    SliderView()
                    
                    // favourite section
                    FavouriteView()
                    
                    // explore service section
                    ExploreView()
                    
                    // Goverment service section
                    GovermentView()
                    // edit theme section
                    SheetView(isSheetOpen: $openSheet,isSelected: $selectThemes)
                }
            }
            .onLongPressGesture(perform: {
                withAnimation{
                    openSheet = true
                }
            })
            .fullScreenCover(isPresented: $isShow){
                QrcodeView(showKHQR: $isShow)
            }
        }
    }
}

#Preview {
    ContentView()
}
