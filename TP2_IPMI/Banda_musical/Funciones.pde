//creamos nuestras propias funciones para que nuestro sketch quede más prolijo.

//se ejecuta la pantalla de incio
void pantallaInicio() {
  //fondo
  background(60);
  //dibujo del botón
  fill(120);
  noStroke();
  rectMode(CENTER);
  rect(320, 360, 300, 80);
  fill(255);
  textAlign(CENTER, CENTER);
  titulos=loadFont("Stencil.vlw");
  textFont(titulos);
  text("PULSA PARA INICIAR", 320, 360);
  //imágen del inicio
  pantallaInicio= loadImage("pantallaInicio.jpg");
  image(pantallaInicio, 170, 80, 300, 220);
}
//La variable que denota el espacio que se va a usar al clickear sobre el  botón de incio (mouseSobreRectangulo)
//en los "float" vamos a asignarle un valor especifico a (x,y, width y height)
boolean mouseSobreRectangulo( float x_, float y_, float w_, float h_  ) {
  if ( mouseX>x_-w_/2 && mouseX<x_+w_/2 && mouseY>y_-h_/2 && mouseY<y_+h_/2 ) {
    //si es verdadero que se cumpla
    return true;
  } else {
    //si es falso que no se cumpla
    return false;
  }
}

void pantallaUno() {
  contador++;//lo usamos para que "contador" vaya aumentando su variable en "1" por cada frame.
  background(#7C0709);
  pantallaUno= loadImage("theoutfield.jpg");
  image(pantallaUno, 40, contador/2.5, contador/3, contador/2.2);
  textAlign(CENTER);
  texto1= loadFont("cocogoose.vlw");
  textFont(texto1);
  textSize(32);
  text(" The Outfield\n fue una banda británica\n de pop rock\n formada en\n Londres\n durante los\n ochentas ", 417, height-contador/3, 300, 500);
  
  if ( contador>=60*8) { //usamos el contador por debajo de la imagen y el texto, para determinar en que frame/segundo queremos que se frene nuestra pantalla( en este caso 480/8s ).
    estado = 2; //ahora mismo "pantallaUno" está asignado en el estado 1, cuando ponemos este dos por debajo del if de contador, mostramos que; al pasar los 8 segundos, se va a hacer una transición con la "pantallaDos" que está asignada al estado (2).
    contador=0;//le asignamos un valor a contador
  }
}

void pantallaDos() {
  contador++;
  background (#171343);
  pantallaDos=loadImage("yourLove.jpg");
  image(pantallaDos, width-contador*3.4, 20, 400, 250); //frame 150
  textAlign(CENTER);
  texto2= loadFont("cocogoose.vlw");
  textFont(texto2);
  textSize(32);
  text(" reconocida mundialmente por su éxito <Your Love> \n Que se convirtió en un himno de la epoca. ", 315, 390, 600, contador/2); //la \n la uso para generar una sangría.
  if ( contador>=60*8 ) {
    estado = 3;
    contador=0;
  }
}
void pantallaTres() {
  contador++; 
  background (#B4B43A);
  pantallaTres=loadImage("musicos.jpg");
  image(pantallaTres, width/5.5, -height/2+contador/1.5, 400, 300); //frame 150
  textAlign(CENTER);
  texto3= loadFont("cocogoose.vlw");
  textFont(texto3);
  textSize(18);
  text("Fundada por\nTony Lewis, John Spinks y Alan Jackman ", 320, 500, 300, 200); //la \n la uso para generar una sangría.
  if ( contador>=60*8 ) {
    estado=4;
    contador=0;
  }
}

void pantallaCuatro() {
  contador++;
  background (#1B71B4);
  //fotos que se mueven de derecha a izquierda
  discos1=loadImage("bangig.jpg");
  image(discos1, width/1.22-contador*2.5, 120, 120, 110);
  discos2=loadImage("replay.jpg");
  image(discos2, width/1.22-contador*2.5, 360, 120, 110);

  //fotos que se mueven de izquierda a derecha
  discos3=loadImage("voices_on_babylon.jpg");
  image(discos3, contador*2.5, 360, 120, 110);
  discos4=loadImage("diamond_days.jpg");
  image(discos4, contador*2.5, 120, 120, 110);

  //foto que crece desde el medio
  discos5=loadImage("yourLove.jpg");
  image(discos5, 200, 140, contador/2.3, contador/2);

  //nombre del albúm top 1
  textAlign(CENTER);
  texto4= loadFont("cocogoose.vlw");
  textFont(texto4);
  textSize(32);
  text("PLAY DEEP", 305, height+contador/3, contador*100, 500);


  //titulo
  textAlign(CENTER);
  texto5= loadFont("cocogoose.vlw");
  textFont(texto5);
  textSize(32);
  text("¿Cual fue su disco más conocido?", 300, 280, 600, 500);
  if ( contador>=60*8) {
    estado=5;
    contador=0;
  }
}
void pantallaCinco() {
  contador++;
  background (0);
  pantallaCinco=loadImage("jhonSpinks.jpg");
  image(pantallaCinco, 10, 40, 300, 400);

  textAlign(CENTER);
  texto6= loadFont("cocogoose.vlw");
  textFont(texto6);
  textSize(32);
  text("tras\nel fallecimiento\nde\nJhon Spinks\nla banda\n se\ndisolvió", 470, contador/0.5, 600, 500); //la \n la uso para generar una sangría.
  if ( contador>=60*7) {
    estado=6;
    contador=0;
  }
}

void botonReinicio() {
  background(#FCB0CD);
  //dibujo del botón
  fill(255);
  noStroke();
  rectMode(CENTER);
  rect(320, 220, 400, 120);
  fill(0);
  textAlign(CENTER, CENTER);
  titulos=loadFont("Stencil.vlw");
  textFont(titulos);
  textSize(28);
  text("PULSA PARA REINICIAR", 315, 220);
}
//mismo razonamiento que se usó para hacer el "mouseSobreRectangulo".
boolean mouseSobreReinicio( float x_, float y_, float w_, float h_  ) {
  if ( mouseX>x_-w_/2 && mouseX<x_+w_/2 && mouseY>y_-h_/2 && mouseY<y_+h_/2 ) {
    //si es verdadero que se cumpla
    return true;
  } else {
    //si es falso que no se cumpla
    return false;
  }
}
