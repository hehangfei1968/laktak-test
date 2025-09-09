import SwiftUI

// MARK: - Models
struct Location {
    let id = UUID()
    let name: String
    let rating: Double
    let distance: String
    let views: Int
    let userName: String
    let userAvatar: String
    let imageName: String
    let isVideo: Bool
}

struct ContentView: View {
    @State private var selectedCity = "Barcelona"
    @State private var selectedCategory = "Nearby"
    
    let cities = ["Barcelona", "Madrid", "Valencia", "Seville"]
    let categories = ["Nearby", "Bando", "Indoor", "Beach"]
    
    let sampleLocations = [
        Location(name: "Camino de Bonal", rating: 4.6, distance: "4.02 km", views: 239, userName: "Julian", userAvatar: "person.circle.fill", imageName: "location1", isVideo: false),
        Location(name: "Playa Valdevaqueros", rating: 4.6, distance: "4.02 km", views: 239, userName: "David", userAvatar: "person.circle.fill", imageName: "location2", isVideo: true),
        Location(name: "C/ del Castell", rating: 4.8, distance: "15.52 km", views: 100, userName: "Joanna", userAvatar: "person.circle.fill", imageName: "location3", isVideo: false),
        Location(name: "C/ del Castell", rating: 4.6, distance: "24.82 km", views: 66, userName: "Max", userAvatar: "person.circle.fill", imageName: "location4", isVideo: true)
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Top Header
                    headerView
                    
                    // Category Filters
                    categoryFilterView
                    
                    // Main Content
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(sampleLocations, id: \.id) { location in
                                LocationCard(location: location)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 16)
                    }
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
        .overlay(alignment: .bottom) {
            customTabBar
        }
    }
    
    // MARK: - Header View
    private var headerView: some View {
        HStack {
            // City Selector
            Menu {
                ForEach(cities, id: \.self) { city in
                    Button(city) {
                        selectedCity = city
                    }
                }
            } label: {
                HStack {
                    Text(selectedCity)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                    
                    Image(systemName: "chevron.down")
                        .foregroundColor(.primary)
                        .font(.caption)
                }
            }
            
            Spacer()
            
            // Add Button
            Button(action: {}) {
                Image(systemName: "plus")
                    .font(.title2)
                    .foregroundColor(.primary)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
    }
    
    // MARK: - Category Filter View
    private var categoryFilterView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(categories, id: \.self) { category in
                    CategoryButton(
                        title: category,
                        icon: iconForCategory(category),
                        isSelected: selectedCategory == category
                    ) {
                        selectedCategory = category
                    }
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.top, 16)
    }
    
    // MARK: - Custom Tab Bar
    private var customTabBar: some View {
        HStack {
            TabBarButton(icon: "safari", title: "Explore", isSelected: true)
            TabBarButton(icon: "person.2", title: "Communities")
            
            // Center Add Button
            Button(action: {}) {
                ZStack {
                    Circle()
                        .fill(Color.black)
                        .frame(width: 56, height: 56)
                    
                    Image(systemName: "plus")
                        .font(.title2)
                        .foregroundColor(.white)
                }
            }
            
            TabBarButton(icon: "star", title: "Grow")
            TabBarButton(icon: "map", title: "My Journey")
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 8)
        .background(
            Rectangle()
                .fill(.ultraThinMaterial)
                .ignoresSafeArea()
        )
    }
    
    private func iconForCategory(_ category: String) -> String {
        switch category {
        case "Nearby": return "location"
        case "Bando": return "calendar"
        case "Indoor": return "house"
        case "Beach": return "umbrella.fill"
        default: return "circle"
        }
    }
}

// MARK: - Location Card
struct LocationCard: View {
    let location: Location
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Image Section
            ZStack(alignment: .topTrailing) {
                Rectangle()
                    .fill(LinearGradient(
                        colors: [.green.opacity(0.3), .brown.opacity(0.4)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .aspectRatio(16/10, contentMode: .fit)
                    .overlay(
                        // Placeholder for actual image
                        Image(systemName: "photo")
                            .font(.system(size: 40))
                            .foregroundColor(.white.opacity(0.7))
                    )
                
                if location.isVideo {
                    Button(action: {}) {
                        Circle()
                            .fill(.black.opacity(0.6))
                            .frame(width: 44, height: 44)
                            .overlay(
                                Image(systemName: "play.fill")
                                    .foregroundColor(.white)
                                    .font(.title3)
                            )
                    }
                    .padding(12)
                }
            }
            
            // Content Section
            VStack(alignment: .leading, spacing: 8) {
                Text(location.name)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                HStack(spacing: 16) {
                    // Rating
                    HStack(spacing: 4) {
                        Text(String(format: "%.1f", location.rating))
                            .fontWeight(.medium)
                        Image(systemName: "star.fill")
                            .foregroundColor(.orange)
                            .font(.caption)
                    }
                    
                    // Distance
                    Text(location.distance)
                        .foregroundColor(.secondary)
                    
                    // Views
                    Text("\(location.views) views")
                        .foregroundColor(.secondary)
                }
                .font(.subheadline)
                
                // User Info
                HStack(spacing: 8) {
                    Image(systemName: location.userAvatar)
                        .foregroundColor(.blue)
                        .font(.title3)
                    
                    Text(location.userName)
                        .font(.subheadline)
                        .foregroundColor(.primary)
                }
            }
            .padding(16)
        }
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
    }
}

// MARK: - Category Button
struct CategoryButton: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.subheadline)
                
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.medium)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(isSelected ? Color.black : Color(.systemBackground))
            )
            .foregroundColor(isSelected ? .white : .primary)
        }
    }
}

// MARK: - Tab Bar Button
struct TabBarButton: View {
    let icon: String
    let title: String
    let isSelected: Bool
    
    init(icon: String, title: String, isSelected: Bool = false) {
        self.icon = icon
        self.title = title
        self.isSelected = isSelected
    }
    
    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 20))
            
            Text(title)
                .font(.caption2)
        }
        .foregroundColor(isSelected ? .black : .gray)
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    ContentView()
}
