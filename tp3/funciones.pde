void Ilusion() {
  contador++;
  float cant = 13;
  float tam = 400;

  pushMatrix();
  translate(600, 200); // centro de referencia
  image(ejemplo, -600, -200, 400, 400);

  // bucle principal
  for (int i = 0; i < cant; i++) {// cuadrados concéntricos
    if (i % 2 == 0) {
      noStroke();
      fill(0);
    } else {
      fill(255);
    }

    float lado = map(i, 0, cant+1, tam, 0);
    rect(0, 0, lado, lado);

    // calles
    for (int k = 0; k <4; k++) {//calles
      rotate(PI/2); //el lienzo se rota en 90° hasta llegar a 4
      for (int j = 0; j < cant; j++) {//calles
        if (j % 2 == 0) {
          noStroke();
          fill(0);
        } else {
          fill(255);
        }

        rect(208-(200/cant-1)*j, 0, 200/cant, 87);   // derecha
      }
    }
  }

  // cuadrados centrales
  fill(255);
  rect(0, 0, 50, 50);
  fill(0);
  rect(0, 0, 20, 20);

  popMatrix();
}




void rotacion() {
  contador++;
  float cant = 13;
  float tam = 400;

  pushMatrix();
  translate(600, 200);
  image(ejemplo, -600, -200, 400, 400);
  for (int i = 0; i < cant; i++) {
    if (i % 2 == 0) {
      noStroke();
      fill(0);
    } else {
      fill(255);
    }

    float lado = map(i, 0, cant+1, tam, 0);
    rotate(radians(map(i, 0, cant, 0, sin(frameCount*0.1)*5)));// al usar sin/seno, nuestro objeto va a girarse entre -5 y 5 grafos

    rect(0, 0, lado, lado);
    
    for (int k = 0; k <4; k++) {//calles
      rotate(PI/2); //el lienzo se rota en 90° hasta llegar a 4
      for (int j = 0; j < cant; j++) {//calles
        if (j % 2 == 0) {
          noStroke();
          fill(0);
        } else {
          fill(255);
        }

        rect(208-(200/cant-1)*j, 0, 200/cant, 87);   // derecha
      }
    }
  }

  fill(255);
  rect(0, 0, 50, 50);
  fill(0);
  rect(0, 0, 20, 20);

  popMatrix();
}
