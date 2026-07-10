void setup() {
  size(600, 400);
  frameRate(30);
}

void draw() {
  background(0,0,0);
  
  float cx = width/2;
  float cy = height/2;
  float rayon = 150; 
  
  // cercle 1
  stroke(255);
  fill(192, 191, 188);
  ellipse(cx, cy, rayon*2, rayon*2);
  
  // p'tits tirets
  stroke(0);
  strokeWeight(1);
  for (int i = 0; i < 60; i++) {
    float angle = i * TWO_PI / 60;
    float x1 = cx + rayon*0.95 * cos(angle);
    float y1 = cy + rayon*0.95 * sin(angle);
    float x2 = cx + rayon * cos(angle);
    float y2 = cy + rayon * sin(angle);
    line(x1, y1, x2, y2);
  }
  
  // grand tiret
  stroke(0);
  strokeWeight(3);
  for (int i = 0; i < 12; i++) {
    float angle = i * TWO_PI / 12;
    float x1 = cx + rayon*0.91 * cos(angle);
    float y1 = cy + rayon*0.91 * sin(angle);
    float x2 = cx + rayon * cos(angle);
    float y2 = cy + rayon * sin(angle);
    line(x1, y1, x2, y2);
  }
  
  // aiguille long
  float angle1 = frameCount * 0.001;
  int hp = int((angle1 + HALF_PI) / TWO_PI * 12) % 12;
  if (hp == 0) hp = 12;
  
  // aiguille courte
  float angle2 = frameCount * 0.0003;
  int hp1 = int((angle2 + HALF_PI) / TWO_PI * 12) % 12;
  if (hp1 == 0) hp1 = 12;
  
  // chiffres
  noStroke();
  textSize(rayon*0.12);
  textAlign(CENTER, CENTER);
  for (int i = 1; i <= 12; i++) {
    float angle = i * TWO_PI / 12 - HALF_PI;
    float x = cx + rayon*0.75 * cos(angle);
    float y = cy + rayon*0.75 * sin(angle);
    if (i == hp) {
      fill(255, 0, 0);
    } 
    else if (i == hp1) 
    {
    fill(0, 0, 255);
    }
    else 
    {
      fill(0);
    }
      text(i, x, y);
    }
  
  // cercle 2
  noFill();
  stroke(255);
  strokeWeight(1);
  ellipse(cx, cy, rayon*1.7, rayon*1.7);
  
  // aiguille longue
  float x2 = cx + rayon*0.65 * cos(angle1);
  float y2 = cy + rayon*0.65 * sin(angle1);
  stroke(255);
  strokeWeight(2);
  line(cx, cy, x2, y2);
  
  float fleche = 8;
  float fx1 = x2 + fleche * cos(angle1 - PI + 0.6);
  float fy1 = y2 + fleche * sin(angle1 - PI + 0.6);
  float fx2 = x2 + fleche * cos(angle1 - PI - 0.6);
  float fy2 = y2 + fleche * sin(angle1 - PI - 0.6);

  noStroke();
  fill(255);
  triangle(x2, y2, fx1, fy1, fx2, fy2);
  
  // aiguille courte
  float x3 = cx + rayon*0.35 * cos(angle2);
  float y3 = cy + rayon*0.35 * sin(angle2);
  stroke(255);
  strokeWeight(3);
  line(cx, cy, x3, y3);
  
  float tsilo = 8;
  float gx1 = x3 + tsilo * cos(angle2 - PI + 0.6);
  float gy1 = y3 + tsilo * sin(angle2 - PI + 0.6);
  float gx2 = x3 + tsilo * cos(angle2 - PI - 0.6);
  float gy2 = y3 + tsilo * sin(angle2 - PI - 0.6);

  noStroke();
  fill(255);
  triangle(x3, y3, gx1, gy1, gx2, gy2);
  
  // Pivot
  fill(0);
  noStroke();
  ellipse(cx, cy, 8, 8);
}
