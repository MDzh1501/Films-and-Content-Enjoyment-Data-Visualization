class Ticket {
    boolean wasEating;
    ArrayList<String> food = new ArrayList<String>();
    ArrayList<String> goodEmotions = new ArrayList<String>();
    ArrayList<String> badEmotions = new ArrayList<String>();
    String type, secondaryType, genre, secondaryGenre, date, title;
    float myRating, x, y;

    int FIG_WIDTH = 150;
    int FIG_HEIGHT = 80;
    EmotionDrawer emotionMaker = new EmotionDrawer();

    Ticket(float x, float y, float myRating, boolean wasEating, ArrayList<String> food, ArrayList<String> badEmotions, ArrayList<String> goodEmotions,
    String type, String secondaryType, String genre, String secondaryGenre, String date, String title) {
        this.x = x;
        this.y = y;
        this.myRating = constrain(myRating, 0, 10);
        this.wasEating = wasEating;
        this.food = wasEating ? food : null;
        this.badEmotions = badEmotions == null ? null : badEmotions;
        this.goodEmotions = goodEmotions == null ? null : goodEmotions;
        this.type = type;
        this.secondaryType = secondaryType;
        this.genre = genre;
        this.secondaryGenre = secondaryGenre;
        this.date = date;
        this.title = title;

        if (isShort()) {
            FIG_WIDTH /= 2;
            FIG_HEIGHT /= 2;
        }
    }

    boolean isShort() {
        return secondaryType != null && secondaryType.trim().equalsIgnoreCase("short");
    }

    float returnScale() {
        float scale = secondaryType.trim().equalsIgnoreCase("short") ? 0.5 : 1;
        return scale;
    }

    // boolean hasType(String expectedType) {
    //     return type != null && type.trim().equalsIgnoreCase(expectedType);
    // }

    void display() {
        stroke(0);
        strokeWeight(1.5);
        fill(colorToGenre(genre));
        rect(x, y, FIG_WIDTH, FIG_HEIGHT);

        noStroke();
        fill(colorToGenre(secondaryGenre));
        triangle(x + FIG_WIDTH, y + FIG_HEIGHT, x + FIG_WIDTH, y + FIG_HEIGHT / 2.0, x + FIG_WIDTH / 2.0, y + FIG_HEIGHT);

        float s = returnScale();
        float stepX = 42 * s;

        // Drawing good emotions on the top of the rectangle
        float goodX = x + 28 * s;
        float goodY = y + 18 * s;
        for (String emotion : goodEmotions) {
            emotionMaker.makeEmotion(goodX, goodY, s, emotion);
            goodX += stepX;
        }

        // Drawing bad emotions on the bottom of the rectangle
        float badX = x + 28 * s;
        float badY = (y + FIG_HEIGHT) - 18 * s;
        for (String emotion : badEmotions) {
            emotionMaker.makeEmotion(badX, badY, s, emotion);
            badX += stepX;
        }
    }

    String returnDate() {
        return date;
    }
}

class MovieTicket extends Ticket {
    MovieTicket(float x, float y, float myRating, boolean wasEating, ArrayList<String> food, ArrayList<String> badEmotions, ArrayList<String> goodEmotions,
    String type, String secondaryType, String genre, String secondaryGenre, String date, String title) {
        super(x, y, myRating, wasEating, food, badEmotions, goodEmotions, type, secondaryType, genre, secondaryGenre, date, title);
    }

    @Override
    void display() {
        // if (!hasType("movie")) 
        //     return;
        super.display();

        // Small side triangles show the rating; half a triangle marks a half point.
        float triangleHalfH = 5.0 * (isShort() ? 0.5 : 1.0);
        float triangleDepth = 12.5 * (isShort() ? 0.5 : 1.0);
        float stepY = 15.0 * (isShort() ? 0.5 : 1.0);
        float centerY = y + FIG_HEIGHT / 2.0;
        fill(colorToGenre(genre));
        noStroke();

        int wholePoints = floor(myRating);
        for (int i = 0; i < wholePoints; i++) {
            drawRatingTooth(i, centerY, triangleHalfH, triangleDepth, stepY, false);
        }
        if (myRating - wholePoints > 0) {
            drawRatingTooth(wholePoints, centerY, triangleHalfH, triangleDepth, stepY, true);
        }
    }

    void drawRatingTooth(int index, float centerY, float halfH, float depth, float stepY, boolean half) {
        boolean isLeft = index % 2 == 0;
        int sideCount = index / 2;
        float toothY = centerY;
        if (sideCount > 0) {
            int level = (sideCount + 1) / 2;
            int direction = (sideCount % 2 == 1) ? -1 : 1;
            toothY += direction * level * stepY;
        }

        float edgeX = isLeft ? x : x + FIG_WIDTH;
        float depthX = isLeft ? depth : -depth;
        if (half) {
            triangle(edgeX, toothY - halfH, edgeX, toothY, edgeX - depthX, toothY);
        } else {
            triangle(edgeX, toothY - halfH, edgeX, toothY + halfH, edgeX - depthX, toothY);
        }
    }
}

class AnimationTicket extends Ticket {
    AnimationTicket(float x, float y, float myRating, boolean wasEating, ArrayList<String> food, ArrayList<String> badEmotions, ArrayList<String> goodEmotions,
    String type, String secondaryType, String genre, String secondaryGenre, String date, String title) {
        super(x, y, myRating, wasEating, food, badEmotions, goodEmotions, type, secondaryType, genre, secondaryGenre, date, title);
    }

    @Override
    void display() {
        // if (!hasType("animation")) 
        //     return;
        super.display();

        float scale = isShort() ? 0.5 : 1.0;
        float holeSize = 32 * scale;
        float centerY = y + FIG_HEIGHT / 2.0;

        // Pale circles cut into the left and right edges, like a film reel.
        noStroke();
        fill(250);
        circle(x, centerY, holeSize);
        circle(x + FIG_WIDTH, centerY, holeSize);

        // Dark strips sit just above and below the ticket body.
        float stripHeight = 22.5 * scale;
        fill(10);
        rect(x, y - stripHeight, FIG_WIDTH, stripHeight);
        rect(x, y + FIG_HEIGHT, FIG_WIDTH, stripHeight);

        // White rating blocks alternate between the two strips.
        fill(255);
        float squareWidth = 20 * scale;
        float squareHeight = 20 * scale;
        float gap = 9 * scale;
        int wholePoints = floor(myRating);
        int markCount = wholePoints + (myRating - wholePoints > 0 ? 1 : 0);
        for (int i = 0; i < markCount; i++) {
            int column = i / 2;
            float markX = x + 2.5 * scale + column * (squareWidth + gap);
            float markY = (i % 2 == 0) ? y - stripHeight + (stripHeight - squareHeight) / 2.0 : y + FIG_HEIGHT + (stripHeight - squareHeight) / 2.0;
            float markWidth = (i == wholePoints && myRating - wholePoints > 0) ? squareWidth / 2.0 : squareWidth;
            rect(markX, markY, markWidth, squareHeight);
        }
    }
}

class TVShowTicket extends Ticket {
    TVShowTicket(float x, float y, float myRating, boolean wasEating, ArrayList<String> food, ArrayList<String> badEmotions, ArrayList<String> goodEmotions,
    String type, String secondaryType, String genre, String secondaryGenre, String date, String title) {
        super(x, y, myRating, wasEating, food, badEmotions, goodEmotions, type, secondaryType, genre, secondaryGenre, date, title);
    }

    @Override
    void display() {
        // if (!hasType("tv show"))
        //     return;
        super.display();

        // Dark side panels hold white rating marks for TV shows.
        float scale = isShort() ? 0.5 : 1.0;
        float panelWidth = 22.5 * scale;
        noStroke();
        fill(10);
        rect(x - panelWidth, y, panelWidth, FIG_HEIGHT);
        rect(x + FIG_WIDTH, y, panelWidth, FIG_HEIGHT);

        fill(255);
        float markWidth = 20 * scale;
        float markHeight = 10 * scale;
        float gap = 6 * scale;
        int wholePoints = floor(myRating);
        int markCount = wholePoints + (myRating - wholePoints > 0 ? 1 : 0);
        for (int i = 0; i < markCount; i++) {
            int row = i / 2;
            boolean isLeft = i % 2 == 0;

            float markX = isLeft ? x - panelWidth + (panelWidth - markWidth) / 2.0 : x + FIG_WIDTH + (panelWidth - markWidth) / 2.0;
            float markY = y + 1.25 * scale + row * (markHeight + gap);

            float width = (i == wholePoints && myRating - wholePoints > 0) ? markWidth / 2.0 : markWidth;
            rect(markX, markY, width, markHeight);
        }
    }
}
