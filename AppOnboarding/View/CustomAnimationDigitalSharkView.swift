//
//  CustomAnimationDigitalSharkView.swift
//  AppOnboarding
//
//  Created by Linas on 21/12/2025.
//

import SwiftUI

struct CustomAnimationDigitalSharkView: View {
  
  @State private var firstRowPosition: CGFloat = 0
  @State private var secondRowPosition: CGFloat = 0
  @State private var thirdRowPosition: CGFloat = 0
  @State private var allOpacity: CGFloat = 0
  
  var body: some View {
    ZStack {
      ScrollView(.horizontal) {
        VStack (alignment: .leading, spacing: 5) {
          Text("0101010101110000011001110111001001100001011001000110010100100000011101000110111100100000011101000110100001100101001000000111000001110010011001010110110101101001011101010110110100100000011101100110010101110010011100110110100101101111011011100010000001100001011011100110010000100000011101000110")
            .offset(x: -firstRowPosition)
          Text("0101010101110000011001110111001001100001011001000110010100100000011101000110111100100000011101000110100001100101001000000111000001110010011001010110110101101001011101010110110100100000011101100110010101110010")
            .offset(x: -secondRowPosition)
          Text("0010111010101101101001000000111011001100101011100100111001101101001011011110110111000100000011000010110111001100100001000000111010001100001011010110110010100100000011000010111000001101000011011110111010001101111001000000110111101100110001000000111100101101111011101010111001000100000011001100110100")
            .offset(x: -thirdRowPosition)
        }
        .font(.system(size: 50).bold())
        .foregroundColor(Color.red)
      }
      .opacity(allOpacity)
      
      Image("translate-doc")
        .resizable()
        .aspectRatio(contentMode: .fit)
        .clipped()
    }
    .onAppear {
      DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
        doAnimation()
      }
    }
  }
  
  func doAnimation() {
    firstRowPosition = 0
    secondRowPosition = 0
    thirdRowPosition = 0
    
    withAnimation(.easeInOut(duration: 0.4)) {
      allOpacity = 1
    }
    
    withAnimation(.linear(duration: 10.6)) {
      firstRowPosition = 400
      secondRowPosition = 1000
      thirdRowPosition = 800
    }
    
    DispatchQueue.main.asyncAfter(deadline: .now() + 10.6 - 1.0) {
      withAnimation(.easeInOut(duration: 0.4)) {
        allOpacity = 0
      }
      DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
        doAnimation()
      }
    }
  }
}

#Preview {
  CustomAnimationDigitalSharkView()
    .preferredColorScheme(.dark)
}
