
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'search_results.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  static const Color navy = Color(0xFF004097);
  static const Color pageColor = Color(0xFFF4F8FB);
  static const Color textColor = Color(0xFF18181B);
  static const Color mutedColor = Color(0xFF71717A);
  static const Color borderColor = Color(0xFFD4D4D8);

  final TextEditingController _searchController =
  TextEditingController(text: 'Strength');

  final List<String> recentSearches = [
    'Strength Training',
    'Sports Nutrition',
    'Personal Trainer',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search(String value) {
    final query = value.trim();

    if (query.isEmpty) return;

    setState(() {
      recentSearches.remove(query);
      recentSearches.insert(0, query);

      if (recentSearches.length > 5) {
        recentSearches.removeLast();
      }
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SearchResultsScreen(query: query),
      ),
    );
  }

  void _selectTopic(String topic) {
    _searchController.text = topic;
    _search(topic);
  }

  // HEADER

  Widget _buildHeader() {
    return Container(
      height: 72,
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const SizedBox(
              width: 20,
              height: 20,
              child: Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const SizedBox(
            width: 50,
            height: 21,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Search',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const Spacer(),

          // Notification bell with green indicator
          GestureDetector(
            onTap: () {},
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(
                  Icons.notifications_none_rounded,
                  size: 24,
                  color: Colors.white,
                ),
                Positioned(
                  top: 0,
                  right: -1,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFF22C55E),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // SEARCH FIELD

  Widget _buildSearchField() {
    return Container(
      height: 48,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: navy,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search,
            size: 18,
            color: mutedColor,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _searchController,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: textColor,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Search courses...',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  color: mutedColor,
                ),
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              textInputAction: TextInputAction.search,
              onSubmitted: _search,
            ),
          ),
          GestureDetector(
            onTap: () {
              _searchController.clear();
              setState(() {});
            },
            child: const Icon(
              Icons.close,
              size: 18,
              color: mutedColor,
            ),
          ),
        ],
      ),
    );
  }

  // SECTION TITLE

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: textColor,
        height: 1.5,
      ),
    );
  }

  // RECENT SEARCH ITEM

  Widget _buildRecentSearch(String search) {
    return SizedBox(
      height: 18,
      child: Row(
        children: [
          const Icon(
            Icons.history,
            size: 18,
            color: mutedColor,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: () {
                _searchController.text = search;
                _search(search);
              },
              child: Text(
                search,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: textColor,
                  height: 1.5,
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                recentSearches.remove(search);
              });
            },
            child: const Icon(
              Icons.close,
              size: 16,
              color: mutedColor,
            ),
          ),
        ],
      ),
    );
  }

  // TOPIC CHIP

  Widget _buildTopicChip({
    required String label,
    required double width,
    required Color backgroundColor,
    Color borderColor = Colors.transparent,
  }) {
    return GestureDetector(
      onTap: () => _selectTopic(label),
      child: Container(
        width: width,
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: borderColor,
            width: borderColor == Colors.transparent ? 0 : 1,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          maxLines: 1,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  // POPULAR TOPICS

  Widget _buildPopularTopics() {
    return SizedBox(
      width: 350,
      height: 72,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          _buildTopicChip(
            label: 'Fitness',
            width: 74,
            backgroundColor: const Color(0xFFD8E9FF),
          ),
          _buildTopicChip(
            label: 'Nutrition',
            width: 84,
            backgroundColor: const Color(0xFFD5D1FF),
          ),
          _buildTopicChip(
            label: 'Sports',
            width: 71,
            backgroundColor: const Color(0xFFD8FFFF),
          ),
          _buildTopicChip(
            label: 'Yoga',
            width: 64,
            backgroundColor: const Color(0xFFD8E9FF),
          ),
          _buildTopicChip(
            label: 'Personal Training',
            width: 139,
            backgroundColor: Colors.white,
            borderColor: borderColor,
          ),
        ],
      ),
    );
  }

  // MAIN BUILD

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: pageColor,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          top: true,
          bottom: false,
          child: Column(
            children: [
              _buildHeader(),

              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: pageColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 24,
                        left: 20,
                        right: 20,
                        bottom: 32,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSearchField(),

                          const SizedBox(height: 24),

                          _buildSectionTitle('Recent Searches'),

                          const SizedBox(height: 12),

                          ...recentSearches.map(
                                (search) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _buildRecentSearch(search),
                            ),
                          ),

                          const SizedBox(height: 12),

                          _buildSectionTitle('Popular Topics'),

                          const SizedBox(height: 12),

                          _buildPopularTopics(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
