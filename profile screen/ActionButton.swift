//
//  ActionButton.swift
//  profile screen
//
//  Created by Chidiebube Praise Iroezindu on 06/08/2025.
//

import SwiftUI

struct ActionButton: View {
    var icon: String
    var label: String
    var action: ()-> Void
    var backgroundColor: Color
    var foregroundColor: Color
    
    var body: some View {
        Button(action: action, label: {
            HStack(spacing: 15, content: {
                Image(systemName: icon)
                    .foregroundStyle(foregroundColor)
                
                Text(label)
                    .fontWeight(.medium)
                    .foregroundStyle(foregroundColor)
            })
            .padding()
            .frame(maxWidth: .infinity)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 999))
        })
    }
}

#Preview {
    ActionButton(icon: "phone.fill", label: "Call", action: {}, backgroundColor: Color("lightGreen"), foregroundColor: Color(.green))
}
