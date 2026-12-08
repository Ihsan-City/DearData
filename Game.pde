class Game {
  float xPos;
  float yPos;
  color colour;
  float total;
  float maxTotal;
  String [] tokens;
  int index = 0;
  PImage gImage;
  boolean isMoving = false;
  boolean hasFinished = false;
  
  //constructor class for game (default values are for Fortnite in this game)
  Game()
  {
    xPos = 0;
    yPos = 0;
    colour = color(108, 2, 180);
    total = 0;
    tokens = split(data[0], ',');
    maxTotal= 1590;
    gImage = loadImage("images.jpeg");
  }
  
  //method for drawing the game
  void drawGame()
  {
    noStroke();
    fill(colour);
    rect(0, yPos, total,50);
    image(gImage,xPos, yPos,50,50);
  }
  
  //method for moving the game
  void moveGame() {
    if ( index < tokens.length && total < maxTotal)
    {
      float rawData = Float.parseFloat(tokens[index]);
      
      rawData = min(rawData, maxTotal - total);
      
      total = total + rawData;

      xPos= total;
      
      index++;
    }
    
    //method in case the data in file goes over the maximum total of data that is given (this does not really get used in this code)
    if (total>=maxTotal){
      total=maxTotal;
      xPos=maxTotal;
      isMoving= false;
      hasFinished = true;
      
     
    }
  }
}
