//
//  CardDetailsTile.swift
//  profile screen
//
//  Created by Chidiebube Praise Iroezindu on 06/08/2025.
//

import SwiftUI

struct CardDetailsTile: View {
    let secondaryTextColor = Color("secondaryTextColor")
    let title: String
    let trailing: String
    
    var body: some View {
        HStack {
            Text(title)
                .foregroundStyle(secondaryTextColor)
            
            Spacer()
            
            Text(trailing)
                .font(.system(size: 17))
        }
    }
}

//#Preview {
//    CardDetailsTile()
//}
