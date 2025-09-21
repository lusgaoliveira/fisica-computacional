
float a=320,b=220,theta=0.01,alfa,x,y; //Terra
float c=130,d=90,gama=0.01,psi,z,h; //Lua

void setup(){
size(1200,800);
}

void draw(){
  background(0);
  
  //Constantes 
  theta=theta+0.002;
  gama=gama+0.01;
  x=600+a*cos(theta);
  y=400+b*sin(theta);
  z=+c*cos(gama)+x;
  h=+d*sin(gama)+y;
  
  fill(0,0,255);
  ellipse(x,y,30,30); //Terra

  fill(211,211,211);
  ellipse(z,h,12,12); //Lua
  noFill();
  fill(255,255,55);
  ellipse(600,400,180,180); //Sol
}
