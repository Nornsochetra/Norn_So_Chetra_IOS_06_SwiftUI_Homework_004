//
//  DragDropView.swift
//  Clone_ABA-UI
//
//  Created by So Chetra on 9/9/25.
//

import Foundation
import SwiftUI

struct DragItem: Identifiable{
    var id = UUID()
    let image: String
    let text: String
    

}

struct DragDropView: View {
    let image: String
    let text: String
    var body: some View {
        HStack{
            VStack(spacing: 10) {
                Image(image)
                    .resizable()
                    .frame(width: 40, height: 40)
                Text(text)
                    .font(.system(size: 16))
            }
            .frame(width: 100, height: 100)
            .background(.white)
            .cornerRadius(20)
            .shadow(radius: 2)
        }
    }
}

struct DragDropDelegate: DropDelegate {
    let currentItem: DragDropData
    @Binding var items: [DragDropData]
    @Binding var draggedItem: DragDropData?
    
    func dropEntered(info: DropInfo) {
        guard let draggedItem = draggedItem,
              draggedItem != currentItem,
              let fromIndex = items.firstIndex(of: draggedItem),
              let toIndex = items.firstIndex(of: currentItem)
        else { return }
        
        // 👇 Reorder items while dragging
        withAnimation(.easeInOut) {
            items.move(fromOffsets: IndexSet(integer: fromIndex),
                       toOffset: toIndex > fromIndex ? toIndex + 1 : toIndex)
        }
    }
    
    func performDrop(info: DropInfo) -> Bool {
        draggedItem = nil
        return true
    }
}
