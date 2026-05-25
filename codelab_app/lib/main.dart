import 'dart:convert';

import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        title: 'Codelab App',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepOrange,
          ),
        ),
        home: const MyHomePage(),
      ),
    );
  }
}

class MyAppState extends ChangeNotifier {
  var current = WordPair.random();
  var favorites = <WordPair>[];

  String userName = 'Guest';

  void updateUserName(
    String newName,
  ) {
    userName = newName;
    notifyListeners();
  }

  void getNext() {
    current = WordPair.random();
    notifyListeners();
  }

  void toggleFavorite() {
    if (favorites.contains(current)) {
      favorites.remove(current);
    } else {
      favorites.add(current);
    }

    notifyListeners();
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({
    super.key,
  });

  @override
  State<MyHomePage> createState() =>
      _MyHomePageState();
}

class _MyHomePageState
    extends State<MyHomePage> {
  var selectedIndex = 0;

  @override
  Widget build(
    BuildContext context,
  ) {
    Widget page;

    switch (selectedIndex) {
      case 0:
        page = GeneratorPage();
        break;

      case 1:
        page = FavoritesPage();
        break;

      default:
        throw UnimplementedError();
    }

    return LayoutBuilder(
      builder:
          (
            context,
            constraints,
          ) {
            return Scaffold(
              body: Row(
                children: [
                  SafeArea(
                    child:
                        NavigationRail(
                          extended:
                              constraints.maxWidth >=
                              600,
                          destinations: const [
                            NavigationRailDestination(
                              icon: Icon(
                                Icons.home,
                              ),
                              label: Text(
                                'Home',
                              ),
                            ),
                            NavigationRailDestination(
                              icon: Icon(
                                Icons.favorite,
                              ),
                              label: Text(
                                'Favorites',
                              ),
                            ),
                          ],
                          selectedIndex:
                              selectedIndex,
                          onDestinationSelected:
                              (
                                value,
                              ) {
                                setState(
                                  () {
                                    selectedIndex =
                                        value;
                                  },
                                );
                              },
                        ),
                  ),

                  Expanded(
                    child:
                        Container(
                          color:
                              Theme.of(
                                context,
                              ).colorScheme.primaryContainer,
                          child:
                              page,
                        ),
                  ),
                ],
              ),
            );
          },
    );
  }
}

class GeneratorPage
    extends StatelessWidget {
  @override
  Widget build(
    BuildContext context,
  ) {
    var appState =
        context.watch<MyAppState>();

    var pair =
        appState.current;

    IconData icon =
        appState.favorites.contains(
              pair,
            )
            ? Icons.favorite
            : Icons.favorite_border;

    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            const UserProfileCard(),

            const ApiPostCard(),

            BigCard(
              pair: pair,
            ),

            const SizedBox(
              height: 10,
            ),

            Row(
              mainAxisSize:
                  MainAxisSize.min,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    appState
                        .toggleFavorite();
                  },

                  icon: Icon(
                    icon,
                  ),

                  label: const Text(
                    'Like',
                  ),
                ),

                const SizedBox(
                  width: 10,
                ),

                ElevatedButton(
                  onPressed: () {
                    appState
                        .getNext();
                  },

                  child:
                      const Text(
                        'Next',
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class FavoritesPage
    extends StatelessWidget {
  @override
  Widget build(
    BuildContext context,
  ) {
    var appState =
        context.watch<MyAppState>();

    if (appState
        .favorites
        .isEmpty) {
      return Center(
        child: Text(
          'No favorites yet for ${appState.userName}.',
        ),
      );
    }

    return ListView(
      children: [
        Padding(
          padding:
              const EdgeInsets.all(
                20,
              ),

          child: Text(
            'Favorites saved by ${appState.userName}:',
          ),
        ),

        for (var pair
            in appState
                .favorites)
          ListTile(
            leading:
                const Icon(
                  Icons.favorite,
                ),

            title: Text(
              pair.asLowerCase,
            ),
          ),
      ],
    );
  }
}

class BigCard
    extends StatelessWidget {
  const BigCard({
    super.key,
    required this.pair,
  });

  final WordPair pair;

  @override
  Widget build(
    BuildContext context,
  ) {
    final theme =
        Theme.of(context);

    final style =
        theme
            .textTheme
            .displayMedium!
            .copyWith(
              color:
                  theme.colorScheme.onPrimary,
            );

    return Card(
      color:
          theme.colorScheme.primary,

      child: Padding(
        padding:
            const EdgeInsets.all(
              30,
            ),

        child: Text(
          pair.asLowerCase,
          style: style,
        ),
      ),
    );
  }
}

class UserProfileCard
    extends StatelessWidget {
  const UserProfileCard({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    var appState =
        context.watch<MyAppState>();

    return Card(
      margin:
          const EdgeInsets.all(
            16,
          ),

      child: Padding(
        padding:
            const EdgeInsets.all(
              16,
            ),

        child: Column(
          children: [
            const Text(
              'Shared user state',
            ),

            const SizedBox(
              height: 8,
            ),

            Text(
              'Current user: ${appState.userName}',
            ),

            const SizedBox(
              height: 8,
            ),

            TextField(
              decoration:
                  const InputDecoration(
                    labelText:
                        'Update user name',
                  ),

              onChanged: (
                value,
              ) {
                appState
                    .updateUserName(
                      value.isEmpty
                          ? 'Guest'
                          : value,
                    );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ApiPostCard
    extends StatefulWidget {
  const ApiPostCard({
    super.key,
  });

  @override
  State<ApiPostCard>
  createState() =>
      _ApiPostCardState();
}

class _ApiPostCardState
    extends State<ApiPostCard> {
  final controller =
      TextEditingController();

  bool loading = false;

  String status = '';

  Future<void>
  sendPost() async {
    setState(() {
      loading = true;
      status = '';
    });

    try {
      final response =
          await http.post(
            Uri.parse(
              'https://jsonplaceholder.typicode.com/posts',
            ),

            headers: {
              'Content-Type':
                  'application/json',
            },

            body: jsonEncode({
              'title':
                  controller.text,

              'body':
                  'Sent from Flutter',

              'userId': 1,
            }),
          );

      if (response
              .statusCode ==
          201) {
        setState(() {
          status =
              'POST successful!';
        });
      } else {
        setState(() {
          status =
              'Error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        status =
            'Network error: $e';
      });
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Card(
      margin:
          const EdgeInsets.all(
            16,
          ),

      child: Padding(
        padding:
            const EdgeInsets.all(
              16,
            ),

        child: Column(
          children: [
            const Text(
              'API POST Demo',
            ),

            TextField(
              controller:
                  controller,

              decoration:
                  const InputDecoration(
                    labelText:
                        'Message',
                  ),
            ),

            const SizedBox(
              height: 10,
            ),

            ElevatedButton(
              onPressed:
                  loading
                      ? null
                      : sendPost,

              child:
                  const Text(
                    'Send POST',
                  ),
            ),

            if (loading)
              const CircularProgressIndicator(),

            Text(status),
          ],
        ),
      ),
    );
  }
}