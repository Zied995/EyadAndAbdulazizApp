import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            AbdulazizView()
                .tabItem {
                    Label("صفحة عبدالعزيز", systemImage: "person.circle.fill")
                }
                .tag(0)
            
            EyadView()
                .tabItem {
                    Label("صفحة إياد", systemImage: "book.fill")
                }
                .tag(1)
        }
        .accentColor(.purple)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
