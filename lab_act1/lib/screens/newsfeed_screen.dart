import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  final posts = const [
    {
      'userName': 'Cyrus Robles',
      'postContent': 'Kamusta! Ready for Lab Activity 2A in Mobile Programming.',
      'numOfLikes': 100,
      'hasImage': false,
      'date': 'October 11',
    },
    {
      'userName': 'Roben Juanatas',
      'postContent': 'Kicking off the holiday season with ICpEP-NCR!',
      'numOfLikes': 200,
      'hasImage': true,
      'date': 'December 2',
    },
    {
      'userName': 'Maria Santos',
      'postContent': 'Just finished refactoring our custom widgets for cleaner code.',
      'numOfLikes': 85,
      'hasImage': false,
      'date': 'November 15',
    },
    {
      'userName': 'John Reyes',
      'postContent': 'Testing responsive layouts across different screen sizes with ScreenUtil.',
      'numOfLikes': 142,
      'hasImage': true,
      'date': 'November 18',
    },
    {
      'userName': 'Angela Cruz',
      'postContent': 'Minimalist color palettes make mobile interfaces so much easier to read.',
      'numOfLikes': 94,
      'hasImage': false,
      'date': 'November 19',
    },
    {
      'userName': 'Kevin Mendoza',
      'postContent': 'Late night debugging session paid off—zero compilation errors!',
      'numOfLikes': 176,
      'hasImage': true,
      'date': 'November 20',
    },
    {
      'userName': 'Patricia Lim',
      'postContent': 'Excited for the upcoming CCIT student hackathon next month.',
      'numOfLikes': 128,
      'hasImage': false,
      'date': 'November 21',
    },
    {
      'userName': 'Daniel Garcia',
      'postContent': 'ListView.builder makes rendering large feeds smooth and efficient.',
      'numOfLikes': 210,
      'hasImage': true,
      'date': 'November 22',
    },
    {
      'userName': 'Sophia Tan',
      'postContent': 'Good luck to everyone presenting their project prototypes this week!',
      'numOfLikes': 67,
      'hasImage': false,
      'date': 'November 24',
    },
    {
      'userName': 'Mark Villanueva',
      'postContent': 'Always commit to a dedicated feature branch before pushing updates.',
      'numOfLikes': 153,
      'hasImage': true,
      'date': 'November 25',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsFeedCard(
          userName: post['userName'] as String,
          postContent: post['postContent'] as String,
          numOfLikes: post['numOfLikes'] as int,
          hasImage: post['hasImage'] as bool,
          date: post['date'] as String,
        );
      },
    );
  }
}