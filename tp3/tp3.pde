/*LAUTARO GUTIERREZ
LEGAJO:125596/3
COMISIÓN 3:DAVID BEDOIAN
https://youtu.be/rj5JNPBi6IM*/
PImage ejemplo;
int contador;
int estado;
color cl1, cl2, cl3, cl4;

void setup() {
  size(800, 400);
  rectMode(CENTER);
  estado = 0; // arranca en Ilusion
  ejemplo=loadImage("ejemploOptico.jpg");
  cl1=color(255, 0, 0);
  cl2=color(255, 200, 0);
  cl3=color(0, 0, 255);
  cl4=color(0, 200, 255);
}
void draw() {
  background(0);
  if (estado == 0) {
    Ilusion();
  } else if (estado == 1) {
    rotacion();
  } else if (estado == 2) {
    colorCalido();
  } else if (estado == 3) {
    colorFrio();
  }
}
void mousePressed() {
  if (estado == 0) {
    if (recuadro(600, 200, 400, 400)) {//margen donde se cambia de fase
      estado = 1;
      contador = 0;
    }
  }
}
boolean recuadro(float x_, float y_, float w_, float h_) {
  return (mouseX > x_-w_/2 && mouseX < x_+w_/2 &&
    mouseY > y_-h_/2 && mouseY < y_+h_/2);
}
void keyPressed() {
  if (key == 'r'||key=='R') {    // reinicia al estado inicial
    estado = 0;
    contador = 0;
  } else if (key=='1') { //colorCalido
    estado=2;
    contador=0;
  } else if (key=='2') { //colorFrio
    estado=3;
    contador=0;
  }
}
