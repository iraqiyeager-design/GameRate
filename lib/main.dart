
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'data.dart';
import 'database.dart';
import 'game_details_screen.dart';
import 'ratings.dart';
import 'game_deals_screen.dart';
class GameRateApp extends StatelessWidget {
  const GameRateApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GameRate',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D1220),
        primaryColor: const Color(0xFF8B6CFF),
      ),
      home: const HomeScreen(),
    );
  }
}
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  try {
    final savedRatings =
        await DatabaseService.getSavedRatings();
    for (final entry in savedRatings.entries) {
      final gameId = entry.key;
      final savedData = entry.value;
      for (final game in games) {
        if (game['id'].toString() == gameId) {
          game['rating'] =
              (savedData['averageRating'] as num).toDouble();
          game['votes'] =
              (savedData['votes'] as num).toInt();
          break;
        }
      }
      myRatings[gameId] =
          (savedData['userRating'] as num).toInt();
    }
  } catch (error) {
    debugPrint('Loading ratings error: $error');
  }
  runApp(const GameRateApp());
}
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18.0),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'GAME RATE',
                        style: TextStyle(
                          color: Color(0xFF9D84FF),
                          fontSize: 13,
                          letterSpacing: 2,
                        ),
                      ),
                      SizedBox(height: 5),
                    ],
                  ),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF252D43),
                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: const Icon(
                      Icons.sports_esports_rounded,
                      color: Color(0xFFB9A5FF),
                      size: 27,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF292448),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'everygame you want is here',
                            style: TextStyle(
                              color: Color(0xFFB9A5FF),
                              fontSize: 11,
                              letterSpacing: 1,
                            ),
                          ),
                          SizedBox(height: 9),
                          Text(
                            'welcome',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 7),
                          Text(
                            'games land is here',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.gamepad_rounded,
                      size: 65,
                      color: Color(0xFFB9A5FF),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const GameDealsScreen(),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.local_offer,
                    color: Color(0xFFB9A5FF),
                  ),
                  label: const Text(
                    'Game Deals',
                    style: TextStyle(
                      color: Color(0xFFB9A5FF),
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Popular Games',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const MyRatingsScreen(),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.star,
                      color: Color(0xFF9D84FF),
                      size: 17,
                    ),
                    label: const Text(
                      'My Ratings',
                      style: TextStyle(
                        color: Color(0xFF9D84FF),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.72,
                  children: games.map((game) {
                    return GameCard(game: game);
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class GameCard extends StatelessWidget {
  final Map<String, dynamic> game;
  const GameCard({
    super.key,
    required this.game,
  });
  @override
  Widget build(BuildContext context) {
    final double rating =
        (game['rating'] as num).toDouble();
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                GameDetailsScreen(game: game),
          ),
        );
      },
      child: Card(
        color: const Color(0xFF171F32),
        margin: EdgeInsets.zero,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 1.15,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),

                      child: game['image'] != null
                          ? Image.asset(
                              game['image'] as String,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              color: Color(
                                game['color'] as int,
                              ),

                              child: const Center(
                                child: Icon(
                                  Icons.videogame_asset_rounded,
                                  size: 58,
                                  color: Colors.white70,
                                ),
                              ),
                            ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xE61B2233),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            rating.toStringAsFixed(1),

                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              Text(
                game['name'] as String,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                game['genre'] as String,
                maxLines: 1,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.white60,
                ),
              ),
              const SizedBox(height: 7),
              Row(
                children: [
                  const Icon(
                    Icons.people_alt_rounded,
                    size: 13,
                    color: Color(0xFF9D84FF),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${game['votes']} ratings',
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.white60,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
