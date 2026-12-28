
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
        PostCard(
          username: 'Suraj',
          time: '15 minutes ago',
          caption: 'Enjoying my day! Have a wonderful day everyone. 😊',
          likes: '128k',
          imagePath: 'lib/assets/image/nirmal.png',
          color: const Color(0xFFE5DDF8),
          avatarPath: 'lib/assets/image/nirmal.png',
        ),

        const SizedBox(height: 16),
        PostCard(
          username: 'Anjali Verma',
          time: '1 hour ago',
          caption: "It's my b'day🎂🌹" ,
          likes: '8.6M',
          imagePath: 'lib/assets/image/logo.png',
          color: const Color(0xFFF8E7D9),
          avatarPath: 'lib/assets/image/logo.png',
        ),

        const SizedBox(height: 16),
        PostCard(
          username: 'Nirmal Maurya',
          time: '1 hour ago',
          caption: 'Coffee and music make my day better! ☕',
          likes: '5.1M',
          color: const Color(0xFFF8E7D9),
          avatarPath: 'lib/assets/image/dp.png',
          imagePath: 'lib/assets/image/dp.png',
        ),
      ],
    );
  }
}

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

class PostCard extends StatelessWidget {

  final String username;
  final String time;
  final String caption;
  final String likes;
  final String imagePath;
  final Color color;
  final String avatarPath;

  const PostCard({
    super.key,
    required this.username,
    required this.time,
    required this.caption,
    required this.likes,
    required this.imagePath,
    required this.color,
    required this.avatarPath,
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
            leading: CircleAvatar(
              radius: 23,
              backgroundImage: AssetImage(avatarPath),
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

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(caption),
          ),

          const SizedBox(height: 14),

          // Post Image
          Image.asset(
            imagePath,
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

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

 