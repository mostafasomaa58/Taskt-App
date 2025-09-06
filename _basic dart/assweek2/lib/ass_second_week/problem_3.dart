class Movie {
  String title;
  String studio;
  String rating;
  
 
  Movie(this.title,
   this.studio,
    [this.rating = "PG"]);
  
  static List<Movie> getPG (List<Movie> movies) {
    List<Movie> pgMovies = [];
    for (var movie in movies) {
      if (movie.rating.contains("PG")) {
        pgMovies.add(movie);
      }
    }
    return pgMovies;
  }
}


void main() {

  Movie casinoRoyale = Movie("Casino Royale", "Eon Productions", "PG13");
  print("Movie created: ${casinoRoyale.title}, Studio: ${casinoRoyale.studio}, Rating: ${casinoRoyale.rating}");
 
  Movie avatar = Movie("Avatar", "20th Century Fox");
  print("Movie created: ${avatar.title}, Studio: ${avatar.studio}, Rating: ${avatar.rating}");
}