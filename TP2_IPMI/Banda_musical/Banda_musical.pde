PImage pantallaInicio;
PImage pantallaUno;
PImage pantallaDos;
PImage pantallaTres;

//Pnatalla Cuatro
PImage discos1;
PImage discos2;
PImage discos3;
PImage discos4;
PImage discos5;

PImage pantallaCinco;
PFont texto1;
PFont texto2;
PFont texto3;
PFont texto4;
PFont texto5;
PFont texto6;
int estado;
int contador;
PFont titulos;

void setup() {
  size(640, 480);
}
void draw() {
  contador++;
  if (estado==0) { //marca el estado de cada una de las pantallas
    pantallaInicio();
  } else if (estado==1) {
    pantallaUno();
  } else if (estado==2) {
    pantallaDos();
  } else if (estado==3) {
    pantallaTres();
  } else if (estado==4) {
    pantallaCuatro();
  } else if (estado==5) {
    pantallaCinco();
  } else if (estado==6) {
    botonReinicio();
  }
}
void mousePressed() {
 //los if los usamos para decir que, al tocar en una coordenada concreta, los estados van a cambiar, por ende las panatallas van a cambiar
  if (estado==0) { //botón de inicio
    if (mouseSobreRectangulo(320, 360, 300, 80)) { //dejamos el "{" abierto en el primer if para encerrar al otro if que da la opción para cambiar de estado tocando al botón. Si lo cerramos antes va a cumplir esa función sin importar el estado en el que se encuentre.
      estado=1;
      contador=0;
    }
  } else if ( estado==6 ) {
    if (mouseSobreReinicio(320, 220, 400, 120)) { //botón de reinicio
      estado=0;
      contador=0;
    }
  }
}
