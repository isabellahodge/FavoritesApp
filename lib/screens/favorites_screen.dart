import 'package:flutter/material.dart';
import '/widgets/city_card.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/hobby_row.dart';
import '../widgets/book_page.dart';

//File with the functionality for the favorite app favorite screen
//Extends on format from browse screen

enum ContentCategory {
  cities,
  hobbies,
  books,
}

//widget that displays the favorite screen content
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  ContentCategory selectedCategory = ContentCategory.cities;
  String searchText = "";

  String get searchHint => "Search ${selectedCategory.name}";

  @override
  Widget build(BuildContext context) {

    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    
    return Scaffold(
      body: SafeArea(child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            //displays the segment button options and clear favorite button
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: SegmentedButton(
                    segments: [
                      ButtonSegment(
                        value: ContentCategory.cities,
                        label: Text("Cities")),
                      ButtonSegment(
                        value: ContentCategory.hobbies,
                        label: Text("Hobbies")),
                      ButtonSegment(
                        value: ContentCategory.books,
                        label: Text("Books"))
                    ], 
                    selected: {selectedCategory},
                    onSelectionChanged: (selection) {
                      setState(() {
                        selectedCategory = selection.first;
                      });
                    },
                  ),
                ),
                SizedBox(width: 16),
                ConfirmClear(),
              ]
            ),
          
            SizedBox(height: 16),

            //displays the search bar feature
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: searchHint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12)
                )
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),

            SizedBox(height: 16),

            //displays only the favorited content from categories, updates with the search feature
            Expanded(
              child: Builder(
                builder: (context) {
                  switch (selectedCategory) {
                    case ContentCategory.cities:
                      final favoriteCities = favoritesProvider.cities
                        .where((city) => city.isFavorite &&
                        city.cityName.toLowerCase().contains(searchText.toLowerCase()))
                        .toList();
                      return favoriteCities.isEmpty ? 
                      Center(
                        child: Text("No favorite cities yet!")
                      ) : ListView.builder(
                        itemCount: favoriteCities.length,
                        itemBuilder: (context, index) {
                          final city = favoriteCities[index];
                          return CityCard(city: city);
                        },
                      );
                    case ContentCategory.hobbies:
                      final favoriteHobbies = favoritesProvider.hobbies
                        .where((hobby) => hobby.isFavorite &&
                        hobby.hobbyName.toLowerCase().contains(searchText.toLowerCase()))
                        .toList();
                      return favoriteHobbies.isEmpty ? 
                      Center(
                        child: Text("No favorite hobbies yet!")
                      ) : ListView.builder(
                        itemCount: favoriteHobbies.length,
                        itemBuilder: (context, index) {
                          final hobby = favoriteHobbies[index];
                          return HobbyRow(hobby: hobby);
                        },
                      );
                    case ContentCategory.books:
                      final favoriteBooks = favoritesProvider.books
                        .where((book) => book.isFavorite &&
                        book.bookTitle.toLowerCase().contains(searchText.toLowerCase()))
                        .toList();
                      return favoriteBooks.isEmpty ? 
                      Center(
                        child: Text("No favorite books yet!")
                      ) : ListView.builder(
                        itemCount: favoriteBooks.length,
                        itemBuilder: (context, index) {
                          final book = favoriteBooks[index];
                          return BookPage(book: book);
                        },
                      );
                  }
                }
              ),
            ),
          ],
        ),
      ),
    ));
  }
}

//widget to display clear favorites button and alert pop up confirmation
class ConfirmClear extends StatelessWidget {
  const ConfirmClear({super.key});

  @override
  Widget build(BuildContext context) {

    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return TextButton.icon(
      icon: Icon(
        Icons.delete_sweep, 
        color: Colors.red
      ),
      label: Text(
        "Clear Favorites", 
        style: TextStyle(
          color: Colors.red,
          fontSize: 11
        ),
      ),
      onPressed: () {
        showDialog(
          context: context, 
          builder: (context) {
            return AlertDialog(
              title: Text("Clear all favorites?"),
              content: Text("This action will clear all favorited cities, hobbies, and books. Do you wish to proceed?"),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  }, 
                  child: Text("Cancel")
                ),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () {
                    favoritesProvider.clearAllFavorites();
                    Navigator.pop(context);
                  },
                  child: Text("Clear All Favorites")
                )
              ],
            );
          }
        );
      },
    );
  }
}