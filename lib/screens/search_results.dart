
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SearchResultsScreen extends StatefulWidget {
  final String query;

  const SearchResultsScreen({
    super.key,
    required this.query,
  });

  @override
  State<SearchResultsScreen> createState() =>
      _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  static const Color navy = Color(0xFF004097);
  static const Color pageColor = Color(0xFFF4F8FB);
  static const Color textColor = Color(0xFF18181B);
  static const Color bodyColor = Color(0xFF52525B);
  static const Color borderColor = Color(0xFFD4D4D8);

  late TextEditingController searchController;

  String selectedPrice = 'Free';
  String selectedRating = '4.8+';

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController(text: widget.query);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _showFilterOptions(String filter) {
    final options = filter == 'Price'
        ? ['Free', 'Under ₹3,000', '₹3,000+']
        : ['4.5+', '4.8+'];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(22),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  filter,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 12),
                ...options.map((option) {
                  final selected = filter == 'Price'
                      ? selectedPrice == option
                      : selectedRating == option;

                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      option,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                      ),
                    ),
                    trailing: selected
                        ? const Icon(Icons.check, color: navy)
                        : null,
                    onTap: () {
                      setState(() {
                        if (filter == 'Price') {
                          selectedPrice = option;
                        } else {
                          selectedRating = option;
                        }
                      });
                      Navigator.pop(sheetContext);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 72,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      color: Colors.black,
      child: Row(
        children: [
          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Explore Courses',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Find your next course',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10,
                    color: Color(0xFFD4D4D8),
                  ),
                ),
              ],
            ),
          ),
          Stack(
            children: [
              const Icon(
                Icons.notifications_none_rounded,
                color: Colors.white,
                size: 24,
              ),
              Positioned(
                right: 1,
                top: 1,
                child: Container(
                  height: 7,
                  width: 7,
                  decoration: const BoxDecoration(
                    color: Color(0xFF20C9C3),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 48,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: const Color(0xFFE9EDF2),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search_rounded,
            size: 18,
            color: bodyColor,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: searchController,
              textInputAction: TextInputAction.search,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                color: textColor,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isCollapsed: true,
              ),
              onSubmitted: (value) {
                setState(() {});
              },
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                searchController.clear();
              });
            },
            child: const Icon(
              Icons.close_rounded,
              size: 18,
              color: bodyColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 104,
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: selected ? navy : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: selected ? navy : borderColor,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: selected ? Colors.white : textColor,
                ),
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 14,
              color: selected ? Colors.white : bodyColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilters() {
    return SizedBox(
      width: 227,
      height: 34,
      child: Row(
        children: [
          _buildFilterChip(
            label: 'Price: $selectedPrice',
            selected: true,
            onTap: () => _showFilterOptions('Price'),
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            label: 'Rating: $selectedRating',
            selected: true,
            onTap: () => _showFilterOptions('Rating'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return SizedBox(
      width: 350,
      height: 180,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.10),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(
              Icons.search_rounded,
              size: 32,
              color: navy,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No courses found',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              height: 1.5,
              color: textColor,
            ),
          ),
          const SizedBox(height: 8),
          const SizedBox(
            width: 350,
            child: Text(
              'Try adjusting your filters, clearing your search, or using broader terms.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w400,
                height: 1.5,
                color: bodyColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClearButton() {
    return SizedBox(
      height: 48,
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          setState(() {
            selectedPrice = 'Free';
            selectedRating = '4.8+';
            searchController.clear();
          });
        },
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: navy,
          side: const BorderSide(
            color: navy,
            width: 1.5,
          ),
          shape: const StadiumBorder(),
        ),
        child: const Text(
          'Clear Filters',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: navy,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    final items = [
      (Icons.home_rounded, 'Home'),
      (Icons.explore_outlined, 'Explore'),
      (Icons.menu_book_outlined, 'My Courses'),
      (Icons.favorite_border, 'Wishlist'),
      (Icons.account_balance_wallet_outlined, 'Wallet'),
      (Icons.person_outline, 'Profile'),
    ];

    return Container(
      height: 72,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final item = items[index];
          final selected = index == 1;

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if (index == 0 || index == 1) {
                Navigator.pop(context);
              } else if (index == 3) {
                Navigator.pushNamed(context, '/empty-wishlist');
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${item.$2} page route is not connected yet',
                    ),
                  ),
                );
              }
            },
            child: selected
                ? Container(
              width: 78,
              height: 36,
              padding: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                color: navy,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item.$1, size: 18, color: Colors.white),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      item.$2,
                      maxLines: 1,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            )
                : SizedBox(
              width: 42,
              height: 48,
              child: Icon(
                item.$1,
                size: 21,
                color: const Color(0xFF777777),
              ),
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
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
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(25),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(25),
                    ),
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(
                        20, 24, 20, 32,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSearchField(),
                          const SizedBox(height: 16),
                          _buildFilters(),
                          const SizedBox(height: 105),
                          Center(child: _buildEmptyState()),
                          const SizedBox(height: 16),
                          _buildClearButton(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          top: false,
          child: _buildBottomNavigation(),
        ),
      ),
    );
  }
}
