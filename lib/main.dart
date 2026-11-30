import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Login',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2457F5)),
      useMaterial3: true,
    ),
    home: const LoginPage(),
  );
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => OtpPage(phoneNumber: _phoneController.text.trim()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF7F8FC),
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: Color(0xFFE7E9F1)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEAF0FF),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.phone_android_rounded,
                          color: Color(0xFF2457F5),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Text(
                        'Welcome back',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 8),
                      const Text('Enter your phone number to continue.'),
                      const SizedBox(height: 28),
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Phone number',
                          hintText: 'Enter phone number',
                          prefixIcon: Icon(Icons.phone_outlined),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          final phone = value?.trim() ?? '';
                          if (phone.isEmpty) {
                            return 'Please enter your phone number';
                          }
                          if (phone.length < 10) {
                            return 'Enter a valid phone number';
                          }
                          return null;
                        },
                        onFieldSubmitted: (_) => _submit(),
                      ),
                      const SizedBox(height: 20),
                      FilledButton(
                        onPressed: _submit,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(52),
                        ),
                        child: const Text('Submit'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class OtpPage extends StatefulWidget {
  const OtpPage({super.key, required this.phoneNumber});

  final String phoneNumber;

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  static const _demoOtp = '123456';
  final _otpController = TextEditingController();
  String? _errorMessage;

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  void _verify() {
    FocusScope.of(context).unfocus();
    if (_otpController.text == _demoOtp) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const ComicsHomePage()),
        (route) => false,
      );
      return;
    }
    setState(() => _errorMessage = 'That code is incorrect. Try again.');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF7F8FC),
    appBar: AppBar(
      backgroundColor: const Color(0xFFF7F8FC),
      title: const Text('Verify your phone'),
    ),
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: Color(0xFFE7E9F1)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF0FF),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.mark_email_read_outlined,
                        color: Color(0xFF2457F5),
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      'Enter your OTP',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'A verification code was sent to ${widget.phoneNumber}.',
                    ),
                    const SizedBox(height: 28),
                    TextField(
                      controller: _otpController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 6,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      style: const TextStyle(
                        fontSize: 24,
                        letterSpacing: 10,
                        fontWeight: FontWeight.w600,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'One-time password',
                        hintText: '••••••',
                        counterText: '',
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (_) => _verify(),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Demo OTP: $_demoOtp',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Color(0xFF626B7A)),
                    ),
                    if (_errorMessage != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        _errorMessage!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: _verify,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                      ),
                      child: const Text('Verify OTP'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class ComicsHomePage extends StatefulWidget {
  const ComicsHomePage({super.key});

  @override
  State<ComicsHomePage> createState() => _ComicsHomePageState();
}

class _ComicsHomePageState extends State<ComicsHomePage> {
  String _language = 'English';
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF7F8FC),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFF2457F5),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.auto_stories_rounded,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'ComicVerse',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF172033),
                ),
              ),
              const Spacer(),
              PopupMenuButton<String>(
                tooltip: 'Select language',
                initialValue: _language,
                onSelected: (value) => setState(() => _language = value),
                itemBuilder: (context) => const [
                  PopupMenuItem(value: 'English', child: Text('English')),
                  PopupMenuItem(value: 'Tamil', child: Text('Tamil')),
                  PopupMenuItem(value: 'Hindi', child: Text('Hindi')),
                ],
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.language_rounded, size: 20),
                      const SizedBox(width: 4),
                      Text(_language),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 4),
              IconButton(
                tooltip: 'Profile',
                onPressed: () {},
                icon: const CircleAvatar(
                  radius: 17,
                  backgroundColor: Color(0xFFFFC857),
                  child: Icon(Icons.person_rounded, color: Color(0xFF513B00)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [Color(0xFF293A9D), Color(0xFF7652D5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'YOUR NEXT\nADVENTURE AWAITS',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    height: 1.1,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Discover stories made for every kind of reader.',
                  style: TextStyle(color: Color(0xFFE5E4FF)),
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(backgroundColor: Colors.white),
                  child: const Text(
                    'Start reading',
                    style: TextStyle(color: Color(0xFF293A9D)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Text(
            'Categories',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _CategoryChip(label: 'Action', icon: Icons.bolt_rounded),
              _CategoryChip(label: 'Romance', icon: Icons.favorite_rounded),
              _CategoryChip(label: 'Fantasy', icon: Icons.auto_awesome_rounded),
              _CategoryChip(
                label: 'Comedy',
                icon: Icons.sentiment_very_satisfied_rounded,
              ),
            ],
          ),
          const SizedBox(height: 28),
          Text(
            'Trending now',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),
          const _ComicRow(
            comics: [
              _ComicDetails('Neon Ninjas', Color(0xFFE0568A)),
              _ComicDetails('Dragon Run', Color(0xFFF39C4A)),
              _ComicDetails('Black Orbit', Color(0xFF3949AB)),
            ],
          ),
          const SizedBox(height: 28),
          Text(
            'Popular this week',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),
          const _ComicRow(
            comics: [
              _ComicDetails('Star Chasers', Color(0xFFFF8A65)),
              _ComicDetails('Moonlight', Color(0xFF5C6BC0)),
              _ComicDetails('Wild City', Color(0xFF26A69A)),
            ],
          ),
          const SizedBox(height: 28),
          Text(
            'New & popular',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),
          const _ComicRow(
            comics: [
              _ComicDetails('Paper Planets', Color(0xFF7E57C2)),
              _ComicDetails('Sunset Club', Color(0xFFEF6C6C)),
              _ComicDetails('The Last Mage', Color(0xFF00897B)),
            ],
          ),
        ],
      ),
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: _selectedTab,
      onDestinationSelected: (index) {
        if (index == 1) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const ComicSearchPage(),
            ),
          );
        } else {
          setState(() => _selectedTab = index);
        }
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.search_rounded),
          label: 'Search',
        ),
        NavigationDestination(
          icon: Icon(Icons.local_library_outlined),
          selectedIcon: Icon(Icons.local_library_rounded),
          label: 'Library',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline_rounded),
          selectedIcon: Icon(Icons.person_rounded),
          label: 'Profile',
        ),
      ],
    ),
  );
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) => ActionChip(
    avatar: Icon(icon, size: 18, color: const Color(0xFF2457F5)),
    label: Text(label),
    onPressed: () {},
  );
}

class _ComicDetails {
  const _ComicDetails(this.title, this.color);

  final String title;
  final Color color;
}

class _ComicRow extends StatelessWidget {
  const _ComicRow({required this.comics});

  final List<_ComicDetails> comics;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 180,
    child: ListView(
      scrollDirection: Axis.horizontal,
      children: comics
          .map((comic) => _ComicCard(title: comic.title, color: comic.color))
          .toList(),
    ),
  );
}

class _ComicCard extends StatelessWidget {
  const _ComicCard({required this.title, required this.color});

  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: 120,
    margin: const EdgeInsets.only(right: 14),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Align(
      alignment: Alignment.bottomLeft,
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
        ),
      ),
    ),
  );
}
class Comic {
  const Comic({
    required this.title,
    required this.author,
    required this.category,
    required this.rating,
    required this.chapters,
    required this.description,
    required this.colors,
    required this.art,
  });

  final String title;
  final String author;
  final String category;
  final double rating;
  final int chapters;
  final String description;
  final List<Color> colors;
  final IconData art;
}

const _comicCategories = [
  'All',
  'Action',
  'Fantasy',
  'Romance',
  'Mystery',
  'Sci-fi',
  'Comedy',
];

const _comics = [
  Comic(
    title: 'The Last Guardian', author: 'Mina K.', category: 'Action',
    rating: 4.9, chapters: 42,
    description: 'A lone guardian protects the last city from creatures beyond the mist.',
    colors: [Color(0xFF182C57), Color(0xFF4C6DB2)], art: Icons.shield_moon,
  ),
  Comic(
    title: 'Spellbound', author: 'J. Park', category: 'Fantasy',
    rating: 4.8, chapters: 28,
    description: 'An apprentice discovers that the stars have been hiding a secret.',
    colors: [Color(0xFF4B236F), Color(0xFFC269B7)], art: Icons.auto_awesome,
  ),
  Comic(
    title: 'Paper Hearts', author: 'Sora Lee', category: 'Romance',
    rating: 4.7, chapters: 36,
    description: 'Two artists keep leaving notes for each other in a tiny bookshop.',
    colors: [Color(0xFF9C345A), Color(0xFFF29A8D)], art: Icons.favorite,
  ),
  Comic(
    title: 'Neon District', author: 'Kai Watanabe', category: 'Sci-fi',
    rating: 4.8, chapters: 19,
    description: 'A courier races through a neon city with a message that could change everything.',
    colors: [Color(0xFF104E65), Color(0xFF36C4C0)], art: Icons.bolt,
  ),
  Comic(
    title: 'The Clockwork Case', author: 'A. Rivera', category: 'Mystery',
    rating: 4.6, chapters: 31,
    description: 'A young detective follows a trail of clues hidden inside an antique clock.',
    colors: [Color(0xFF614128), Color(0xFFD19C58)], art: Icons.watch,
  ),
  Comic(
    title: 'Tiny Titan', author: 'Bo Kim', category: 'Comedy',
    rating: 4.5, chapters: 54,
    description: 'The world’s smallest hero takes on very large, very silly problems.',
    colors: [Color(0xFF27714F), Color(0xFF91C86D)], art: Icons.pets,
  ),
  Comic(
    title: 'Moonlit Oath', author: 'Yuna Cho', category: 'Fantasy',
    rating: 4.9, chapters: 23,
    description: 'A knight and a moon spirit forge an unlikely pact to save their kingdom.',
    colors: [Color(0xFF323368), Color(0xFF8D8BD5)], art: Icons.nights_stay,
  ),
  Comic(
    title: 'Velocity Zero', author: 'D. Brooks', category: 'Action',
    rating: 4.6, chapters: 16,
    description: 'A rookie racer gets one chance to outrun a city-sized machine.',
    colors: [Color(0xFF773B23), Color(0xFFF28A49)], art: Icons.speed,
  ),
];

class ComicSearchPage extends StatefulWidget {
  const ComicSearchPage({super.key});

  @override
  State<ComicSearchPage> createState() => _ComicSearchPageState();
}

class _ComicSearchPageState extends State<ComicSearchPage> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'All';
  bool _showFavoritesOnly = false;
  final Set<String> _favorites = {};

  List<Comic> get _filteredComics {
    final query = _searchController.text.trim().toLowerCase();
    return _comics.where((comic) {
      final matchesCategory = _selectedCategory == 'All' ||
          comic.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          '${comic.title} ${comic.author} ${comic.category}'
              .toLowerCase()
              .contains(query);
      final matchesFavorites = !_showFavoritesOnly ||
          _favorites.contains(comic.title);
      return matchesCategory && matchesQuery && matchesFavorites;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showComicDetails(Comic comic) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(comic.title,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold)),
                ),
                const Icon(Icons.star_rounded, color: Color(0xFFF1A629)),
                Text(' ${comic.rating}'),
              ],
            ),
            const SizedBox(height: 8),
            Text('${comic.category}  •  ${comic.chapters} chapters  •  ${comic.author}'),
            const SizedBox(height: 16),
            Text(comic.description),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.menu_book_rounded),
                label: const Text('Start reading'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final comics = _filteredComics;
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFF202747),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(Icons.menu_book_rounded,
                              color: Colors.white),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text('PANEL PICKS',
                              style: TextStyle(fontWeight: FontWeight.w900,
                                  letterSpacing: 1.5, fontSize: 15)),
                        ),
                        IconButton(
                          tooltip: _showFavoritesOnly
                              ? 'Show all comics'
                              : 'Show favorites',
                          onPressed: () => setState(
                              () => _showFavoritesOnly = !_showFavoritesOnly),
                          icon: Icon(_showFavoritesOnly
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: 26),
                    Text('Find your next',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.w800)),
                    Text('favorite story',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(color: const Color(0xFF6755D8),
                                fontWeight: FontWeight.w800)),
                    const SizedBox(height: 8),
                    const Text('Explore fresh worlds, one page at a time.',
                        style: TextStyle(color: Color(0xFF6F7482))),
                    const SizedBox(height: 22),
                    TextField(
                      controller: _searchController,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        hintText: 'Search comics, authors...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: _searchController.text.isEmpty
                            ? null
                            : IconButton(
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {});
                                },
                                icon: const Icon(Icons.close_rounded),
                              ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: Color(0xFFE5E7EF)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: Color(0xFFE5E7EF)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 42,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _comicCategories.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final category = _comicCategories[index];
                          final selected = _selectedCategory == category;
                          return ChoiceChip(
                            label: Text(category),
                            selected: selected,
                            onSelected: (_) => setState(
                                () => _selectedCategory = category),
                            selectedColor: const Color(0xFF292D50),
                            labelStyle: TextStyle(
                              color: selected ? Colors.white : const Color(0xFF555B6B),
                              fontWeight: FontWeight.w600,
                            ),
                            backgroundColor: Colors.white,
                            side: BorderSide(
                              color: selected ? const Color(0xFF292D50) : const Color(0xFFE5E7EF),
                            ),
                            showCheckmark: false,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 26),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                              _showFavoritesOnly ? 'Your favorites' : 'Popular this week',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(fontWeight: FontWeight.w800)),
                        ),
                        Text('${comics.length} titles',
                            style: const TextStyle(color: Color(0xFF777D8B))),
                      ],
                    ),
                    const SizedBox(height: 14),
                  ],
                ),
              ),
            ),
            if (comics.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Text(_showFavoritesOnly && _favorites.isEmpty
                      ? 'Save a comic with the heart button to see it here.'
                      : 'No comics found. Try another search.'),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                sliver: SliverGrid.builder(
                  itemCount: comics.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 20,
                    childAspectRatio: 0.62,
                  ),
                  itemBuilder: (context, index) {
                    final comic = comics[index];
                    final isFavorite = _favorites.contains(comic.title);
                    return InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => _showComicDetails(comic),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Stack(
                              children: [
                                Positioned.fill(
                                  child: _ComicCover(comic: comic),
                                ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Material(
                                    color: Colors.white.withValues(alpha: 0.92),
                                    shape: const CircleBorder(),
                                    child: IconButton(
                                      visualDensity: VisualDensity.compact,
                                      iconSize: 20,
                                      onPressed: () => setState(() {
                                        if (isFavorite) {
                                          _favorites.remove(comic.title);
                                        } else {
                                          _favorites.add(comic.title);
                                        }
                                      }),
                                      icon: Icon(
                                        isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                        color: isFavorite ? const Color(0xFFE75368) : const Color(0xFF444A5B),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 9,
                                  bottom: 9,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(alpha: 0.32),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.star_rounded, color: Color(0xFFFFD166), size: 15),
                                        const SizedBox(width: 3),
                                        Text(comic.rating.toString(),
                                            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 9),
                          Text(comic.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                          const SizedBox(height: 3),
                          Text('${comic.category}  •  ${comic.chapters} chapters',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Color(0xFF777D8B), fontSize: 12)),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ComicCover extends StatelessWidget {
  const _ComicCover({required this.comic});

  final Comic comic;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(18),
    child: DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: comic.colors,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: -28,
            right: -20,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.10),
              ),
            ),
          ),
          Positioned(
            left: -20,
            bottom: 48,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withValues(alpha: 0.08),
              ),
            ),
          ),
          Align(
            alignment: const Alignment(0, -0.12),
            child: Icon(comic.art, size: 82,
                color: Colors.white.withValues(alpha: 0.92)),
          ),
          Positioned(
            left: 14,
            right: 14,
            bottom: 20,
            child: Text(
              comic.title.toUpperCase(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 17,
                height: 1.05,
                letterSpacing: 0.5,
                shadows: [Shadow(color: Colors.black38, blurRadius: 8)],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
