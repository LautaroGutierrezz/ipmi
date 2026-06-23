
void colorCalido() {
  contador++;
  float cant = 13;
  float tam = 400;

  pushMatrix();
  translate(600, 200); // centro de referencia

  for (int i = 0; i < cant; i++) {
    float t= map(mouseY*i,0, 600 , 400,0);
    color mezcla = lerpColor(cl1, cl2, t);
    if (i % 2 == 0) {
      noStroke();
      fill(mezcla);
    } else {
      fill(255, 180, 0);//color intermedio
    }

    float lado = map(i, 0, cant+1, tam, 0);

    // cuadrados concéntricos
    rect(0, 0, lado, lado);

    // calles
    for (int k = 0; k <4; k++) {//calles
      rotate(PI/2); //el lienzo se rota en 90° hasta llegar a 4
      for (int j = 0; j < cant; j++) {//calles
        if (j % 2 == 0) {
          noStroke();
          fill(mezcla);
        } else {
          fill(255,180,0);
        }

        rect(208-(200/cant-1)*j, 0, 200/cant, 87);   // derecha
      }
    }

    // cuadraditos centrales
    fill(cl2);
    rect(0, 0, 50, 50);
    fill(cl1);
    rect(0, 0, 20, 20);
    image(ejemplo, -600, -200, 400, 400);
  }
  popMatrix();
}

void colorFrio() {
  contador++;
  float cant = 13;
  float tam = 400;

  pushMatrix();
  translate(600, 200); // centro de referencia

  for (int i = 0; i < cant; i++) {
    float t = (sin(frameCount*0.5 + i*0.5));
    color mezcla = lerpColor(cl3, cl4, t);
    if (i % 2 == 0) {
      noStroke();
      fill(mezcla);
    } else {
      fill(0, 180, 255);//color intermedio
    }

    float lado = map(i, 0, cant+1, tam, 0);

    // cuadrados concéntricos
    rect(0, 0, lado, lado);

    // calles
    for (int k = 0; k <4; k++) {//calles
      rotate(PI/2); //el lienzo se rota en 90° hasta llegar a 4
      for (int j = 0; j < cant; j++) {//calles
        if (j % 2 == 0) {
          noStroke();
          fill(mezcla);
        } else {
          fill(0,180,255);
        }

        rect(208-(200/cant-1)*j, 0, 200/cant, 87);   // derecha
      }
    }
    // cuadraditos centrales
    fill(cl4);
    rect(0, 0, 50, 50);
    fill(cl3);
    rect(0, 0, 20, 20);
    image(ejemplo, -600, -200, 400, 400);
  }
  popMatrix();
}
