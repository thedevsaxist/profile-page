//
//  CardItemView.swift
//  profile screen
//
//  Created by Chidiebube Praise Iroezindu on 06/08/2025.
//

import SwiftUI

struct CardItemView: View {
    var icon: String
    var title: String
    var label: String
    
    var body: some View {
        VStack (spacing: 12) {
            Image(systemName: icon)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(height: 25)
                .padding(.all, 20)
                .overlay{
                    Circle()
                        .stroke(Color("borderColor"), lineWidth: 2)
                }
            
            Text(title)
                .font(.title3)
                .fontWeight(.semibold)
            
            Text(label)
                .font(.footnote)
                .foregroundStyle(Color("secondaryTextColor"))
            
        }
    }
}

#Preview {
    CardItemView(icon: "car", title: "9,205", label: "Ride Orders")
}
