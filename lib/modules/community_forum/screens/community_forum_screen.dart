import 'package:flutter/material.dart';
import '../../../models/forum_post.dart';
import '../widgets/post_card.dart';
import 'create_edit_post_screen.dart';
import 'post_detail_screen.dart';

class CommunityForumScreen extends StatefulWidget {
  const CommunityForumScreen({super.key});

  @override
  State<CommunityForumScreen> createState() => _CommunityForumScreenState();
}

class _CommunityForumScreenState extends State<CommunityForumScreen> {
  List<ForumPost> _posts = [];
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _loadDummyPosts();
  }

  void _loadDummyPosts() {
    _posts = [
      ForumPost(
        id: '1',
        authorId: 'user1',
        authorName: 'Ramesh Patel',
        authorAvatar: '👨‍🌾',
        content: 'My wheat crop is showing yellow leaves. I\'m using proper fertilizer but still facing this issue. Any suggestions? The soil is clay loam and weather has been dry lately.',
        attachments: [
          'https://via.placeholder.com/400x300?text=Yellow+Wheat',
          'https://via.placeholder.com/400x300?text=Close+up',
        ],
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        likesCount: 15,
        tags: ['wheat', 'pest', 'fertilizer'],
        replies: [
          ForumReply(
            id: 'r1',
            authorId: 'user2',
            authorName: 'Dr. Sharma',
            authorAvatar: '👨‍⚕️',
            content: 'This looks like nitrogen deficiency. I recommend applying urea at 50kg per acre. Also check for root rot.',
            createdAt: DateTime.now().subtract(const Duration(hours: 1)),
            likesCount: 8,
          ),
          ForumReply(
            id: 'r2',
            authorId: 'user3',
            authorName: 'Priya Singh',
            authorAvatar: '👩‍🌾',
            content: 'I faced similar issue last year. Along with fertilizer, ensure proper watering. Yellow leaves can also mean overwatering.',
            createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
            likesCount: 5,
          ),
        ],
      ),
      ForumPost(
        id: '2',
        authorId: 'user4',
        authorName: 'Suresh Kumar',
        authorAvatar: '🧑‍🌾',
        content: 'Just installed a drip irrigation system on my 5-acre farm. Water consumption reduced by 60%! Crop yield also improved. Highly recommend for everyone.',
        attachments: [
          'https://via.placeholder.com/400x300?text=Drip+System',
        ],
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
        likesCount: 32,
        tags: ['irrigation', 'technology', 'success story'],
        replies: [
          ForumReply(
            id: 'r3',
            authorId: 'user5',
            authorName: 'Amit Verma',
            authorAvatar: '👨‍🌾',
            content: 'Which brand did you use? What was the total cost?',
            createdAt: DateTime.now().subtract(const Duration(hours: 4)),
            likesCount: 3,
          ),
          ForumReply(
            id: 'r4',
            authorId: 'user4',
            authorName: 'Suresh Kumar',
            authorAvatar: '🧑‍🌾',
            content: 'Used Jain brand. Cost around ₹80,000 for 5 acres including installation. Govt subsidy reduced it to ₹50,000.',
            createdAt: DateTime.now().subtract(const Duration(hours: 3)),
            likesCount: 7,
          ),
        ],
      ),
      ForumPost(
        id: '3',
        authorId: 'user6',
        authorName: 'Lakshmi Devi',
        authorAvatar: '👩‍🌾',
        content: 'Tomato prices crashed in my area from ₹40/kg to ₹5/kg. Spent ₹2 lakhs on cultivation. What should I do? Should I wait or sell at current price?',
        attachments: [],
        createdAt: DateTime.now().subtract(const Duration(hours: 8)),
        likesCount: 28,
        tags: ['market', 'tomato', 'advice needed'],
        replies: [
          ForumReply(
            id: 'r5',
            authorId: 'user7',
            authorName: 'Agricultural Expert',
            authorAvatar: '🎓',
            content: 'Try making tomato paste or puree. It has longer shelf life. Also contact nearby hotels and restaurants for bulk orders.',
            createdAt: DateTime.now().subtract(const Duration(hours: 7)),
            likesCount: 12,
          ),
        ],
      ),
      ForumPost(
        id: '4',
        authorId: 'user8',
        authorName: 'Vijay Reddy',
        authorAvatar: '👨‍🌾',
        content: 'Heavy rainfall warning for next week. How can I protect my standing cotton crop? Already applied pesticide 3 days ago.',
        attachments: [
          'https://via.placeholder.com/400x300?text=Cotton+Field',
        ],
        createdAt: DateTime.now().subtract(const Duration(hours: 10)),
        likesCount: 18,
        tags: ['cotton', 'weather', 'urgent'],
        replies: [
          ForumReply(
            id: 'r6',
            authorId: 'user9',
            authorName: 'Weather Expert',
            authorAvatar: '🌦️',
            content: 'Ensure proper drainage. If possible, create small channels to avoid waterlogging. Apply fungicide after rain stops.',
            createdAt: DateTime.now().subtract(const Duration(hours: 9)),
            likesCount: 9,
          ),
        ],
      ),
      ForumPost(
        id: '5',
        authorId: 'user10',
        authorName: 'Kiran Joshi',
        authorAvatar: '🧑‍🌾',
        content: 'Started organic farming this year. Using vermicompost and neem oil. Results are amazing! Vegetables taste better and I\'m getting premium prices at organic market.',
        attachments: [
          'https://via.placeholder.com/400x300?text=Organic+Veggies',
          'https://via.placeholder.com/400x300?text=Vermicompost',
        ],
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        likesCount: 45,
        tags: ['organic', 'success story', 'sustainable'],
        replies: [
          ForumReply(
            id: 'r7',
            authorId: 'user11',
            authorName: 'Neha Gupta',
            authorAvatar: '👩‍🌾',
            content: 'Great to hear! How did you get organic certification? What\'s the process?',
            createdAt: DateTime.now().subtract(const Duration(hours: 20)),
            likesCount: 6,
          ),
          ForumReply(
            id: 'r8',
            authorId: 'user10',
            authorName: 'Kiran Joshi',
            authorAvatar: '🧑‍🌾',
            content: 'Applied through APEDA. Takes 2-3 years for full certification but you can start selling as organic after 1 year with proper documentation.',
            createdAt: DateTime.now().subtract(const Duration(hours: 18)),
            likesCount: 8,
          ),
        ],
      ),
    ];
    setState(() {});
  }

  void _createPost() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CreateEditPostScreen(),
      ),
    );

    if (result != null && result is ForumPost) {
      setState(() {
        _posts.insert(0, result);
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Post created successfully!')),
        );
      }
    }
  }

  void _editPost(ForumPost post) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CreateEditPostScreen(post: post),
      ),
    );

    if (result != null && result is ForumPost) {
      setState(() {
        final index = _posts.indexWhere((p) => p.id == result.id);
        if (index != -1) {
          _posts[index] = result;
        }
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Post updated successfully!')),
        );
      }
    }
  }

  void _deletePost(ForumPost post) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Post'),
        content: const Text('Are you sure you want to delete this post? This action cannot be undone.'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _posts.removeWhere((p) => p.id == post.id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Post deleted')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _toggleLike(ForumPost post) {
    setState(() {
      final index = _posts.indexWhere((p) => p.id == post.id);
      if (index != -1) {
        _posts[index] = post.copyWith(
          isLiked: !post.isLiked,
          likesCount: post.isLiked ? post.likesCount - 1 : post.likesCount + 1,
        );
      }
    });
  }

  void _openPostDetail(ForumPost post) async {
    final updatedPost = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PostDetailScreen(post: post),
      ),
    );

    if (updatedPost != null && updatedPost is ForumPost) {
      setState(() {
        final index = _posts.indexWhere((p) => p.id == updatedPost.id);
        if (index != -1) {
          _posts[index] = updatedPost;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Community Forum',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Filter chips
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('All', Icons.forum),
                  const SizedBox(width: 8),
                  _buildFilterChip('Questions', Icons.help_outline),
                  const SizedBox(width: 8),
                  _buildFilterChip('Success Stories', Icons.celebration),
                  const SizedBox(width: 8),
                  _buildFilterChip('Urgent', Icons.warning_amber),
                  const SizedBox(width: 8),
                  _buildFilterChip('Market', Icons.store),
                ],
              ),
            ),
          ),

          // Posts list
          Expanded(
            child: _posts.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.forum_outlined,
                          size: 80,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No posts yet',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Be the first to share something!',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: () async {
                      await Future.delayed(const Duration(seconds: 1));
                      _loadDummyPosts();
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: _posts.length,
                      itemBuilder: (context, index) {
                        return PostCard(
                          post: _posts[index],
                          onTap: () => _openPostDetail(_posts[index]),
                          onLike: () => _toggleLike(_posts[index]),
                          onEdit: () => _editPost(_posts[index]),
                          onDelete: () => _deletePost(_posts[index]),
                          isOwner: _posts[index].authorName == 'You',
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createPost,
        backgroundColor: const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Create Post'),
      ),
    );
  }

  Widget _buildFilterChip(String label, IconData icon) {
    final isSelected = _selectedFilter == label;
    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: isSelected ? Colors.white : Colors.grey.shade700),
          const SizedBox(width: 4),
          Text(label),
        ],
      ),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedFilter = label;
        });
      },
      selectedColor: const Color(0xFF4CAF50),
      backgroundColor: Colors.grey.shade200,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.grey.shade700,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
