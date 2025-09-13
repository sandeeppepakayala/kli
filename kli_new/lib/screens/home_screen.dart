import 'package:flutter/material.dart';
import 'search_screen.dart';
import 'add_post_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import '../widgets/post_card.dart';
import '../models/post.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0; // track selected tab

  // Screens for each tab
  final List<Widget> _screens = [
    const FeedScreen(),        // Feed with posts
    const SearchScreen(),
    const AddPostScreen(),
    const NotificationsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex], // show selected screen
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // update tab
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifications'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// Separate FeedScreen for posts
class FeedScreen extends StatelessWidget {
  const FeedScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final posts = [
      Post(
        username: 'Alice',
        avatarUrl: 'https://i.pravatar.cc/150?img=1',
        imageUrl: 'https://picsum.photos/400/200?random=1',
        caption: 'Hello Kli!',
      ),
      Post(
        username: 'Bob',
        avatarUrl: 'https://i.pravatar.cc/150?img=2',
        imageUrl: 'https://picsum.photos/400/200?random=2',
        caption: 'My first post!',
      ),
      Post(
        username: 'Charlie',
        avatarUrl: 'https://i.pravatar.cc/150?img=3',
        imageUrl: 'https://picsum.photos/400/200?random=3',
        caption: 'Flutter is awesome!',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Kli Feed')),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          return PostCard(post: posts[index]);
        },
      ),
    );
  }
}
