import 'database.dart';
import 'package:flutter/material.dart';
import 'data.dart';
class GameDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> game;
  const GameDetailsScreen({
    super.key,
    required this.game,
  });
  @override
  State<GameDetailsScreen> createState() =>
      _GameDetailsScreenState();
}
class _GameDetailsScreenState extends State<GameDetailsScreen> {
  int selectedRating = 0;
  @override
  void initState() {
    super.initState();
    String gameId = widget.game['id'].toString();
    selectedRating = myRatings[gameId] ?? 0;
  }
Future<void> submitRating() async {
  if (selectedRating == 0) {
    return;
  }
  String gameId = widget.game['id'].toString();
  int oldVotes =
      (widget.game['votes'] as num).toInt();
  double oldRating =
      (widget.game['rating'] as num).toDouble();
  int? previousRating = myRatings[gameId];
  int newVotes = oldVotes;
  double newRating;
  if (previousRating == null) {
    newVotes = oldVotes + 1;
    newRating =
        ((oldRating * oldVotes) + selectedRating) /
        newVotes;
  } else {
    if (oldVotes > 0) {
      newRating =
          ((oldRating * oldVotes) -
           previousRating +
           selectedRating) / oldVotes;
    } else {
      newVotes = 1;
      newRating = selectedRating.toDouble();
    }
  }
  try {
    await DatabaseService.saveRating(
      gameId: gameId,
      userRating: selectedRating,
      averageRating: newRating,
      votes: newVotes,
    );
    if (!mounted) return;
    setState(() {
      widget.game['rating'] = newRating;
      widget.game['votes'] = newVotes;
      myRatings[gameId] = selectedRating;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Your rating has been saved!'),
      ),
    );
  } catch (error) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Failed to save rating: $error'),
      ),
    );

  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1220),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1220),
        title: const Text('Game Details'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(18.0),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(
                    widget.game['image'] as String,
                    width: double.infinity,
                    height: 260,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  widget.game['name'] as String,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      widget.game['genre'] as String,
                      style: const TextStyle(
                        color: Color(0xFFB9A5FF),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Text(
                      '${widget.game['year']}',
                      style: const TextStyle(
                        color: Colors.white60,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Card(
                  color: const Color(0xFF171F32),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 28,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              (widget.game['rating'] as num)
                                  .toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              'Rating',
                              style: TextStyle(
                                color: Colors.white60,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            const Icon(
                              Icons.people,
                              color: Color(0xFFB9A5FF),
                              size: 28,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${widget.game['votes']}',
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              'Votes',
                              style: TextStyle(
                                color: Colors.white60,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'About:-',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.game['description'] as String,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Rate This Game',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Select your rating from 1 to 5 stars',
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    int star = index + 1;
                    return TextButton(
                      onPressed: () {
                        setState(() {
                          selectedRating = star;
                        });
                      },
                      child: Icon(
                        star <= selectedRating
                            ? Icons.star
                            : Icons.star_border,
                        color: Colors.amber,
                        size: 35,
                      ),
                    );
                  }),
                ),
                Center(
                  child: Text(
                    selectedRating == 0
                        ? 'No rating selected'
                        : '$selectedRating / 5',
                    style: const TextStyle(
                      color: Color(0xFFB9A5FF),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: selectedRating == 0
                        ? null
                        : submitRating,
                    child: Text(
                      myRatings.containsKey(
                        widget.game['id'].toString(),
                      )
                          ? 'rate here'
                          : 'Submit',
                    ),
                  ),
                ),
                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}