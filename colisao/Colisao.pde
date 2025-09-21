// raios e1 e e2, e outras variaveis relacionadas

float r1 = 20;
float r2 = 15;
float dminx;
float dminy;
float barriere1;
float barriere2;
float R = r1/2+r2/2;

// posições e1 e e2

float posX;
float posY;
float posA;
float posB;

// velocidades e1 e e2

float ve1 = r1/10;
float ve2 = r2/10;

// velocidades vetoriais

float velX = ve1*cos(0); //cos(0) = 1
float velY = ve1*sin(90); // sin(90) = 1
float velA = ve2*cos(0);
float velB = ve2*sin(90);

void setup() {
  
  size(600,400); 
  background(0);
  noStroke();
  stroke(60,150,60);
  posX = width/10;
  posY = height/2;
  posA = 9*width/10;
  posB = height/2;
  
  velX = ve1;
  velY = 0*ve1;
  velA = ve2;
  velB = 0*ve2;
  
}
  
void draw(){
  background(0);
      
  posX += velX;
  posY += velY;
  posA += velA;
  posB += velB;

dminx = abs(posX - posA);
barriere1 = abs(width-r1);
barriere2 = abs(width-r2);

//  colisão em 2d ->> dminy = abs(posY - posB);

if (posX >= barriere1 || posX < r1) {
  velX *= -1;
}
if (posA >= barriere2 || posA < r2) {
  velA *= -1;
}
if (dminx <= R) {
  velX *= -1;
}
if (dminx <= R) {
  velA *= -1;
}
  fill(255,255,255);
  ellipse(posX,posY,r1,r1);
  fill(255,0,0);
  ellipse(posA,posB,r2,r2);
}
