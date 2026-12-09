import java.util.LinkedHashMap;
import java.util.Map;

// int x = 400;
// int y = 600;
// ArrayList<String> food = new ArrayList<String>();
// ArrayList<String> good = new ArrayList<String>();
// ArrayList<String> bad = new ArrayList<String>();

// MovieTicket ticket = new MovieTicket(
//     x, y, 7,
//     true,
//     food, good, bad,
//     "Movie", "", "Satire", "Music", "12/19"
// );

int indexKey = 0; // Start position - 0
float xStart = 90;
float yStart = 120;

void setup() {
    size(1500, 400);
    background(250);
    loadTicketsFromCSV("data.csv");
}

void draw() {
    background(250); 

    ArrayList<String> allKeys = new ArrayList<String>(ticketsByDate.keySet());
    if (allKeys.size() == 0) 
        return; // If csv row is empty

    String takenKey = allKeys.get(indexKey);


    fill(198);
    stroke(0);
    strokeWeight(1.5);
    rect(xStart - 50, yStart - 100, xStart + 250, yStart - 55);

    noStroke();
    fill(40);
    textSize(20);
    text("Date: " + takenKey + " (" + (indexKey + 1) + "/" + allKeys.size() + ") — press A / D", xStart, yStart - 60);

    ArrayList<Ticket> tickets = ticketsByDate.get(takenKey);
    for (Ticket t : tickets) {
        t.display();
    }
}

void keyPressed() {
  ArrayList<String> allKeys = new ArrayList<String>(ticketsByDate.keySet());
  
  if ((key == 'a' || key == 'A') && indexKey > 0) {
    indexKey -= 1;
  } else if ((key == 'd' || key == 'D') && indexKey < allKeys.size() - 1) {
    indexKey += 1;
  }
}
