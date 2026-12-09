import java.util.LinkedHashMap;
import java.util.Map;

LinkedHashMap<String, ArrayList<Ticket>> ticketsByDate = new LinkedHashMap<String, ArrayList<Ticket>>();

void loadTicketsFromCSV(String filename) {
    Table table = loadTable(filename, "header");

    float colSpacing = 205; // FIG_WIDTH (150) + 55 (spacing)
    float rowSpacing = 110; // FIG_HEIGHT (80) + 30 (spacing)
    
    // How many tickets can be put in one row
    int colsPerRow = max(1, int((width - xStart) / colSpacing));

    for (TableRow row : table.rows()) {
        if (row.getString("Title") == null || row.getString("Title").trim().equals("")) {
            continue;
        }

        String date = row.getString("Date").trim();
        String title = row.getString("Title").trim();
        
        String type = row.getString("Type").trim();
        String[] types = split(type, ';');
        String mainType = types[0].trim();
        String secondaryType = (types.length > 1) ? types[1].trim() : "";
        
        boolean wasEating = row.getString("Watched while eating something?").trim().equalsIgnoreCase("yes");

        String genre = row.getString("Genre").trim();
        String secondaryGenre = row.getString("Secondary genre").trim();
        float myRating = row.getFloat("My rating");
        
        ArrayList<String> goodEmotions = parseTags(row.getString("Good emotions"));
        ArrayList<String> badEmotions = parseTags(row.getString("Bad emotions"));
        ArrayList<String> food = parseTags(row.getString("What it was?"));

        if (!ticketsByDate.containsKey(date)) {
            ticketsByDate.put(date, new ArrayList<Ticket>());
        }

        // Номер текущего билета ВНУТРИ ЭТОЙ КОНКРЕТНОЙ ДАТЫ (0, 1, 2, 3...)
        float scale = (secondaryGenre.equals("short")) ? 0.5 : 1.0;
        int itemIndex = ticketsByDate.get(date).size();
        
        // Вычисляем колонку и строку заново для каждой даты (начиная с верхнего левого угла)
        int colIndex = itemIndex % colsPerRow;
        int rowIndex = itemIndex / colsPerRow;
        
        float x = xStart + colIndex * (colSpacing * scale);
        float y = yStart + rowIndex * (rowSpacing * scale);
        
        Ticket t;
        if (mainType.equalsIgnoreCase("Movie")) 
            t = new MovieTicket(x, y, myRating, wasEating, food, badEmotions, goodEmotions, mainType, secondaryType, genre, secondaryGenre, date, title);
        else if (mainType.equalsIgnoreCase("Animation"))
            t = new AnimationTicket(x, y, myRating, wasEating, food, badEmotions, goodEmotions, mainType, secondaryType, genre, secondaryGenre, date, title);
        else if (mainType.equalsIgnoreCase("TV Show"))
            t = new TVShowTicket(x, y, myRating, wasEating, food, badEmotions, goodEmotions, mainType, secondaryType, genre, secondaryGenre, date, title);
        else
            t = new Ticket(x, y, myRating, wasEating, food, badEmotions, goodEmotions, mainType, secondaryType, genre, secondaryGenre, date, title);

        ticketsByDate.get(date).add(t);

        }
    }

    // Auxillary function to transform something like "joy;excitement" into ArrayList{"joy", "excitement"}
    ArrayList<String> parseTags(String raw) {
        ArrayList<String> list = new ArrayList<String>();

        if (raw == null) 
            return list;

        String cleaned = raw.trim();
        if (cleaned.equals("") || cleaned.equalsIgnoreCase("x")) 
            return list;
        
        String[] parts = split(cleaned, ';');
        for (String p : parts) {
            if (!p.trim().equals(""))
                list.add(p.trim().toLowerCase());
        }

        return list;
}
