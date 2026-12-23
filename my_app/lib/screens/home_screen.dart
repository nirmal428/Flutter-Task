
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int selectedIndex = 0;

  // Bottom Navigation Pages
  final List<Widget> pages = [
    const HomeFeed(),
    const Center(child: Text('Explore Screen')),
    const Center(child: Text('Create Post Screen')),
    const Center(child: Text('Profile Screen')),
  ];

  // Bottom Navigation
  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F6FB),

      // App Bar
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Socially',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color(0xFF6750A4),
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_outlined),
          ),
        ],
      ),

      // Body
      body: pages[selectedIndex],

      // Bottom Navigation Bar
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: onItemTapped,

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),

          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Explore',
          ),

          NavigationDestination(
            icon: Icon(Icons.add_box_outlined),
            label: 'Create',
          ),

          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// HOME FEED SCREEN
class HomeFeed extends StatelessWidget {
  const HomeFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),

      children: [

        const Text(
          'My Feed',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        const Text(
          'Stories',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 100,

          child: ListView(
            scrollDirection: Axis.horizontal,

            children: const [
              StoryItem(name: 'Your Story', icon: Icons.add),
              StoryItem(name: 'Aarav', icon: Icons.person),
              StoryItem(name: 'Priya', icon: Icons.person),
              StoryItem(name: 'Rahul', icon: Icons.person),
              StoryItem(name: 'Neha', icon: Icons.person),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Posts
        const PostCard(
          username: 'Nirmal Maurya',
          time: '15 minutes ago',
          caption: 'Enjoying my day! Have a wonderful day everyone. 😊',
          likes: '128k',
          icon: Icons.person_4_outlined,
          color: Color(0xFFE5DDF8),
        ),

        const SizedBox(height: 16),

        const PostCard(
          username: 'Anjali Verma',
          time: '1 hour ago',
          caption: 'flowwer and music make my day better 🌹',
          likes: '8.6M',
          icon: Icons.face_3_outlined,
          color: Color(0xFFF8E7D9),
        ),
        const SizedBox(height: 16),

        const PostCard(
          username: 'Priyanshi Verma',
          time: '1 hour ago',
          caption: 'Coffee and music make my day better! ☕',
          likes: '8',
          icon: Icons.local_cafe,
          color: Color(0xFFF8E7D9),
        ),
      ],
    );
  }
}

// STORY WIDGET
class StoryItem extends StatelessWidget {
  final String name;
  final IconData icon;

  const StoryItem({
    super.key,
    required this.name,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75,
      margin: const EdgeInsets.only(right: 12),

      child: Column(
        children: [

          CircleAvatar(
            radius: 29,
            backgroundColor: const Color(0xFFE8E1F5),
            child: Icon(
              icon,
              color: const Color(0xFF6750A4),
            ),
          ),

          const SizedBox(height: 7),

          Text(
            name,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

// POST CARD WIDGET
class PostCard extends StatelessWidget {

  final String username;
  final String time;
  final String caption;
  final String likes;
  final IconData icon;
  final Color color;

  const PostCard({
    super.key,
    required this.username,
    required this.time,
    required this.caption,
    required this.likes,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      clipBehavior: Clip.antiAlias,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.person),
            ),

            title: Text(
              username,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            subtitle: Text(time),

            trailing: const Icon(Icons.more_horiz),
          ),

          // Caption
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(caption),
          ),

          const SizedBox(height: 14),

          // Post Image Placeholder
          Container(
            height: 180,
            width: double.infinity,
            color: color,

            child: Icon(
              icon,
              size: 90,
              color: const Color(0xFF6750A4),
            ),
          ),

          // Like and Comment Buttons
          Row(
            children: [

              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.favorite_border),
              ),

              Text(likes),

              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.comment_outlined),
              ),

              const Spacer(),

              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.bookmark_border),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
