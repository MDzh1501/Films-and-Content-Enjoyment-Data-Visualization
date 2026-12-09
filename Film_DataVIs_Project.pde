TicketInstanceCreator ticketCreator; 

int x = 400;
int y = 600;

void setup() {
    size(1710, 1000);
    background(250);
}

void draw() {
    // Old version of a "Wonder" eye emotion
    fill(255);
    stroke(1.25);
    circle(x, y, 102);
    fill(44, 130, 222);
    strokeWeight(0.5);
    circle(x, y, 90);
    noStroke();
    circle(x, y, 85);
    fill(255);
    strokeWeight(0.35);
    circle(x + 10, y - 20, 9);

    // New version using SCAMP
    // Eye of "wonder"
    fill(255);
    stroke(0);        
    strokeWeight(1.25);
    circle(x, y, 102); // Main body

    // Smaller blue circle
    fill(44, 130, 222);
    stroke(0);
    strokeWeight(0.5); 
    circle(x, y, 90);

    // Black pupil (Adapted and Modified it, so it would be visible)
    fill(20);              
    noStroke();
    circle(x, y, 48);

    // Making a flash in the eye
    fill(255);
    noStroke(); // Substituted strokeWeight with noStroke
    circle(x + 12, y - 16, 14);
}