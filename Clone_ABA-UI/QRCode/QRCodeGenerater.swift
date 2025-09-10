//
//  QrGenerate.swift
//  Clone_ABA-UI
//
//  Created by So Chetra on 10/9/25.
//

import SwiftUI
import CoreImage.CIFilterBuiltins

let context = CIContext()
let filter = CIFilter.qrCodeGenerator()
let qrcodeString = "00020101021130450016abaakhppxxx@abaa01090036627900208ABA Bank40390006abaP2P011208D95E2E0B1902090036627905204000053038405802KH5913NORN SOCHETRA6010Phnom Penh6304DCAF"
struct QRCodeGenerater: View {
    var body: some View {
        Image(uiImage: UIImage(data: generateQR(text: qrcodeString)!)!)
            .resizable()
            .scaledToFit()
            .frame(width: 220, height: 220)
    }
    
    
    
    private func generateQR(text: String) -> Data? {
        let filter = CIFilter.qrCodeGenerator()
        guard let data = text.data(using: .ascii, allowLossyConversion: false) else { return nil }
        filter.message = data
        guard let ciimage = filter.outputImage else { return nil }
        let transform = CGAffineTransform(scaleX: 10, y: 10)
        let scaledCIImage = ciimage.transformed(by: transform)
        let uiimage = UIImage(ciImage: scaledCIImage)
        return uiimage.pngData()!
    }
}

