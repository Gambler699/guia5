class FavoriteViewModel {
  bool isFavorited = false;
  int favoriteCount = 41;

  void toggleFavorite() {
    if (isFavorited) {
      favoriteCount--;
      isFavorited = false;
    } else {
      favoriteCount++;
      isFavorited = true;
    }
  }
}
