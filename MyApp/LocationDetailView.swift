import SwiftUI

// MARK: - Models
struct UserReview {
    let id = UUID()
    let userName: String
    let userAvatar: String
    let rating: Int
    let date: String
    let tags: [String]
    let comment: String
    let images: [String]
}

struct WeatherDay {
    let day: String
    let icon: String
    let isToday: Bool
}

struct LocationDetailView: View {
    let locationName: String
    @Environment(\.dismiss) private var dismiss
    @State private var showingDirections = false
    
    let sampleReviews = [
        UserReview(
            userName: "Mollie Coppock",
            userAvatar: "person.circle.fill",
            rating: 5,
            date: "Apr 8, 2025",
            tags: ["Bathrooms available", "Great conditions", "Great views"],
            comment: "moller and brenjer find mountaintop city w crazy big church and theme park",
            images: ["church1", "church2", "church3"]
        ),
        UserReview(
            userName: "Cheri Snyder",
            userAvatar: "leaf.circle.fill",
            rating: 4,
            date: "Yesterday",
            tags: ["Good conditions", "Easy to park", "Not crowded", "Bathrooms available"],
            comment: "Beautiful! Unfortunately the step up, put I'm sure the water fall w gorgeous.. a bit steep at times",
            images: []
        ),
        UserReview(
            userName: "Prima Austria",
            userAvatar: "mountain.2.circle.fill",
            rating: 5,
            date: "2 days ago",
            tags: [],
            comment: "Amazing experience with breathtaking views!",
            images: []
        )
    ]
    
    let weatherDays = [
        WeatherDay(day: "Thu", icon: "sun.max.fill", isToday: true),
        WeatherDay(day: "Fri", icon: "cloud.rain.fill", isToday: false),
        WeatherDay(day: "Sat", icon: "cloud.fill", isToday: false),
        WeatherDay(day: "Sun", icon: "sun.max.fill", isToday: false),
        WeatherDay(day: "Mon", icon: "sun.max.fill", isToday: false),
        WeatherDay(day: "Tue", icon: "sun.max.fill", isToday: false),
        WeatherDay(day: "Wed", icon: "sun.max.fill", isToday: false)
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 0) {
                        // Hero Image Section
                        heroImageSection
                        
                        // Content Section
                        VStack(spacing: 20) {
                            // Location Info
                            locationInfoSection
                            
                            // Weather Section
                            weatherSection
                            
                            // Tags and Details
                            tagsSection
                            
                            // User Info
                            userInfoSection
                            
                            // User Feedback Section
                            userFeedbackSection
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 100) // Space for floating button
                    }
                }
            }
            .navigationBarHidden(true)
            .overlay(alignment: .top) {
                // Custom Navigation Bar
                customNavigationBar
            }
            .overlay(alignment: .bottom) {
                // Floating Bottom Bar
                floatingBottomBar
            }
        }
    }
    
    // MARK: - Hero Image Section
    private var heroImageSection: some View {
        ZStack(alignment: .topTrailing) {
            Rectangle()
                .fill(LinearGradient(
                    colors: [.blue.opacity(0.6), .green.opacity(0.4), .brown.opacity(0.3)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .frame(height: 300)
                .overlay(
                    Image(systemName: "photo")
                        .font(.system(size: 50))
                        .foregroundColor(.white.opacity(0.7))
                )
            
            // Video play button
            Button(action: {}) {
                Circle()
                    .fill(.black.opacity(0.6))
                    .frame(width: 50, height: 50)
                    .overlay(
                        Image(systemName: "play.fill")
                            .foregroundColor(.white)
                            .font(.title2)
                    )
            }
            .padding(16)
            
            // Image indicators at bottom
            HStack(spacing: 8) {
                ForEach(0..<4, id: \.self) { index in
                    Circle()
                        .fill(index == 1 ? .white : .white.opacity(0.5))
                        .frame(width: 8, height: 8)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
            .padding(.bottom, 16)
        }
    }
    
    // MARK: - Custom Navigation Bar
    private var customNavigationBar: some View {
        HStack {
            Button(action: { dismiss() }) {
                Circle()
                    .fill(.ultraThinMaterial)
                    .frame(width: 40, height: 40)
                    .overlay(
                        Image(systemName: "chevron.left")
                            .foregroundColor(.primary)
                    )
            }
            
            Spacer()
            
            HStack(spacing: 12) {
                actionButton(icon: "square.and.arrow.up", title: "Share")
                actionButton(icon: "link", title: "Copy link")
                actionButton(icon: "exclamationmark.triangle", title: "Report")
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }
    
    private func actionButton(icon: String, title: String) -> some View {
        Button(action: {}) {
            VStack(spacing: 4) {
                Circle()
                    .fill(.ultraThinMaterial)
                    .frame(width: 40, height: 40)
                    .overlay(
                        Image(systemName: icon)
                            .foregroundColor(.primary)
                            .font(.caption)
                    )
                
                Text(title)
                    .font(.caption2)
                    .foregroundColor(.primary)
            }
        }
    }
    
    // MARK: - Location Info Section
    private var locationInfoSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(locationName)
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()
            }
            
            HStack(spacing: 16) {
                // Rating with stars
                HStack(spacing: 4) {
                    ForEach(0..<5, id: \.self) { index in
                        Image(systemName: index < 3 ? "star.fill" : "star")
                            .foregroundColor(.orange)
                            .font(.caption)
                    }
                    Text("3.4")
                        .fontWeight(.medium)
                }
                
                Spacer()
            }
            .font(.subheadline)
            
            Button("Watch the original video") {
                // Video action
            }
            .font(.caption)
            .foregroundColor(.blue)
        }
        .padding(.top, 16)
    }
    
    // MARK: - Weather Section
    private var weatherSection: some View {
        HStack(spacing: 12) {
            ForEach(weatherDays, id: \.day) { weather in
                VStack(spacing: 8) {
                    Text(weather.day)
                        .font(.caption)
                        .fontWeight(.medium)
                    
                    Image(systemName: weather.icon)
                        .foregroundColor(weather.isToday ? .orange : .blue)
                        .font(.title3)
                }
                .padding(.vertical, 12)
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(weather.isToday ? Color.orange.opacity(0.1) : Color.clear)
                )
            }
        }
    }
    
    // MARK: - Tags Section
    private var tagsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Type tags
            tagRow(title: "Type", tags: ["#Bando", "#Urban", "#Indoor", "#Forest"])
            
            // GPS Signal
            tagRow(title: "GPS Signal", tags: ["Accurate (5)", "Okay (1)", "No (0)"])
            
            // Wind
            tagRow(title: "Wind", tags: ["Calm", "Breezy", "Strong"])
            
            // Access
            tagRow(title: "Access", tags: ["Accessible", "Risky", "Locked"])
            
            // Style
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Style")
                        .fontWeight(.medium)
                    Spacer()
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        tagChip("Freestyle")
                        tagChip("Cinematic")
                        tagChip("Longrange")
                    }
                    HStack {
                        tagChip("Racing")
                        tagChip("Whoop")
                        Spacer()
                    }
                }
            }
        }
    }
    
    private func tagRow(title: String, tags: [String]) -> some View {
        HStack {
            Text(title)
                .fontWeight(.medium)
                .frame(width: 80, alignment: .leading)
            
            HStack(spacing: 8) {
                ForEach(tags, id: \.self) { tag in
                    tagChip(tag)
                }
            }
            
            Spacer()
        }
    }
    
    private func tagChip(_ text: String) -> some View {
        Text(text)
            .font(.caption)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color(.systemGray6))
            .cornerRadius(16)
    }
    
    // MARK: - User Info Section
    private var userInfoSection: some View {
        VStack(spacing: 12) {
            userInfoRow(title: "Added by", username: "@AvaFlyer", timeAgo: "1 month ago", avatar: "person.circle.fill")
            userInfoRow(title: "First Check-in", username: "@Jack", timeAgo: "", avatar: "person.circle.fill")
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Recently Checked In:")
                    .fontWeight(.medium)
                
                HStack(spacing: 8) {
                    ForEach(0..<6, id: \.self) { _ in
                        Circle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(width: 32, height: 32)
                            .overlay(
                                Image(systemName: "person.fill")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            )
                    }
                    Spacer()
                }
            }
        }
    }
    
    private func userInfoRow(title: String, username: String, timeAgo: String, avatar: String) -> some View {
        HStack {
            Text(title)
                .fontWeight(.medium)
                .frame(width: 100, alignment: .leading)
            
            HStack(spacing: 8) {
                Image(systemName: avatar)
                    .foregroundColor(.blue)
                    .font(.title3)
                
                Text(username)
                    .foregroundColor(.blue)
                
                if !timeAgo.isEmpty {
                    Text(timeAgo)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
        }
    }
    
    // MARK: - User Feedback Section
    private var userFeedbackSection: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                Text("User Feedback")
                    .font(.title3)
                    .fontWeight(.semibold)
                Spacer()
            }
            
            ForEach(sampleReviews, id: \.id) { review in
                ReviewCard(review: review)
            }
        }
        .padding(.top, 8)
    }
    
    // MARK: - Floating Bottom Bar
    private var floatingBottomBar: some View {
        HStack(spacing: 20) {
            bottomBarButton(icon: "location", title: "Check In")
            bottomBarButton(icon: "star", title: "Review")
            bottomBarButton(icon: "plus", title: "Add Story")
            
            Spacer()
            
            Button("Get directions") {
                showingDirections = true
            }
            .font(.headline)
            .foregroundColor(.white)
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .background(Color.black)
            .cornerRadius(25)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(.ultraThinMaterial)
    }
    
    private func bottomBarButton(icon: String, title: String) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.title3)
            Text(title)
                .font(.caption2)
        }
        .foregroundColor(.primary)
    }
}

// MARK: - Review Card
struct ReviewCard: View {
    let review: UserReview
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // User info and rating
            HStack {
                HStack(spacing: 8) {
                    Image(systemName: review.userAvatar)
                        .foregroundColor(.blue)
                        .font(.title2)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text(review.userName)
                            .fontWeight(.semibold)
                        
                        HStack(spacing: 2) {
                            ForEach(0..<5, id: \.self) { index in
                                Image(systemName: index < review.rating ? "star.fill" : "star")
                                    .foregroundColor(.orange)
                                    .font(.caption)
                            }
                        }
                    }
                }
                
                Spacer()
                
                VStack(alignment: .trailing) {
                    Text(review.date)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Button(action: {}) {
                        Image(systemName: "ellipsis")
                            .foregroundColor(.gray)
                    }
                }
            }
            
            // Tags
            if !review.tags.isEmpty {
                HStack {
                    ForEach(review.tags.prefix(3), id: \.self) { tag in
                        Text(tag)
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                    }
                    Spacer()
                }
            }
            
            // Comment
            Text(review.comment)
                .font(.subheadline)
                .lineLimit(nil)
            
            // Images (if any)
            if !review.images.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(review.images, id: \.self) { imageName in
                            Rectangle()
                                .fill(LinearGradient(
                                    colors: [.blue.opacity(0.3), .purple.opacity(0.4)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ))
                                .frame(width: 80, height: 80)
                                .cornerRadius(8)
                                .overlay(
                                    Image(systemName: "photo")
                                        .foregroundColor(.white.opacity(0.7))
                                )
                        }
                    }
                }
            }
        }
        .padding(16)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 1)
    }
}

#Preview {
    LocationDetailView(locationName: "Playa Valdevaqueros")
}
