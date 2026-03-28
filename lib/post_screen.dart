import 'package:flutter/material.dart';

class PostsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> posts;

  const PostsScreen({super.key, required this.posts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Posts')),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          return ListTile(
            title: Text(post['title'] ?? ''),
            subtitle: Text(post['body'] ?? ''),
          );
        },
      ),
    );
  }
}