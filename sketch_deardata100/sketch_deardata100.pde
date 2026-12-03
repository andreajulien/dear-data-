Fan fan;

Row selfies;
Row people;
Row landscapes;
Row food;
Row screenshots;
Row animals;
Row events;
Row work;

void setup ()
{
  size(1500, 1850);// middle of canvas (750,925)
  PFont myFont = createFont("zapfino", 19);// loading text in
  textFont(myFont);

  fan= new Fan(750, 500, 245);

  Table table = loadTable("DearData100 - Sheet1-8.csv", "header");

  int nSelfies     = 0;
  int nPeople      = 0;
  int nLandscapes  = 0;
  int nFood        = 0;
  int nScreenshots = 0;
  int nAnimals     = 0;
  int nEvents      = 0;
  int nWork        = 0;

  for (int r = 0; r < 11; r++)
  {
    if (table.getString(r, "SELFIES") != null)    nSelfies     = nSelfies + table.getString(r, "SELFIES").replace(" ", "").length();
    if (table.getString(r, "PEOPLE") != null)     nPeople      = nPeople + table.getString(r, "PEOPLE").replace(" ", "").length();
    if (table.getString(r, "LANDSCAPES") != null) nLandscapes  = nLandscapes + table.getString(r, "LANDSCAPES").replace(" ", "").length();
    if (table.getString(r, "FOOD/DRINK") != null) nFood        = nFood + table.getString(r, "FOOD/DRINK").replace(" ", "").length();
    if (table.getString(r, "SCREENSHOT") != null) nScreenshots = nScreenshots + table.getString(r, "SCREENSHOT").replace(" ", "").length();
    if (table.getString(r, "ANIMALS") != null)    nAnimals     = nAnimals + table.getString(r, "ANIMALS").replace(" ", "").length();
    if (table.getString(r, "EVENTS") != null)     nEvents      = nEvents + table.getString(r, "EVENTS").replace(" ", "").length();
    if (table.getString(r, "WORK") != null)       nWork        = nWork + table.getString(r, "WORK").replace(" ", "").length();
  }

  selfies     = new Row(nSelfies, 1005, 500, 1225, 500, 1);
  people      = new Row(nPeople, 930, 680, 1085, 835, 2);
  landscapes  = new Row(nLandscapes, 750, 755, 750, 975, 3);
  food        = new Row(nFood, 570, 680, 415, 835, 4);
  screenshots = new Row(nScreenshots, 495, 500, 275, 500, 5);
  animals     = new Row(nAnimals, 570, 320, 415, 165, 6);
  events      = new Row(nEvents, 750, 245, 750, 25, 7);
  work        = new Row(nWork, 930, 320, 1085, 165, 8);
}

void draw()
{

  background(252, 255, 214);

  fan.display();

  if (dist(mouseX, mouseY, 750, 500) < 450)
  {
    selfies.display();
    people.display();
    landscapes.display();
    food.display();
    screenshots.display();
    animals.display();
    events.display();
    work.display();

    fill(0);
    textAlign(CENTER, CENTER);
    text("total data points=104", fan.x, fan.y);
    textAlign(LEFT, BASELINE);
  }

  if (mouseX < 490 && mouseY > 610)
  {
    stroke(5);
    fill(255);
    rect(40, 610, 450, 350);

    println(mouseX, mouseY);

    strokeWeight(1);
    stroke(10);
    fill(255);
    rect(40, 610, 450, 350);

    noStroke();
    fill(193, 110, 55);
    circle(70, 928, 20);
    text("circle=selfies", 100, 935);

    fill(220, 40, 40);
    ellipse(70, 893, 28, 16);
    text("ellipse=people", 100, 900);

    fill(240, 130, 20);
    rect(58, 845, 24, 16);
    text("rect=landscapes", 100, 860);

    stroke(210, 170, 0);
    strokeWeight(3);
    line(58, 820, 82, 806);
    fill(210, 170, 0);
    text("lines=food/drinks", 100, 820);

    stroke(40, 160, 70);
    strokeWeight(8);
    point(60, 776);
    point(70, 766);
    point(80, 776);
    fill(40, 160, 70);
    text("points=screenshots", 100, 780);

    noStroke();
    fill(30, 120, 220);
    arc(70, 740, 26, 26, PI, TWO_PI);
    text("arcs=animals", 100, 740);

    fill(130, 60, 200);
    triangle(70, 684, 58, 702, 82, 702);
    text("triangle=events", 100, 700);

    fill(230, 80, 160);
    quad(58, 646, 82, 644, 80, 662, 60, 660);
    text("quad=work", 100, 660);
  }
}

class Fan
{
  float x;
  float y;
  float size;


  Fan(float tempX, float tempY, float tempSize)
  {
    x = tempX;
    y = tempY;
    size = tempSize;
  }

  void display()
  {
    noStroke();
    fill(255, 255, 255);
    beginShape(TRIANGLE_FAN);
    vertex(x, y);
    vertex(x, y - size);
    vertex(x + size, y);
    vertex(x, y + size);
    vertex(x - size, y);
    vertex(x, y - size);
    endShape();
  }
}

class Row
{
  int count;//no.shapes
  float startX;//row start
  float startY;
  float endX; //row end
  float endY;
  int shape;//num=shape printed

  Row(int tempCount, float tempStartX, float tempStartY, float tempEndX, float tempEndY, int tempShape)
  {
    count = tempCount;
    startX = tempStartX;
    startY = tempStartY;
    endX = tempEndX;
    endY = tempEndY;
    shape = tempShape;
  }
  void display()
  {
    for (int i = 0; i < count; i++)
    {

      float amt = float(i) / count;
      float x = lerp(startX, endX, amt);//startx,endx diff
      float y = lerp(startY, endY, amt);//starty,endy diff


      float s = lerp(15, 30, amt);

      if (shape == 1)
      {
        noStroke();
        fill(193, 110, 55);
        circle(x, y, s);
      }
      if (shape == 2)
      {
        noStroke();
        fill(220, 40, 40);
        ellipse(x, y, s * 1.3, s * 0.8);
      }
      if (shape == 3)
      {
        noStroke();
        fill(240, 130, 20);
        rect(x - s / 2, y - s / 3, s, s * 0.7);
      }
      if (shape == 4)
      {
        stroke(210, 170, 0);
        strokeWeight(3);
        line(x - s / 2, y + s / 3, x + s / 2, y - s / 3);
      }
      if (shape == 5)
      {
        stroke(40, 160, 70);
        strokeWeight(10);
        point(x, y);
      }
      if (shape == 6)
      {
        noStroke();
        fill(30, 120, 220);
        arc(x, y, s, s, radians(180), radians(360));
      }
      if (shape == 7)
      {
        noStroke();
        fill(130, 60, 200);
        triangle(x, y - s / 2, x - s / 2, y + s / 2, x + s / 2, y + s / 2);
      }
      if (shape == 8)
      {
        noStroke();
        fill(230, 80, 160);
        quad(x - s / 2, y - s / 3, x + s / 2, y - s / 2, x + s / 3, y + s / 3, x - s / 3, y + s / 2);
      }
    }
  }
}
