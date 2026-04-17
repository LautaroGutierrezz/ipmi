/*LAUTARO GUTIERREZ.
 16-04-26
 TRABAJO N1 DIBUJO BASICO Y GITHUB.
 COMISIÓN 3 (DAVID BEDOIAN) MURAL URBANO DE CAMINO A CASA.*/

PImage mural;

void setup() {
  pushMatrix();
  size(800, 400);
  background(#1C7CFF);
  mural=loadImage("MURAL.png");
  popMatrix();
}
void draw() {
  //imagen comparativa
  pushMatrix();
  image(mural, 0, 0, 400, 400);
  popMatrix();

  translate(400, 0);
  //sol
  pushMatrix();
  fill(#DE801B);
  stroke(#4008A2);
  strokeWeight(10);
  ellipse(200, 398, 300, 350);
  popMatrix();

  //rayos
  pushMatrix();
  fill(#DE801B);
  stroke(#4008A2);
  strokeWeight(5);
  triangle(0, 394, 46, 374, 45, 399);
  triangle(45, 372, 0, 350, 50, 351);
  triangle(50, 352, 0, 309, 61, 311);
  triangle(45, 372, 0, 350, 50, 351);
  triangle(64, 311, 6, 240, 85, 278);
  triangle(86, 274, 41, 177, 124, 241);
  triangle(125, 239, 118, 136, 174, 221);
  triangle(176, 219, 208, 84, 234, 223);
  triangle(237, 224, 288, 137, 284, 246);
  triangle(287, 246, 365, 169, 320, 283);
  triangle(321, 287, 399, 244, 344, 327);
  triangle(343, 328, 399, 324, 353, 366);
  triangle(353, 368, 398, 392, 355, 399);
  popMatrix();

  //reflejos
  pushMatrix();
  fill(#4008A2);
  triangle(43, 392, 30, 390, 43, 385);
  triangle(44, 364, 35, 358, 46, 358);
  triangle(51, 339, 36, 324, 54, 323);
  triangle(68, 299, 58, 281, 75, 286);
  triangle(93, 263, 90, 238, 113, 247);
  triangle(135, 232, 139, 203, 162, 223);
  triangle(193, 217, 207, 178, 220, 219);
  triangle(250, 228, 269, 199, 271, 238);
  triangle(298, 255, 324, 234, 311, 271);
  triangle(328, 296, 356, 284, 338, 312);
  triangle(347, 337, 370, 338, 352, 354);
  triangle(355, 377, 375, 388, 359, 390);
  popMatrix();

  //pomulos
  pushMatrix();
  fill(#DE801B);
  stroke(#4008A2);
  strokeWeight(8);
  ellipse(120, 398, 140, 190);//izquierdo
  ellipse(280, 398, 140, 190);//derecho
  popMatrix();

  //detalles cara
  pushMatrix();
  fill(#4008A2);
  stroke(#4008A2);
  strokeWeight(2);
  line(187, 330, 212, 330);//z
  line(212, 330, 193, 340);//z
  line(193, 340, 212, 340);//z

  line(138, 249, 265, 250);//frente grande
  line(190, 254, 203, 254);//frente corta
  line(189, 353, 196, 378);//nariz(izquierda)
  line(208, 383, 213, 357);//nariz(derecha)
  line(90, 362, 139, 362);//parpado izquierdo
  line(104, 365, 126, 365);//parpado izquierdo
  line(263, 362, 300, 362);//parpado derecho
  line(279, 366, 287, 365);//parpado derecho
  line(288, 372, 292, 372);//parpado derecho
  line(69, 355, 77, 362);//rayo izquierdo
  line(77, 362, 64, 363);//rayo izquierdo
  line(64, 363, 74, 366);//rayo izquierdo
  line(74, 366, 70, 379);//rayo izquierdo
  line(328, 359, 335, 358);//rayo derecho
  line(335, 358, 331, 366);//rayo derecho
  line(331, 367, 335, 366);//rayo derecho
  line(337, 366, 334, 376);//rayo derecho
  line(216, 366, 226, 367);//lineas derechas
  line(214, 373, 222, 373);//lineas derechas
  line(212, 385, 221, 384);//lineas derechas
  line(212, 390, 219, 390);//lineas derechas
  line(181, 364, 172, 364);//lineas izquierdas
  line(184, 374, 177, 375);//lineas izquierdas
  line(186, 386, 180, 384);//lineas izquierdas
  line(187, 393, 181, 393);//lineas izquierdas
  fill(#FFFACB);
  stroke(#FFFACB);
  strokeWeight(4);
  line(180, 315, 183, 305);//n
  line(184, 304, 189, 314);//n
  line(194, 306, 200, 318);//n
  line(190, 316, 195, 306);//n
  line(200, 318, 207, 308);//n
  line(207, 308, 213, 316);//n

  //ojo izquierdo
  fill(#F0B624);
  stroke(#4008A2);
  strokeWeight(7);
  beginShape();
  vertex(64, 347);
  vertex(106, 356);
  vertex(138, 356);
  vertex(171, 340);
  vertex(158, 316);
  vertex(146, 309);
  vertex(126, 302);
  vertex(94, 309);
  vertex(73, 327);
  vertex(63, 340);
  vertex(57, 354);
  endShape();

  //ojo derecho
  fill(#F0B624);
  stroke(#4008A2);
  strokeWeight(7);
  beginShape();
  vertex(336, 347);
  vertex(294, 356);
  vertex(262, 356);
  vertex(229, 340);
  vertex(242, 316);
  vertex(254, 309);
  vertex(274, 302);
  vertex(306, 309);
  vertex(327, 327);
  vertex(337, 340);
  vertex(343, 354);
  endShape();

  //pupila derecha
  fill(#A5960F);
  stroke(#4008A2);
  strokeWeight(7);
  beginShape();
  vertex(79, 322);
  vertex(96, 330);
  vertex(112, 334);
  vertex(119, 335);
  vertex(150, 329);
  vertex(157, 321);
  vertex(145, 306);
  vertex(130, 301);
  vertex(119, 298);
  vertex(109, 300);
  vertex(95, 306);
  vertex(87, 310);
  vertex(79, 318);
  endShape();

  //retina
  fill(#4A5F15);
  ellipse(118, 311, 30, 20);

  //brillo
  fill(#EAE18E);
  stroke(255);
  strokeWeight(0);
  ellipse(140, 324, 4, 4);
  ellipse(143, 315, 9, 9);
  stroke(#EAE18E);
  strokeWeight(2);
  line(86, 320, 94, 324);

  //brillo de las pupilas
  fill(#FFFACB);
  stroke(#FFFACB);
  strokeWeight(4);
  curve(297, 265, 321, 334, 241, 334, 264, 265);


  //pupila izquierda
  fill(#A5960F);
  stroke(#4008A2);
  strokeWeight(7);
  beginShape();
  vertex(321, 322);
  vertex(304, 330);
  vertex(288, 334);
  vertex(281, 335);
  vertex(250, 329);
  vertex(243, 321);
  vertex(255, 306);
  vertex(270, 301);
  vertex(281, 298);
  vertex(291, 300);
  vertex(305, 306);
  vertex(313, 310);
  vertex(321, 318);
  endShape();

  //retina
  fill(#4A5F15);
  ellipse(280, 311, 30, 20);

  //brillo
  fill(#EAE18E);
  stroke(255);
  strokeWeight(0);
  ellipse(300, 321, 5, 5);
  ellipse(305, 314, 9, 9);

  //brillo de las pupilas
  fill(#FFFACB);
  stroke(#FFFACB);
  strokeWeight(4);
  curve(103, 265, 79, 334, 159, 334, 136, 265);
  popMatrix();

  //pestañas izquierdas
  pushMatrix();
  fill(#4008A2);
  stroke(#4008A2);
  strokeWeight(6);
  quad(92, 303, 89, 295, 94, 292, 98, 301);
  quad(108, 297, 104, 287, 115, 287, 114, 296);
  quad(127, 297, 129, 286, 140, 287, 135, 300);
  popMatrix();

  //pestañas derechas
  pushMatrix();
  quad(241, 313, 236, 298, 243, 295, 250, 308);
  quad(260, 301, 256, 281, 264, 279, 269, 297);
  quad(282, 295, 285, 283, 295, 286, 294, 299);
  quad(304, 305, 307, 295, 315, 302, 314, 309);
  popMatrix();
}

void mousePressed() {
  println(mouseX, mouseY);
}
