import processing.sound.*;

SoundFile raceMusic;
SoundFile correctSound;
SoundFile wrongSound;
SoundFile finishSound;

boolean raceFinished = false;
boolean finishSoundPlayed = false;

String[] data;

Game Fortnite;
Game Overwatch;
Game PokeChamp;
Game SonicRace;
Game SmashBros;

String prediction = "Make your prediction!";
boolean raceStarted = false;
boolean predictionMade = false;
String winner = "";

void setup() {
  size(1680, 700);
  data = loadStrings("Data used for Dear Data Sketch.txt");

  raceMusic = new SoundFile(this, "race-music.mp3");
  correctSound = new SoundFile(this, "correct.mp3");
  wrongSound = new SoundFile(this, "wrong.mp3");
  finishSound = new SoundFile(this, "finish.mp3");

  Fortnite = new Game();

  Overwatch = new Game();
  Overwatch.yPos= 50;
  Overwatch.maxTotal=1405;
  Overwatch.tokens = split(data[1], ',');
  Overwatch.colour = color(232, 108, 7);
  Overwatch.gImage = loadImage("images2.png");

  PokeChamp = new Game();
  PokeChamp.yPos= 100;
  PokeChamp.maxTotal=690;
  PokeChamp.tokens = split(data[2], ',');
  PokeChamp.colour = color(222, 227, 0);
  PokeChamp.gImage = loadImage("images3.jpeg");

  SonicRace = new Game();
  SonicRace.yPos= 150;
  SonicRace.maxTotal=1420;
  SonicRace.tokens = split(data[3], ',');
  SonicRace.colour = color(0, 9, 227);
  SonicRace.gImage = loadImage("images4.jpeg");

  SmashBros= new Game();
  SmashBros.yPos= 200;
  SmashBros.maxTotal=1285;
  SmashBros.tokens = split(data[4], ',');
  SmashBros.colour = color(255, 68, 0);
  SmashBros.gImage = loadImage("images5.png");
}

void draw() {
  frameRate(1);
  background(128);

  stroke(0);
  strokeWeight(2);
  fill(0);
  textSize(12);
  textAlign(CENTER);

  for (int hour = 1; hour <=27; hour++) {
    int x = hour * 60;
    line(x, 0, x, 260);

    text(hour + "hour" + (hour ==1?"":"s"), x, 275);
  }

  noStroke();

  Fortnite.drawGame();
  Overwatch.drawGame();
  PokeChamp.drawGame();
  SonicRace.drawGame();
  SmashBros.drawGame();

  if (Fortnite.isMoving) Fortnite.moveGame();
  if (Overwatch.isMoving) Overwatch.moveGame();
  if (PokeChamp.isMoving) PokeChamp.moveGame();
  if (SonicRace.isMoving) SonicRace.moveGame();
  if (SmashBros.isMoving) SmashBros.moveGame();

  drawInstructions();
  drawPrediction();

  if (raceStarted && !raceFinished) {
    if (!Fortnite.isMoving && !Overwatch.isMoving && !PokeChamp.isMoving && !SonicRace.isMoving && !SmashBros.isMoving) {

      finishRace();
    }
  }
}

void startRace() {
  if (!raceStarted) {
    raceStarted= true;
    raceMusic.loop();
  }
}
void keyPressed() {

  if (!raceStarted && key == ' ') {
    startRace();

    Fortnite.isMoving = true;
    Overwatch.isMoving = true;
    PokeChamp.isMoving = true;
    SonicRace.isMoving = true;
    SmashBros.isMoving = true;
  }

  if (!raceStarted && (key == 'q' || key == 'Q')) {
    Fortnite.isMoving = true;
    startRace();
  }
  if (!raceStarted && (key == 'w' || key == 'W')) {
    Overwatch.isMoving = true;
    startRace();
  }
  if (!raceStarted && (key == 'e' || key == 'E')) {
    PokeChamp.isMoving = true;
    startRace();
  }
  if (!raceStarted &&(key == 'r' || key == 'R')) {
    SonicRace.isMoving = true;
    startRace();
  }
  if (!raceStarted &&(key == 't' || key == 'T')) {
    SmashBros.isMoving = true;
    startRace();
  }

  if (!raceStarted) {
    if (key == '1') {
      prediction = "Fortnite";
      predictionMade = true;
    }
    if (key == '2') {
      prediction = "Overwatch";
      predictionMade = true;
    }
    if (key == '3') {
      prediction = "PokeChamp";
      predictionMade = true;
    }
    if (key == '4') {
      prediction = "SonicRace";
      predictionMade = true;
    }
    if (key == '5') {
      prediction = "SmashBros";
      predictionMade = true;
    }
  }
}

void finishRace() {
  if (!raceFinished) {
    raceFinished = true;
    raceMusic.stop();
    
    float highestTotal = Fortnite.total;
    winner = "Fortnite";
    
    if (Overwatch.total > highestTotal){
      highestTotal= Overwatch.total;
      winner = "Overwatch";
    }
    
    if (PokeChamp.total > highestTotal){
      highestTotal= PokeChamp.total;
      winner = "PokeChamp";
    }

   if (SonicRace.total > highestTotal){
      highestTotal= SonicRace.total;
      winner = "SonicRace";
    }

   if (SmashBros.total > highestTotal){
      highestTotal= SmashBros.total;
      winner = "SmashBros";
    }

    
    finishSound.play();
    
   
    if (predictionMade) {
      
      delay(1000);

      if (prediction == winner) {
        correctSound.play();
      } else {
        wrongSound.play();
      }
    }
  }
}

void drawInstructions() {
  fill(255);
  textAlign(LEFT);
  textSize(18);

  text("HOW TO CONTROL THE RACE", 50, 350);

  textSize(15);
  text("Press SPACE to start all games moving.", 50, 380);
  text("Press Q to start Fortnite", 50, 405);
  text("Press W to start Overwatch", 50, 430);
  text("Press E to start PokeChamp", 50, 455);
  text("Press R to start SonicRace", 50, 480);
  text("Press T to start SmashBros", 50, 505);
}

void drawPrediction() {
  fill(255);
  textAlign(LEFT);

  textSize(20);
  text("WHO DO YOU THINK WILL WIN?", 750, 350);

  textSize(16);
  text("Press a number to make your prediction:", 750, 385);

  text("1 - Fortnite", 750, 420);
  text("2 - Overwatch", 750, 445);
  text("3 - PokeChamp", 750, 470);
  text("4 - SonicRace", 750, 495);
  text("5 - SmashBros", 750, 520);

  textSize(18);
  text("Your prediction;" + prediction, 750, 565);

  if (raceStarted) {
    text("The race has started!", 750, 610);
  }
}
