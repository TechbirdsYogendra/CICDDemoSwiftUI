//
//  ContentView.swift
//  CICDDemoSwiftUI
//
//  Created by Yogendra Singh on 29/12/25.
//

import SwiftUI
import Kingfisher

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .resizable()
                .frame(width: 200, height: 200)
                .imageScale(.large)
                .foregroundStyle(.tint)
            AsyncImage(url: URL(string: "https://picsum.photos/id/237/200/300")) { image in
                     image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 200, height: 200)
                    .clipShape(Circle())
                    .overlay {
                        Circle()
                            .stroke(Color.blue, lineWidth: 3)
                    }
            } placeholder: {
                ProgressView()
            }
            .background(in: Circle())
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
