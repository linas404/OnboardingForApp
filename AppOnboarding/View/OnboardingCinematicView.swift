//
//  OnboardingCinematicView.swift
//  AppOnboarding
//
//  Created by Linas on 21/12/2025.
//

import SwiftUI
import AVKit

struct OnboardingCinematicView: View {
  
  @Binding var isPresented: Bool
  
  @State private var step: Int = 0
  @State private var animatedStep: Int = 0
  @State private var onboardingOpacity: Double = 1
  
  var body: some View {
    ZStack {
      OnboardingHeaderView()
      
      VStack(spacing: 30) {
        OnboardingProgressView(step: $animatedStep)
        
        VStack {
          if step == 0 {
            //First screen
            VStack {
              VStack (spacing: 20) {
                Text("Image to PDF Converter")
                  .font(.system(.largeTitle, design: .rounded, weight: .bold))
                
                Text("The easiest way to scan, convert, and share documents directly from your pocket")
                  .foregroundStyle(.secondary)
              }
              .multilineTextAlignment(.center)
              .padding(.horizontal)
            }
            .padding(.horizontal)
            
            Spacer()
            
            OnboardingTestimonialView()
            
            Spacer()
            //Second Screen
          } else if step == 1 {
            VStack {
              VStack (spacing: 20) {
                Text("Scan in Seconds")
                  .font(.system(.largeTitle, design: .rounded, weight: .bold))
              
                Text("Snap a photo of any document, receipt, or note. We’ll handle the cropping and enhancing instantly!")
                  .foregroundStyle(.secondary)
              }
              .multilineTextAlignment(.center)
              .padding(.horizontal)
            }
            .padding(.horizontal)
            
            Spacer()
            
            CustomAnimationPhotoView()
            
            Spacer()
            //Third Screen
          } else if step == 2 {
            VStack {
              VStack (spacing: 20) {
                Text("Translate")
                  .font(.system(.largeTitle, design: .rounded, weight: .bold))
                  
                Text("Instantly translate full documents into any language")
                  .foregroundStyle(.secondary)
              }
              .multilineTextAlignment(.center)
              .padding(.horizontal)
            }
            .padding(.horizontal)
            
            Spacer()
            
            CustomAnimationDigitalSharkView()
            
            Spacer()
          }
          
          VStack (spacing: 25) {
            Button {
              nextStep()
            } label: {
              HStack {
                Text("Continue")
                  .font(.system(.title3, design: .rounded, weight: .bold))
              }
              .frame(maxWidth: .infinity, alignment: .center)
              .padding()
            }
            .background {
              RoundedRectangle(cornerRadius: 12)
                .foregroundColor(Color.blue)
            }
            .accentColor(.white)
            
            HStack {
                if step == 0 {
                    Image(systemName: "person.2.fill")
                        .foregroundColor(Color.blue)
                    Text("Trusted by 50k+ Professionals")
                        .bold()
                }
                else if step == 1 {
                    Image(systemName: "doc.text.viewfinder")
                        .foregroundColor(Color.blue)
                    Text("Over 100k+ Pages Digitized")
                        .bold()
                }
                else if step == 2 {
                    Image(systemName: "globe")
                        .foregroundColor(Color.blue)
                    Text("Supports 100+ Languages")
                        .bold()
                }
            }
            .font(.caption)
          }
          .padding()
        }
        .opacity(onboardingOpacity)
      }
      
    }
    .preferredColorScheme(.dark)
  }
  
  private func nextStep() {
    if step == 2 {
      isPresented = false
    }
    else {
      withAnimation(.easeInOut(duration: 0.5)) {
        onboardingOpacity = 0
      }
      withAnimation(.easeInOut(duration: 1.0)) {
        animatedStep = step + 1
      }
      DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
        step += 1
        withAnimation(.easeInOut(duration: 0.5)) {
          onboardingOpacity = 1
        }
      }
    }
  }
}

#Preview {
  OnboardingCinematicView(isPresented: .constant(true))
}
