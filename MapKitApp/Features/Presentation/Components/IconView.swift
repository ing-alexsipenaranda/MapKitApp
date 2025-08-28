//
//  IconView.swift
//  MapKitApp
//
//  Created by william peñaranda on 27/08/25.
//

import SwiftUI

struct IconView: View {
    @Environment(\.colorScheme) var colorScheme
    var systemName: String
    var imageColor: Color?
    var rectangleColor: Color?
    var cornerRadius: CGFloat?
    
    init(systenName: String,
         imageColor: Color?=nil,
         rectangleColor: Color?=nil,
         cornerRadius:CGFloat?=nil){
        self.systemName = systenName
        self.imageColor = imageColor
        self.rectangleColor = rectangleColor
        self.cornerRadius = cornerRadius
    }
    
    var body: some View{
        Image(systemName: systemName)
            .foregroundColor(imageColor ?? .init(colorScheme == .dark ? .white : .black))
            .font(.title3)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius ?? 10)
                    .frame(width: 44, height: 46)
                    .foregroundColor(rectangleColor ?? .init(.systemBackground))
            )
            .padding()
        
    }
    
    
    
}

