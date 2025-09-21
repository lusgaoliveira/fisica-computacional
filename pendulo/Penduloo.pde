float dt = 1/15.0;
float t = dt*121.0;
float g = 9.8;
float l = 300.0;
float thetaSol = 0.0;
float thetaEul = 1.0;
float thetaVelEul = 0.0;
float thetaAccEul = 0.0;
float thetaHeun = 1.0;
float thetaVelHeun = 0.0;
float thetaVelHeun2 = 0.0;
float thetaAccHeun = 0.0;
float thetaAccHeun2 = 0.0;

PVector posOrigen, pos;

void setup() {
  size(600, 600);
  background(200);
  
  posOrigen = new PVector(0, 0);
  pos = new PVector(0, 0);
}

void draw() {
  background(200);
  translate(width/2, height/6);
  
  // Teto Que Segura o Sistema de Pendulos 
  strokeWeight(3);
  stroke(0);
  line(-width/3, 0, width/3, 0);
  
  
  // Pendulo Negro
  thetaSol = sin(sqrt(g/l)*t);
  
  pos.x = l * cos(thetaSol + HALF_PI);
  pos.y = l * sin(thetaSol + HALF_PI);
  
  line(posOrigen.x, posOrigen.y, pos.x, pos.y);
  noStroke();
  fill(0);
  ellipse(pos.x, pos.y, 50, 50);
  
  
  // Pendulo Azul
  thetaEul += thetaVelEul * dt;
  thetaVelEul += thetaAccEul * dt;
  thetaAccEul = (-1 * g/l) * sin(thetaEul);
  
  pos.x = l * cos(thetaEul+HALF_PI);
  pos.y = l * sin(thetaEul+HALF_PI);
  
  strokeWeight(3);
  stroke(0, 0, 255);
  line(posOrigen.x, posOrigen.y, pos.x, pos.y);
  noStroke();
  fill(0, 0, 255);
  ellipse(pos.x, pos.y, 50, 50);
  
  
  // Pendulo Branco
  thetaAccHeun = (-1 * g/l) * sin(thetaHeun);
  thetaVelHeun2 = thetaVelHeun + thetaAccHeun * dt;
  thetaHeun += (thetaVelHeun + thetaVelHeun2) * 0.5 * dt;
  thetaAccHeun2 = (-1 * g/l) * sin(thetaHeun);
  thetaVelHeun += (thetaAccHeun + thetaAccHeun2) * 0.5 * dt;
  
  pos.x = l * cos(thetaHeun+HALF_PI);
  pos.y = l * sin(thetaHeun+HALF_PI);
  
  strokeWeight(3);
  stroke(255, 255, 255);
  line(posOrigen.x, posOrigen.y, pos.x, pos.y);
  noStroke();
  fill(255, 255, 255);
  ellipse(pos.x, pos.y, 50, 50);
  
  t += dt;
}
  
