//
//  ContentView.swift
//  profile screen
//
//  Created by Chidiebube Praise Iroezindu on 06/08/2025.
//

import SwiftUI

struct ContentView: View {
    let secondaryTextColor = Color("secondaryTextColor")
    var body: some View {
        
        // app bar
        NavigationStack {
            ZStack {
                Color("background")
                    .ignoresSafeArea()
                
                VStack {
                    VStack (spacing: 20) {
                        
                        // header card
                        VStack (alignment: .center, spacing: 18){
                            profileImage
                            
                            VStack (spacing: 10) {
                                Text("Theo Holland")
                                    .font(.title2)
                                    .fontWeight(.semibold)
                                
                                HStack {
                                    Text("+234 708 839 1516")
                                    
                                    Image(systemName: "doc.on.doc")
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(height: 18)
                                }
                                .foregroundStyle(secondaryTextColor)
                            }
                        }
                        .padding(.all, 25)
                        .frame(maxWidth: .infinity)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        
                        // highlight card
                        HStack(content: {
                            CardItemView(icon: "star", title: "4.8", label: "Rating")
                            
                            Spacer()
                            
                            CardItemView(icon: "car", title: "9,205", label: "Ride Orders")
                            
                            Spacer()
                            CardItemView(icon: "clock", title: "3", label: "Years")
                        })
                        .padding(.horizontal, 35)
                        .padding(.vertical)
                        .frame(maxWidth: .infinity)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        
                        // experience card
                        VStack(spacing: 20, content: {
                            CardDetailsTile(title: "Member Since", trailing: "Dec 20, 2021")
                            CardDetailsTile(title: "Car Model", trailing: "Toyota Corolla")
                            CardDetailsTile(title: "Color", trailing: "White")
                            CardDetailsTile(title: "Plate Number", trailing: "NYC-3560")
                        })
                        .padding(.vertical, 8)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        
                        Spacer()
                        
                    }
                    .padding(.horizontal, 25)
                    
                    
                    
                    bottomBar
                }
            }
                .navigationTitle("Driver Information")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar(content: {
                    ToolbarItem(placement: .topBarLeading, content: {
                        Button(action: /*@START_MENU_TOKEN@*/{}/*@END_MENU_TOKEN@*/, label: {
                            Image(systemName: "arrow.backward")
                                .foregroundStyle(.black)
                        })
                    })
                })
        }
        
    }
    
    private var profileImage: some View {
        Image("headshot")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, alignment: .centerFirstTextBaseline)
            .clipShape(Circle())
    }
    
    private var bottomBar: some View {
        HStack {
            ActionButton(icon: "phone.fill", label: "Call", action: {}, backgroundColor: Color("lightGreen"), foregroundColor: Color(.green))
            
            ActionButton(icon: "bubble.left.fill", label: "Chat", action: {}, backgroundColor: Color(.green), foregroundColor: Color("lightGreen"))
            
        }
        .padding(.init(top: 20, leading: 20, bottom: 0, trailing: 20))
        //                    .padding()
        .frame(maxWidth: .infinity)
        .background(.white)
    }
    
}

#Preview {
    ContentView()
}
