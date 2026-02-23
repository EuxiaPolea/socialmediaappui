import 'package:flutter/material.dart';

// Entry point of the application
void main() {
  // runApp is the starting function that attaches the widget tree to the screen
  // MyApp is wrapped with const for better performance (compile-time constant)
  runApp(const MyApp());
}

// MyApp is a StatelessWidget - it doesn't change once built
// It serves as the root widget of the entire application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp provides Material Design structure and navigation
    return MaterialApp(
      // Hides the debug banner in the top-right corner
      debugShowCheckedModeBanner: false,
      title: 'Pinoy Plates',
      // ThemeData defines the visual appearance of the app
      theme: ThemeData(
        // ColorScheme.fromSeed generates a color palette from a seed color
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true, // Enables Material Design 3
      ),
      // home is the default route/widget shown when app starts
      home: const MyHomePage(title: '🇵🇭 Pinoy Plates'),
    );
  }
}

// MyHomePage is Stateful because it contains interactive elements that change
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// FoodPost model class - defines the structure of a food post
// Contains all data needed to display a single post
class FoodPost {
  final String title;           // Title of the food/dish
  final String description;      // Description of the dish
  final String imageUrl;         // URL of the food image
  final String userProfileImageUrl; // URL of the user's profile picture
  final String? videoUrl;        // Optional video URL (nullable)
  bool liked;                    // Tracks if the post is liked (mutable)

  FoodPost({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.userProfileImageUrl,
    this.videoUrl,
    this.liked = false,          // Default value is false (not liked)
  });
}

// Highlight model class - for the stories/highlights section
class Highlight {
  final String name;     // Name of the dish
  final String imageUrl; // Image URL for the highlight

  Highlight({
    required this.name,
    required this.imageUrl,
  });
}

// _MyHomePageState is the private State class for MyHomePage
// Contains all the logic and mutable data for the home screen
class _MyHomePageState extends State<MyHomePage> {
  // List of highlights for the horizontal scrollable stories section
  final List<Highlight> highlights = [
    Highlight(
      name: "Adobo",
      imageUrl: "https://cdn.apartmenttherapy.info/image/upload/f_jpg,q_auto:eco,c_fill,g_auto,w_1500,ar_16:9/k%2FPhoto%2FRecipes%2F2024-04-filipino-adobo%2Ffilipino-adobo-426",
    ),
    Highlight(
      name: "Sinigang",
      imageUrl: "https://cdn.apartmenttherapy.info/image/upload/f_jpg,q_auto:eco,c_fill,g_auto,w_1500,ar_4:3/k%2FPhoto%2FRecipes%2F2024-09-sinigang%2Fsinigang-362",
    ),
    Highlight(
      name: "Lechon",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTuf922XUACS7yWW6RGuKkg-Tmux_x6hJcOoQ&s",
    ),
    Highlight(
      name: "Pancit Bihon",
      imageUrl: "https://i0.wp.com/victoriarosefoodie.com/wp-content/uploads/2025/02/FIL08067-scaled.jpg?fit=2560%2C1707&ssl=1",
    ),
  ];

  // List of food posts to display in the feed
  final List<FoodPost> posts = [
    FoodPost(
      title: "Adobo",
      description: "Classic Filipino dish cooked in soy sauce and vinegar.",
      imageUrl: "https://cdn.apartmenttherapy.info/image/upload/f_jpg,q_auto:eco,c_fill,g_auto,w_1500,ar_16:9/k%2FPhoto%2FRecipes%2F2024-04-filipino-adobo%2Ffilipino-adobo-426",
      userProfileImageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHbnUacj0lojt7Y6-xmf6brpUh5woBbfx0PA&s",
    ),
    FoodPost(
      title: "Sinigang na Baboy",
      description: "Savory and sour pork soup with tamarind flavor.",
      imageUrl: "https://cdn.apartmenttherapy.info/image/upload/f_jpg,q_auto:eco,c_fill,g_auto,w_1500,ar_4:3/k%2FPhoto%2FRecipes%2F2024-09-sinigang%2Fsinigang-362",
      userProfileImageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHbnUacj0lojt7Y6-xmf6brpUh5woBbfx0PA&s",
    ),
    FoodPost(
      title: "Lechon",
      description: "Filipino island of Cebu is famous for its lechon, which is considered to be the juiciest.",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTuf922XUACS7yWW6RGuKkg-Tmux_x6hJcOoQ&s",
      userProfileImageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHbnUacj0lojt7Y6-xmf6brpUh5woBbfx0PA&s",
    ),
    FoodPost(
      title: "Pancit Bihon",
      description: "Bihon Guisado is a classic Filipino stir-fried noodle dish that's both flavorful and satisfying.",
      imageUrl: "https://i.ytimg.com/vi/8F1tlECWvZo/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLAEI8OV6_aHhEsR_-m89Z5zIZhTvw",
      userProfileImageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHbnUacj0lojt7Y6-xmf6brpUh5woBbfx0PA&s",
    ),
  ];

  // build method is called whenever the widget needs to be rendered
  @override
  Widget build(BuildContext context) {
    // Scaffold provides the basic material design layout structure
    return Scaffold(
      // Drawer is the sliding panel from the left (hamburger menu)
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero, // Removes default padding
          children: const [
            // DrawerHeader is a special widget for the top of drawer
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHbnUacj0lojt7Y6-xmf6brpUh5woBbfx0PA&s"),
                  ),
                  SizedBox(height: 10),
                  Text("Euxia Polea", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            // ListTile provides a standard list item with icon and text
            ListTile(leading: Icon(Icons.home), title: Text("Home")),
            ListTile(leading: Icon(Icons.person), title: Text("Profile")),
            ListTile(leading: Icon(Icons.settings), title: Text("Settings")),
            Divider(), // Visual separator line
            ListTile(leading: Icon(Icons.logout), title: Text("Logout")),
          ],
        ),
      ),
      backgroundColor: const Color(0xFFF0F2F5), // Light grey background (Facebook-style)

      // AppBar is the top navigation bar
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1, // Small shadow under appbar
        // Builder is needed to access the Scaffold context for opening drawer
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.blue),
            onPressed: () => Scaffold.of(context).openDrawer(), // Opens the drawer menu
          ),
        ),
        title: Text(
          widget.title, // Using the title passed from MyHomePage
          style: TextStyle(color: Colors.blue[800], fontWeight: FontWeight.bold),
        ),
        centerTitle: true, // Centers the title horizontally
      ),

      // SafeArea ensures content doesn't overlap with system UI (notch, status bar)
      body: SafeArea(
        child: Center( // Centers the ConstrainedBox horizontally
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600), // Limits width for tablet-like layout
            // ListView.builder efficiently builds a scrollable list
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: posts.length + 1, // +1 for the stories section at index 0
              itemBuilder: (context, index) {
                // First item (index 0) is the stories section
                if (index == 0) {
                  return _buildStoriesSection();
                }

                // For other indices, get the corresponding food post
                final food = posts[index - 1];

                // Card provides a elevated container with rounded corners
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  elevation: 1,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    children: [
                      // Post header with user info
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundImage: NetworkImage(food.userProfileImageUrl),
                            ),
                            const SizedBox(width: 8),
                            const Text("Pinoy Foodie", style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),

                      // Post title
                      Text(food.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 4),

                      // Post description
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text(food.description, textAlign: TextAlign.center),
                      ),
                      const SizedBox(height: 12),

                      // Post image - loads from network URL
                      Image.network(food.imageUrl, height: 300, width: double.infinity, fit: BoxFit.cover),
                      const Divider(height: 1),

                      // Social interaction buttons (Like, Comment, Share)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildSocialButton(
                            // Icon changes based on liked state
                            icon: food.liked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                            label: "Like",
                            color: food.liked ? Colors.blue : Colors.grey,
                            // setState triggers a rebuild when like is toggled
                            onTap: () => setState(() => food.liked = !food.liked),
                          ),
                          _buildSocialButton(icon: Icons.comment_outlined, label: "Comment", color: Colors.grey, onTap: () {}),
                          _buildSocialButton(icon: Icons.share_outlined, label: "Share", color: Colors.grey, onTap: () {}),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  // Helper widget that builds the horizontal scrolling stories section
  Widget _buildStoriesSection() {
    return SizedBox(
      height: 110,
      child: Center(
        child: ListView.builder(
          shrinkWrap: true, // Makes ListView take only needed space
          scrollDirection: Axis.horizontal, // Horizontal scrolling
          itemCount: highlights.length,
          itemBuilder: (context, i) {
            final highlight = highlights[i];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  // Circular container with blue border for story highlight
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.blue, width: 2)
                    ),
                    child: CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(highlight.imageUrl)
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(highlight.name, style: const TextStyle(fontSize: 12)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // Helper method to build consistent social interaction buttons
  // Promotes code reuse and maintainability
  Widget _buildSocialButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap
  }) {
    return TextButton.icon(
      onPressed: onTap, // Function to call when button is tapped
      icon: Icon(icon, color: color, size: 20),
      label: Text(label, style: TextStyle(color: color)),
    );
  }
}