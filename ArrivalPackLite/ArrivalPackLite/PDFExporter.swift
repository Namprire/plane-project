import Foundation
import PDFKit
import UIKit

class PDFExporter {
    func exportPDF(hotelName: String, jpAddress: String, enAddress: String, phone: String) -> URL? {
        let pdfMetaData = [
            kCGPDFContextCreator: "ArrivalPackLite",
            kCGPDFContextAuthor: "ArrivalPackLite",
            kCGPDFContextTitle: "Driver Information Card"
        ]
        
        let format = UIGraphicsPDFRendererFormat()
        format.documentInfo = pdfMetaData as [String: Any]
        
        // A4 size (8.27 x 11.69 inches)
        let pageWidth = 8.27 * 72.0
        let pageHeight = 11.69 * 72.0
        let pageRect = CGRect(x: 0, y: 0, width: pageWidth, height: pageHeight)
        
        let renderer = UIGraphicsPDFRenderer(bounds: pageRect, format: format)
        
        let data = renderer.pdfData { context in
            context.beginPage()
            
            // Define fonts for compact layout
            let titleFont = UIFont.boldSystemFont(ofSize: 24)
            let jpFont = UIFont.boldSystemFont(ofSize: 36)
            let enFont = UIFont.systemFont(ofSize: 16)
            let phoneFont = UIFont.systemFont(ofSize: 16)
            let instructionFont = UIFont.systemFont(ofSize: 10)
            
            var yPosition: CGFloat = 60
            
            // Hotel/Place Name (if provided)
            if !hotelName.isEmpty {
                let titleAttributes: [NSAttributedString.Key: Any] = [
                    .font: titleFont,
                    .foregroundColor: UIColor.black
                ]
                let titleText = NSAttributedString(string: hotelName, attributes: titleAttributes)
                let titleSize = titleText.size()
                let titleX = (pageWidth - titleSize.width) / 2
                titleText.draw(at: CGPoint(x: titleX, y: yPosition))
                yPosition += titleSize.height + 20
            }
            
            // Japanese Address - Large, bold, centered
            if !jpAddress.isEmpty {
                let jpAttributes: [NSAttributedString.Key: Any] = [
                    .font: jpFont,
                    .foregroundColor: UIColor.black
                ]
                let jpText = NSAttributedString(string: jpAddress, attributes: jpAttributes)
                let jpSize = jpText.size()
                let jpX = (pageWidth - jpSize.width) / 2
                jpText.draw(at: CGPoint(x: jpX, y: yPosition))
                yPosition += jpSize.height + 15
            }
            
            // English Address - Medium, centered
            if !enAddress.isEmpty {
                let enAttributes: [NSAttributedString.Key: Any] = [
                    .font: enFont,
                    .foregroundColor: UIColor.darkGray
                ]
                let enText = NSAttributedString(string: enAddress, attributes: enAttributes)
                let enSize = enText.size()
                let enX = (pageWidth - enSize.width) / 2
                enText.draw(at: CGPoint(x: enX, y: yPosition))
                yPosition += enSize.height + 15
            }
            
            // Phone Number - Smaller, centered
            if !phone.isEmpty {
                let phoneAttributes: [NSAttributedString.Key: Any] = [
                    .font: phoneFont,
                    .foregroundColor: UIColor.blue
                ]
                let phoneText = NSAttributedString(string: phone, attributes: phoneAttributes)
                let phoneSize = phoneText.size()
                let phoneX = (pageWidth - phoneSize.width) / 2
                phoneText.draw(at: CGPoint(x: phoneX, y: yPosition))
                yPosition += phoneSize.height + 30
            }
            
            // Add instruction text at bottom
            let instructionText = "To view this PDF: Open Files app → Browse → On My iPhone → ArrivalPackLite → Documents"
            let instructionAttributes: [NSAttributedString.Key: Any] = [
                .font: instructionFont,
                .foregroundColor: UIColor.gray
            ]
            let instructionAttributedText = NSAttributedString(string: instructionText, attributes: instructionAttributes)
            let instructionSize = instructionAttributedText.size()
            let instructionX = (pageWidth - instructionSize.width) / 2
            let instructionY = pageHeight - 50
            instructionAttributedText.draw(at: CGPoint(x: instructionX, y: instructionY))
        }
        
        // Save to Documents directory with fixed filename
        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let fileURL = documentsPath.appendingPathComponent("driver-card.pdf")
        
        do {
            try data.write(to: fileURL)
            return fileURL
        } catch {
            print("Error saving PDF: \(error)")
            return nil
        }
    }
}
