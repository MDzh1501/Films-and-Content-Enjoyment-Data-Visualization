color colorToGenre(String genre) {
    if (genre == null) {
        return color(224, 224, 224); // Light-Grey for missing genres
    }

    switch (genre.trim().toLowerCase()) {
        case "drama":
            return color(244, 143, 177); // Pink 
        case "biography":
            return color(252, 228, 236); // Light-Pink
        case "melodrama":
        case "romance":
            return color(194, 24, 91);   // Dark-Pink
        case "comedy":
        case "satire":
            return color(174, 213, 129); // Light-Green
        case "fantasy":
            return color(129, 212, 250); // Light-Blue
        case "sci-fi":
            return color(33, 150, 243);  // Blue Regular
        case "action":
            return color(21, 101, 192);  // Dark-blue
        case "documentary":
            return color(141, 110, 99);  // Brown Regular
        case "thriller":
            return color(128, 0, 0);  // Maroon
        case "detective":
        case "mystery":
        case "crime":
            return color(158, 158, 158); // Grey Regular
        case "horror":
            return color(38, 50, 56);    // Dark Color
        case "adventure":
            return color(76, 175, 80);   // Natural Green
        case "music":
            return color(186, 104, 200); // Lilac Color
        case "sport":
            return color(255, 183, 77);  // Hot Orange
        case "western":
            return color(215, 204, 200); // Sand-like Yellow
        default:
            return color(224, 224, 224); // Light-Grey
    }
}
