//
//  OnboardingTestimonialView.swift
//  AppOnboarding
//
//  Created by Linas on 21/12/2025.
//

import SwiftUI

struct OnboardingTestimonialView: View {
  
  @State private var hasSeenTestimonial = false
  @State private var testimonialOpacity: CGFloat = 0.0
  @State private var testimonials: [OnboardingTestimonial] = [
    OnboardingTestimonial(id: 1, title: "Such a good app", description: ""),
    // Čia galima pridėti daugiau atsiliepimų
  ]
  @State private var hasInit: Bool = false
  
  var body: some View {
    VStack {
      if let testimonial = testimonials.first {
        VStack {
          VStack (spacing: 30) {
            HStack (alignment: .bottom) {
              
              Spacer()
              
              Image("award-leaves")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 45, alignment: .center)
                .clipped()
                .scaleEffect(1.2)
              
              VStack {
                Image("avatar-\(testimonial.id)")
                  .resizable()
                  .aspectRatio(contentMode: .fit)
                  .frame(width: 90, height: 90)
                  .clipped()
                  .mask { Circle() }
                  .padding(.horizontal)
                
                VStack (spacing: 9) {
                  Text(testimonial.title)
                    .lineLimit(1)
                    .truncationMode(.tail)
                    .layoutPriority(100)
                    .font(.title2.italic())
                  
                  HStack (spacing: 3) {
                    ForEach(0..<5) { _ in
                      Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                    }
                  }
                }
                .padding()
              }
              
              Image("award-leaves")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 45, alignment: .center)
                .clipped()
                .scaleEffect(x: -1, y: 1, anchor: .center)
                .scaleEffect(1.2)
              
              Spacer()
            }
            
            if !testimonial.description.isEmpty {
              Text("\"\(testimonial.description)\"")
                .multilineTextAlignment(.center)
                .italic()
            }
          }
          .padding()
        }
        .background {
          ZStack {
            RoundedRectangle(cornerRadius: 10)
              .foregroundColor(Color.black.opacity(0.03))
            RoundedRectangle(cornerRadius: 10)
              .stroke(Color.black.opacity(0.1), lineWidth: 1)
          }
        }
        .opacity(testimonialOpacity)
        .scaleEffect(testimonialOpacity == 1 ? 1 : 2)
        .blur(radius: testimonialOpacity == 1 ? 0 : 20)
        .rotationEffect(.degrees(testimonialOpacity == 1 ? 0 : 30))
        
        .onAppear {
          if !hasSeenTestimonial {
            hasSeenTestimonial = true
            nextTestimonial()
          }
        }
        .frame(minHeight: 100)
      }
    }
    .padding(.horizontal)
    .onAppear {
      testimonials.shuffle()
    }
  }
  
  func nextTestimonial() {
    if let firstTestimonial = testimonials.first {
      testimonials.append(firstTestimonial)
      testimonials.remove(at: 0)
    }
    
    withAnimation {
      testimonialOpacity = 1.0
    }
    
    if testimonials.count > 1 {
      DispatchQueue.main.asyncAfter(deadline: .now() + 3.4) {
        withAnimation {
          testimonialOpacity = 0.0
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
          nextTestimonial()
        }
      }
    }
  }
}

#Preview {
  OnboardingTestimonialView()
}
