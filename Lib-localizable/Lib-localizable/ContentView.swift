//
//  ContentView.swift
//  Lib-localizable
//
//  Created by Léo on 30/11/26.
//

import SwiftUI
import DS

struct ContentView: View {
    
    var body: some View {
        VStack {
            
            Card()
        }
        .background(Color.gray.opacity(0.3))
        .padding()
    }
}

#Preview {
    ContentView()
}
