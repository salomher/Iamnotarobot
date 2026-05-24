// Hacking, captcha corrupto 

PImage Img;
PImage Icons;

boolean[] Seleccion = new boolean[9];

String Objetivo = "STAIRS";

int ImgX = 70;
int ImgY = 160;

int GridSize = 3;
int Cell;

int[] Mapping = new int[9];

int ClickCount = 0;
int Trigger;

int[] Rotacion = new int[9];

PFont Bold;
PFont Light;

void setup() {
size(500, 620);
pixelDensity(1);

Img = loadImage("ESCALERA.jpg");
Icons = loadImage("Iconos.png");

Bold = createFont("Arial-BoldMT", 22);
Light = createFont("Arial", 12);

// imagen recortada
int TargetSize = min(Img.width, Img.height);
Img = Img.get(
(Img.width - TargetSize) / 2,
(Img.height - TargetSize) / 2,
TargetSize,
TargetSize
);

Img.resize(360, 360);

Cell = Img.width / GridSize;

// piezas en orden inicial 0-8
for (int i = 0; i < 9; i++) {
Mapping[i] = i;
Rotacion[i] = 0;
}

// activar rotaciones
Trigger = int(random(5, 11));
}

void draw() {
background(240);

fill(255);
rect(50, 50, 400, 520);

noFill();
stroke(180);
rect(50, 50, 400, 520);

fill(#498fe2);
noStroke();
rect(55, 55, 390, 90);

fill(255);
textFont(Light);
textSize(12);
textAlign(LEFT);

text("Select all squares with", 70, 85);

textFont(Bold);
textSize(22);
text(Objetivo, 70, 110);

textFont(Light);
textSize(12);
text("If there are none, click skip", 70, 129);

// grid 3x3
for (int i = 0; i < 9; i++) {

int col = i % 3; // columna
int row = i / 3; // fila

int x = ImgX + col * Cell;
int y = ImgY + row * Cell;

int tile = Mapping[i];

// calcula de donde recortar la imagen dentro del grid
int sx = (tile % 3) * Cell;
int sy = (tile / 3) * Cell;

pushMatrix();
imageMode(CENTER);

translate(x + Cell/2, y + Cell/2);
rotate(radians(Rotacion[i])); // rotacion si aplica

image(Img.get(sx, sy, Cell, Cell), 0, 0);

popMatrix();
imageMode(CORNER);

// borde de cada casilla
noFill();
stroke(200);
rect(x, y, Cell, Cell);
}

stroke(0, 150, 255);
strokeWeight(2);

// dibujar seleccion (marca las casillas)
for (int i = 0; i < 9; i++) {

if (Seleccion[i]) {

int col = i % 3;
int row = i / 3;

int x = ImgX + col * Cell;
int y = ImgY + row * Cell;

rect(x, y, Cell, Cell);
}
}

fill(#fdfffe);
stroke(180);
rect(50, 535, 400, 50);

image(Icons, 70, 547, 90, 27);

fill(#498fe2);
noStroke();
rect(330, 542, 100, 36);

fill(255);
textAlign(CENTER, CENTER);
textSize(12);
text("SKIP", 380, 560);
}

void mousePressed() {

ClickCount++;

// revisar que casilla se clica
for (int i = 0; i < 9; i++) {

int col = i % 3;
int row = i / 3;

int x = ImgX + col * Cell;
int y = ImgY + row * Cell;

if (mouseX > x && mouseX < x + Cell && mouseY > y && mouseY < y + Cell) {

// despues de X clicks empieza a rotar 
if (ClickCount >= Trigger) {
Rotacion[i] = int(random(4)) * 90;
}

int tile = Mapping[i];

// si es escalera (3-8)
if (tile == 3 || tile == 4 || tile == 5 || tile == 6 || tile == 7 || tile == 8) {

// busca una pieza que no sea escalera para intercambiar
for (int j = 0; j < 9; j++) {
int t = Mapping[j];

if (t == 0 || t == 1 || t == 2) {

// swap
int temp = Mapping[i];
Mapping[i] = Mapping[j];
Mapping[j] = temp;
break;
}
}

} else {
  
// si no es escalera, solo selecciono o deselecciono
Seleccion[i] = !Seleccion[i];
}

break;
}
}

// botón skip
if (mouseX > 330 && mouseX < 430 && mouseY > 542 && mouseY < 578) {

// reset 
for (int i = 0; i < 9; i++) {
Mapping[i] = i;
Seleccion[i] = false;
Rotacion[i] = 0;
}

ClickCount = 0;
Trigger = int(random(5, 11));
}
}
