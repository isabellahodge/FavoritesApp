# Favorites Mobile Application Project

## COMP 5790 Mobile Applications Development: State & Architecture Assignment
### This project completes the missing features of the Favorites application. The app allows users to browse different content categories, mark items as favorites, view favorited items, manage saved preferences, and clear saved favorite selections.
### Relevant project code can be found in the `/lib` folder.

## New Features Demonstration

#### Support added for Books category. Displays books alongside the other categories and shows each book with its title and author. Allows users to favorite and unfavorite books.
<img src="bookscreen.png" alt="Book Screen Image" style="width:35%; height:auto;">

#### Favorites screen displays all favorited items from every category included in the app.
<img src="favoritescreen.png" alt="Favorite Screen Image" style="width:35%; height:auto;">

#### Clear Favorites button with a confirmation message before removing all saved favorites.
<img src="clearfavorites.png" alt="Clear Favorites Image" style="width:35%; height:auto;">

#### Search bar filters the currently selected category based on the user's typed text.
<img src="searchfeature.png" alt="Search Feature Image" style="width:35%; height:auto;">

## Usage
* cd to the `FavoritesApp` directory in a terminal.
* Enter command `flutter run`.
* Select a device to view the app from.

## Project Requirements
* Make sure the Hobbies category works correctly.
* Add support for the Books category.
* Update the Favorites screen so it displays all favorited items from every category included in the app.
* Allow users to remove items directly from the Favorites screen by unfavoriting them. The Favorites screen should update immediately when an item is removed.
* Make the search feature work. The search bar should filter the currently selected category based on the user's typed text.
* Complete the Settings screen. Save the selected theme mode using local storage so the user's theme preference remains available after the application is closed and reopened.
* Add a Clear Favorites button. When the user taps the button, show a confirmation message before removing all saved favorites.
* Make sure favorite selections stay synchronized across the app.
