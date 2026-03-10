import 'package:flutter/material.dart';

class SearchPost {
  final int id;
  final bool isVideo;
  final bool isWide;

  const SearchPost({
    required this.id,
    this.isVideo = false,
    this.isWide = false,
  });
}

// =====================
// SEARCH SCREEN
// =====================
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  String _searchQuery = '';
  int _selectedCategory = 0;

  final List<Map<String, dynamic>> _categories = [
    {'label': 'For You', 'icon': Icons.auto_awesome},
    {'label': 'Reels', 'icon': Icons.play_circle_outline},
    {'label': 'Photos', 'icon': Icons.photo_outlined},
    {'label': 'Travel', 'icon': Icons.flight_outlined},
    {'label': 'Food', 'icon': Icons.restaurant_outlined},
    {'label': 'Music', 'icon': Icons.music_note_outlined},
    {'label': 'Fashion', 'icon': Icons.checkroom_outlined},
    {'label': 'Sports', 'icon': Icons.sports_basketball_outlined},
  ];

  final List<Map<String, String>> _recentSearches = [
    {'username': 'cairyl_ela', 'seed': 'cairyl'},
    {'username': 'flutter_dev', 'seed': 'flutter'},
    {'username': 'travel_ph', 'seed': 'travel'},
    {'username': 'food_recipes_ph', 'seed': 'food'},
    {'username': 'mobile_ui_design', 'seed': 'design'},
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) => setState(() => _searchQuery = value);

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _isSearching = false;
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // ── SEARCH BAR ──
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 38,
                      decoration: BoxDecoration(
                        color: const Color(0xFF262626),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: _onSearchChanged,
                        onTap: () => setState(() => _isSearching = true),
                        style: const TextStyle(
                            color: Colors.white, fontSize: 14),
                        decoration: InputDecoration(
                          hintText: 'Search',
                          hintStyle: const TextStyle(color: Colors.grey,
                              fontSize: 14),
                          prefixIcon: const Icon(Icons.search,
                              color: Colors.grey, size: 20),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? GestureDetector(
                            onTap: _clearSearch,
                            child: const Icon(
                                Icons.cancel, color: Colors.grey, size: 18),
                          )
                              : null,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 10),
                        ),
                      ),
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: _isSearching
                        ? TextButton(
                      key: const ValueKey('cancel'),
                      onPressed: _clearSearch,
                      child: const Text(
                        'Cancel',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    )
                        : const SizedBox(key: ValueKey('empty'), width: 0),
                  ),
                ],
              ),
            ),

            // ── BODY ──
            Expanded(
              child: _isSearching && _searchQuery.isEmpty
                  ? _buildRecentSearches()
                  : _isSearching && _searchQuery.isNotEmpty
                  ? _buildSearchResults()
                  : _buildExplore(),
            ),
          ],
        ),
      ),
    );
  }

  // ── RECENT SEARCHES ──
  Widget _buildRecentSearches() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 12),
          child: Text(
            'Recent',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        ..._recentSearches.map((user) =>
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                radius: 22,
                backgroundImage: NetworkImage(
                  'https://picsum.photos/seed/${user['seed']}/200/200',
                ),
              ),
              title: Text(
                user['username']!,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14),
              ),
              subtitle: const Text(
                'Username',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.close, color: Colors.grey, size: 18),
                onPressed: () => setState(() => _recentSearches.remove(user)),
              ),
              onTap: () {
                _searchController.text = user['username']!;
                setState(() => _searchQuery = user['username']!);
              },
            )),
      ],
    );
  }

  // ── SEARCH RESULTS ──
  Widget _buildSearchResults() {
    final results = List.generate(10, (i) =>
    {
      'username': '${_searchQuery.replaceAll(' ', '_')}_user$i',
      'name': '$_searchQuery ${i + 1}',
      'followers': '${(i + 1) * 1300}',
      'seed': '$_searchQuery$i',
    });

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: results.length,
      itemBuilder: (context, index) {
        final user = results[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundImage: NetworkImage(
                  'https://picsum.photos/seed/${user['seed']}/200/200',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user['username']!,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14),
                    ),
                    Text(
                      '${user['followers']} followers',
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.grey),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Follow',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ── EXPLORE GRID ──
  Widget _buildExplore() {
    return CustomScrollView(
      slivers: [
        // Category chips
        SliverToBoxAdapter(
          child: Container(
            height: 42,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final isSelected = _selectedCategory == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedCategory = index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.white : const Color(
                          0xFF262626),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _categories[index]['icon'] as IconData,
                          size: 14,
                          color: isSelected ? Colors.black : Colors.white,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          _categories[index]['label'] as String,
                          style: TextStyle(
                            color: isSelected ? Colors.black : Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        // Instagram Grid
        SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 1,
            crossAxisSpacing: 1,
          ),
          delegate: SliverChildBuilderDelegate(
                (context, index) {
              return Container(
                color: Colors.grey[900],
                child: Image.network(
                  'https://picsum.photos/seed/explore$index/300/300',
                  fit: BoxFit.cover,
                ),
              );
            },
            childCount: 30,
          ),
        ),
      ],
    );
  }
}