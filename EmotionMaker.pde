class EmotionDrawer { 
    // String emotion;
    // // boolean goodOrBad; // If it is good - true; bad - false

    // Emotion(String emotion) {
    //     this.emotion = emotion;
    // }
    EmotionDrawer() {

    }

    void makeEmotion(float x, float y, float scale, String emotion) {
        switch (emotion.trim().toLowerCase()) {
            case "wonder":
                // Old version of a "Wonder" eye emotion
                // fill(255);
                // stroke(1.25);
                // circle(x, y, 102);
                // fill(44, 130, 222);
                // strokeWeight(0.5);
                // circle(x, y, 90);
                // noStroke();
                // circle(x, y, 85);
                // fill(255);
                // strokeWeight(0.35);
                // circle(x + 10, y - 20, 9);

                // New version using SCAMP
                // Eye of "wonder"
                fill(255);
                stroke(0);        
                strokeWeight(1.25 * scale);
                circle(x, y, 51 * scale); // Main body

                // Smaller blue circle
                fill(44, 130, 222);
                stroke(0);
                strokeWeight(0.5); 
                circle(x, y, 45 * scale);

                // Black pupil (Adapted and Modified it, so it would be visible)
                fill(20);              
                noStroke();
                circle(x, y, 24 * scale);

                // Making a flash in the eye
                fill(255);
                noStroke(); // Substituted strokeWeight with noStroke
                circle(x + 6 * scale, y - 8 * scale, 7 * scale);

                strokeWeight(1 * scale);

                break;

            case "joy":
                // Creating a joyful smile
                strokeWeight(1.15 * scale); // Main body
                fill(232, 169, 21);
                circle(x, y, 32 * scale);

                stroke(0);
                strokeWeight(3.5 * scale);
                noFill();
                arc(x, y, 25 * scale, 25 * scale, 0, PI); // A smile on its face

                strokeWeight(1);

                break;

            case "excitement":
                float angle = TWO_PI / (5 * scale); // 5 vertices
                float halfAngle = angle / 2.0;
                
                fill(217, 175, 7); // Ваш золотой цвет
                noStroke();
                
                beginShape();
                
                // Making sure that the upmost beam is facing the right direction
                for (float a = -HALF_PI; a < TWO_PI - HALF_PI; a += angle) {
                    // 1. External Sharp Beam
                    float sx = x + cos(a) * (12 * scale);
                    float sy = y + sin(a) * (12 * scale);
                    vertex(sx, sy);
                    
                    // 2. Internal cavity
                    sx = x + cos(a + halfAngle) * (5 * scale);
                    sy = y + sin(a + halfAngle) * (5 * scale);
                    vertex(sx, sy);
                }
                endShape(CLOSE);

                break;

            case "amazement":
                // Making an explosion
                stroke(0);
                fill(242, 24, 17);
                strokeWeight(1.1);
                circle(x, y, 42 * scale);

                fill(255, 153, 28);
                noStroke();
                circle(x, y, 30 * scale);

                fill(252, 205, 18);
                circle(x, y, 21 * scale);

                fill(222, 221, 217);
                circle(x, y, 8 * scale);

                break;

            case "tenderness":
                stroke(245, 56, 144);
                strokeWeight(1.1);
                float lineX = x;
                float lineY = y;
                for (int i = 0; i < 3; i++) {
                    line((lineX + 10) * scale, (lineY - 10) * scale, (lineX - 10) * scale, (lineY + 10) * scale);
                    lineX += 10 * scale;
                }

                break;

            case "empathy":
                // Petals
                float petalDist = (20 * 0.28) * scale; // Each petal's distace from the centre
                float petalW = (20 * 0.34) * scale;    // Width
                float petalH = (20 * 0.52) * scale;    // Length
            
                noStroke();
                fill(255, 183, 197); 

                // 5 Petals Surrounding the central circle
                for (int i = 0; i < 5; i++) {
                    pushMatrix();
                    translate(x, y);
                    rotate(TWO_PI / 5.0 * i - HALF_PI); // Rotating every petal 
                    ellipse(0, -petalDist, petalW, petalH);
                    popMatrix();
                }
                
                // Yellow circle in the centre
                fill(255, 213, 79);
                circle(x, y, (20 * 0.34) * scale);

                break;

            case "nostalgia":
                float d = 20 * scale;
  
                noStroke();
                
                fill(121, 85, 72);
                circle(x, y, d);
                
                fill(255);
                arc(x, y, d, d, -HALF_PI, 0, PIE);

                break;

            case "inspiration":
                float spacing = 7 * scale;   // Spacing between each arrow
                float halfH = 11 * scale;  
                float headSize = 3.5 * scale;
                
                stroke(255, 215, 0);
                strokeWeight(2 * scale);
                strokeCap(ROUND);
                noFill();
                
                for (int i = -1; i <= 1; i++) {
                    float ax = x + (i * spacing);
                    
                    line(ax, y + halfH, ax, y - halfH);
                    
                    line(ax, y - halfH, ax - headSize, y - halfH + headSize);
                    line(ax, y - halfH, ax + headSize, y - halfH + headSize);
                }

                break;

            case "hope":
                noStroke();
                fill(242, 167, 221);
                
                circle(x - 6 * scale, y + 2 * scale, 9 * scale);
                circle(x, y + 2 * scale, 10 * scale);
                circle(x + 6 * scale, y + 2 * scale, 9 * scale);
                
                // Upper circles 
                circle(x - 3 * scale, y - 2.5 * scale, 10 * scale);
                circle(x + 3.5 * scale, y - 2 * scale, 9 * scale);

                break;

            case "insight": 
                noStroke();
  
                // Main Yellow body 
                fill(255, 235, 59);
                circle(x, y - 3 * scale, 18 * scale);
                
                rectMode(CENTER);
                rect(x, y + 2.5 * scale, 10 * scale, 6 * scale);
                
                // Its platform
                fill(158, 158, 158); // Серый
                rect(x, y + 8.5 * scale, 9 * scale, 7 * scale, scale * scale);
                
                // Canvases (dark-grey colored)
                stroke(80, 80, 80); 
                strokeWeight(1.2 * scale);
                line(x - 3.5 * scale, y + 5.2 * scale, x + 3.5 * scale, y + 5.2 * scale);
                line(x - 3.5 * scale, y + 9.5 * scale, x + 3.5 * scale, y + 7.5 * scale);
                
                rectMode(CORNER);

                break;

            case "satisfaction":
                noStroke();
                rectMode(CENTER);
                
                fill(33, 150, 243);
                rect(x - 10 * scale, y + 4 * scale, 7 * scale, 16 * scale, 2 * scale);
                
                // Palm
                fill(255, 202, 40);
                rect(x + 2 * scale, y + 3 * scale, 15 * scale, 17 * scale, 4 * scale);
                
                pushMatrix();
                translate(x - 1 * scale, y - 9 * scale);
                rotate(radians(18));
                rect(0, 0, 6.5 * scale, 14 * scale, 3 * scale);
                popMatrix();
                
                // Defining the fingers
                stroke(215, 155, 10);
                strokeWeight(1.4 * scale);
                line(x + 3 * scale, y - 1.5 * scale, x + 9 * scale, y - 1.5 * scale);
                line(x + 3 * scale, y + 3.0 * scale, x + 9 * scale, y + 3.0 * scale);
                line(x + 3 * scale, y + 7.5 * scale, x + 9 * scale, y + 7.5 * scale);
                
                rectMode(CORNER);

                break;

            case "pride":

                noStroke();
                rectMode(CENTER);
                
                // Blade
                fill(224, 224, 224);
                rect(x, y - 4 * scale, 6 * scale, 22 * scale);
                triangle(x - 3 * scale, y - 15 * scale, 
                        x + 3 * scale, y - 15 * scale, 
                        x, y - 21 * scale);
                        
                // Sharpen side is colored in white
                fill(255);
                rect(x - 1 * scale, y - 4 * scale, 1.5 * scale, 21 * scale);
                
                // Golden garda
                fill(255, 193, 7);
                rect(x, y + 7 * scale, 16 * scale, 3.5 * scale, 1 * scale);
                
                // Wooden handle 
                fill(121, 85, 72);
                rect(x, y + 13 * scale, 4.5 * scale, 9 * scale);

                rectMode(CORNER);

                break;

            case "coziness":
                // Handle
                noFill();
                stroke(255);
                strokeWeight(3.5 * scale);
                arc(x + 9 * scale, y + 1 * scale, 12 * scale, 14 * scale, -HALF_PI, HALF_PI);
                
                // Main body
                noStroke();
                fill(255);
                rectMode(CENTER);
                rect(x - 1 * scale, y + 2 * scale, 20 * scale, 22 * scale, 3 * scale);
                
                fill(230, 230, 230);
                ellipse(x - 1 * scale, y - 9 * scale, 20 * scale, 7 * scale);
                
                fill(93, 64, 55);
                ellipse(x - 1 * scale, y - 9 * scale, 16 * scale, 5 * scale);
                
                rectMode(CORNER);

                break;

            case "curiosity":
                textSize(28 * scale);
                fill(18, 181, 0);
                textAlign(CENTER, CENTER);
                text("?", x, y);

                textAlign(LEFT, BASELINE);

                break;

            case "hillarity":
                // SCAMPER: P - the main code was taken from "joy section"
                stroke(1);
                strokeWeight(1.15 * scale);
                fill(232, 169, 21);
                circle(x, y, 32 * scale);

                // SCAMPER: M, S - modified the arc by substituting it with a piece of text
                fill(0);
                textSize(24 * scale);
                textAlign(CENTER, CENTER);
                text("XD", x, y);

                textAlign(LEFT, BASELINE);

                break;
            
            case "amusement":
                // Main Yellow Circle
                stroke(0);
                strokeWeight(1.15 * scale);
                fill(232, 169, 21);
                circle(x, y, 32 * scale);

                // SCAMPER: M, R: modified and rotated (sort of reverted) the arc from "joy"
                stroke(0);
                strokeWeight(3.5 * scale);
                noFill();
                arc(x - 2 * scale, y, 22 * scale, 22 * scale, -HALF_PI, HALF_PI);

                break;

            case "boredom":
                // Dark-blue circle
                stroke(255, 150);
                strokeWeight(1.15 * scale);
                fill(45, 50, 138);
                circle(x, y, 32 * scale);

                // Sad arc
                stroke(220, 230, 255);
                strokeWeight(3.2 * scale);
                noFill();
                arc(x, y + 7 * scale, 18 * scale, 14 * scale, PI, TWO_PI);

                break;

            case "depression":
                stroke(12);
                strokeWeight(2 * scale);
                strokeCap(PROJECT);
                float spacingLine = 7 * scale;
                float devValue = 12 * scale;
                // For vertical bars 
                for (int i = -1; i <= 1; i++) {
                    float ax = x + (i * spacingLine);

                    line(ax, y + devValue, ax, y - devValue);
                }

                // For horizontal bars
                for (int i = -1; i <= 1; i++) {
                    float ay = y + (i * spacingLine);

                    line(x - devValue, ay, x + devValue, ay);
                }

                break;
            
            case "anxiety":
                rectMode(CENTER);
    
                // Grey square with subtle stroke
                stroke(60);
                strokeWeight(1.2 * scale);
                fill(158, 158, 158);
                rect(x, y, 30 * scale, 26 * scale, 4 * scale);
                
                // Three white dots
                noStroke();
                fill(255);
                circle(x - 7 * scale, y, 4.5 * scale);
                circle(x, y, 4.5 * scale);
                circle(x + 7 * scale, y, 4.5 * scale);
                
                rectMode(CORNER);

                break;
            
            case "catharsis":
            case "shock":
            case "tension":
                stroke(0);
                strokeWeight(1.1 * scale);
                fill(255, 214, 0); // Ярко-желтая молния
                
                beginShape();
                vertex(x + 2 * scale,  y - 16 * scale);
                vertex(x - 10 * scale, y + 2 * scale);
                vertex(x - 1 * scale,  y + 2 * scale);
                vertex(x - 4 * scale,  y + 16 * scale);
                vertex(x + 10 * scale, y - 2 * scale);
                vertex(x + 1 * scale,  y - 2 * scale);
                endShape(CLOSE);

                break;

            case "fear":
                stroke(0);
                strokeWeight(1 * scale);
                fill(158); // Dark-grey color
                rectMode(CENTER);
                
                // Thumb (to the left)
                pushMatrix();
                translate(x - 10 * scale, y + 5 * scale);
                rotate(radians(-45));
                rect(0, 0, 3.8 * scale, 10 * scale, 2 * scale);
                popMatrix();
                
                // Some values for 4 fingers 
                float[] fingerOffsetsX = {-6.5, -2.2, 2.2, 6.5};
                float[] fingerHeights  = {12.0, 14.5, 13.0, 10.0};
                float[] fingerAngles   = {-8, -2, 3, 9};
                
                for (int i = 0; i < 4; i++) {
                    pushMatrix();
                    translate(x + fingerOffsetsX[i] * scale, y - 5 * scale);
                    rotate(radians(fingerAngles[i]));
                    rect(0, -fingerHeights[i] * 0.4 * scale, 3.5 * scale, fingerHeights[i] * scale, 2 * scale);
                    popMatrix();
                }
                
                // Palm, which is drawn just underneath all the fingers
                rect(x, y + 4 * scale, 18 * scale, 16 * scale, 3 * scale);
                
                rectMode(CORNER);

                break;

            case "heartbreak":
                noStroke();
                fill(211, 47, 47); 
                
                // Drawing Heart from 2 aligned circles and a triangle
                float r = 14 * scale;
                circle(x - 6.5 * scale, y - 5 * scale, r);
                circle(x + 6.5 * scale, y - 5 * scale, r);
                triangle(x - 13.2 * scale, y - 2.5 * scale, x + 13.2 * scale, y - 2.5 * scale, x, y + 15 * scale);
                        
                // White crack going from top to bottom
                stroke(255);
                strokeWeight(2.4 * scale);
                strokeJoin(MITER);
                noFill();
                
                beginShape();
                vertex(x, y - 10 * scale);
                vertex(x - 3 * scale, y - 3 * scale);
                vertex(x + 3 * scale, y + 3 * scale);
                vertex(x - 2 * scale, y + 9 * scale);
                vertex(x, y + 15 * scale);
                endShape();

                break;
            
            case "disgust":
                noStroke();
                fill(104, 159, 56); 
                
                // Big ellipse which sits right in the centre
                ellipse(x, y, 22 * scale, 18 * scale);
                
                // Main Sketch
                ellipse(x - 10 * scale, y - 4 * scale, 12 * scale, 10 * scale);
                ellipse(x + 9 * scale,  y - 5 * scale, 13 * scale, 11 * scale);
                ellipse(x - 7 * scale,  y + 7 * scale, 11 * scale, 9 * scale);
                ellipse(x + 8 * scale,  y + 6 * scale, 10 * scale, 12 * scale);
                ellipse(x, y - 9 * scale, 10 * scale, 12 * scale);
                
                // Some small green drops for authenticity
                ellipse(x + 14 * scale, y + 2 * scale, 5 * scale, 6 * scale);

                break;
            
            case "pity":
                stroke(255);
                strokeWeight(1 * scale);
                fill(66, 165, 245);
                
                // Bottom part
                noStroke();
                circle(x, y + 5 * scale, 20 * scale);
                
                // Sharp cone going to the top
                triangle(x - 9.8 * scale, y + 3.5 * scale,
                        x + 9.8 * scale, y + 3.5 * scale,
                        x, y - 15 * scale);
                        
                // Light glow on the side
                fill(187, 222, 251);
                ellipse(x - 4 * scale, y + 5 * scale, 3.5 * scale, 7 * scale);

                break;

            case "dread":
                stroke(10);
                strokeWeight(1.2);
                fill(128);
                arc(x, y, 24 * scale, 24 * scale, -(TWO_PI + QUARTER_PI), -(-PI + QUARTER_PI));

                fill(12);
                arc(x, y, 24 * scale, 24 * scale, PI + QUARTER_PI, TWO_PI + QUARTER_PI);

                break;

            case "emptiness":
                stroke(10);
                strokeWeight(1.2);
                fill(255);
                circle(x, y, 24 * scale);

                break;

            case "disappointment":
                stroke(255, 150);
                strokeWeight(1.15 * scale);
                fill(45, 50, 138);
                circle(x, y, 32 * scale);

                stroke(220, 230, 255);
                strokeWeight(3.2 * scale);
                noFill();
                arc(x, y, 22 * scale, 22 * scale, radians(90), radians(270));
                arc((x * 1) + 10, y, 22 * scale, 22 * scale, radians(90), radians(270));

                break;

            case "sadness":
                noStroke();
                fill(89);
                
                circle(x - 6 * scale, y + 2 * scale, 9 * scale);
                circle(x, y + 2 * scale, 10 * scale);
                circle(x + 6 * scale, y + 2 * scale, 9 * scale);
                
                // Upper circles 
                circle(x - 3 * scale, y - 2.5 * scale, 10 * scale);
                circle(x + 3.5 * scale, y - 2 * scale, 9 * scale);           

                fill(0, 0, 250);
                float spacingDrops = 4 * scale;
                float ay = y + spacingDrops + (5 * scale);
                float ax = x - (5 * 1);
                for (int i = 0; i < 3; i++) {
                    text(". . .", ax, ay);
                    ay += spacingDrops;
                    ax -= 5;
                }

                break;
            
            case "irritation":
                stroke(0);
                strokeWeight(1.15 * scale);
                fill(232, 169, 21);
                circle(x, y, 32 * scale);

                fill(128, 0, 0);
                textSize(24);
                textAlign(CENTER, CENTER);
                text("V", x, y);

                textAlign(LEFT, BASELINE);

                break;

            case "anger":
                stroke(0);
                strokeWeight(1.15 * scale);
                fill(161, 61, 24);
                circle(x, y, 32 * scale);

                fill(255, 0, 0);
                textSize(24);
                textAlign(CENTER, CENTER);
                text("X", x, y);

                textAlign(LEFT, BASELINE);

                break;
            
            case "cringe":
                noFill();
                strokeJoin(MITER);
                strokeCap(PROJECT);

                // White line so that the black zigzag would not be los ton the ticket
                stroke(255, 180); 
                strokeWeight(5 * scale);
                beginShape();
                vertex(x, y - 16 * scale);
                vertex(x - 7 * scale, y - 9 * scale);
                vertex(x + 7 * scale, y - 3 * scale);
                vertex(x - 7 * scale, y + 3 * scale);
                vertex(x + 7 * scale, y + 9 * scale);
                vertex(x, y + 16 * scale);
                endShape();

                stroke(33, 33, 33); // Black color
                strokeWeight(3.2 * scale);
                beginShape();
                vertex(x, y - 16 * scale);
                vertex(x - 7 * scale, y - 9 * scale);
                vertex(x + 7 * scale, y - 3 * scale);
                vertex(x - 7 * scale, y + 3 * scale);
                vertex(x + 7 * scale, y + 9 * scale);
                vertex(x, y + 16 * scale);
                endShape(); 

                break;
            
            default:
                return;
        }
        
    } //float ticketX, float ticketY, float ticketHeight, float ticketWidth) <- for the future
}
