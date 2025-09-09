import SwiftUI

struct SecondView: View {
    var body: some View {
        VStack {
            Text("Welcome to the Second Page2!")
                .font(.largeTitle)
                .padding()
            
            Text("This is a different view")
                .foregroundColor(.blue)
            
            Image(systemName: "star.fill")
                .font(.system(size: 50))
                .foregroundColor(.yellow)
        }
        .navigationTitle("Second Page")
        .navigationBarTitleDisplayMode(.large)
    }
}

#Preview {
    NavigationStack {
        SecondView()
    }
}
