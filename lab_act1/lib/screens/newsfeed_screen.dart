import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: 'Alfred Navida',
          postContent:
              'Late night grind on my laptop trying to finish all my requirements.',
          numOfLikes: 45,
          date: '2 hrs ago',
          profileImageUrl: 'https://picsum.photos/seed/navida_avatar/200/200',
          imageUrl: 'https://picsum.photos/id/180/600/400',
        ),
        PostCard(
          userName: 'Cyrus Rj Robles',
          postContent: 'Hanging out with this cute puppy over the weekend.',
          numOfLikes: 89,
          date: '4 hrs ago',
          profileImageUrl: 'https://picsum.photos/seed/navida_user2/200/200',
          imageUrl: 'https://picsum.photos/id/237/600/400',
        ),
        PostCard(
          userName: 'NU CCIT Manila',
          postContent: 'Stay sharp and focused this semester, Nationalians!',
          numOfLikes: 120,
          date: '5 hrs ago',
          profileImageUrl: 'assets/images/NUCCITLogo_Black.png',
          imageUrl: 'assets/images/download.jpg',
        ),
        PostCard(
          userName: 'Mark Santos',
          postContent: 'Anyone free to review later after class?',
          numOfLikes: 12,
          date: '1 day ago',
          profileImageUrl: '',
          imageUrl: '',
        ),
      ],
    );
  }
}