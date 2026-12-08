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
  //loads data into the code so it can be used for calculations
  data = loadStrings("Data used for Dear Data Sketch.txt");

  //creating the music and sound effects
  raceMusic = new SoundFile(this, "race-music.mp3");
  correctSound = new SoundFile(this, "correct.mp3");
  wrongSound = new SoundFile(this, "wrong.mp3");
  finishSound = new SoundFile(this, "finish.mp3");

  //creating the Fortnite game object
  Fortnite = new Game();
  
  //creating the Overwatch game object
  Overwatch = new Game();
  Overwatch.yPos= 50;
  Overwatch.maxTotal=1405;
  Overwatch.tokens = split(data[1], ',');
  Overwatch.colour = color(232, 108, 7);
  Overwatch.gImage = loadImage("images2.png");

  //creating the Pokemon Champions game object
  PokeChamp = new Game();
  PokeChamp.yPos= 100;
  PokeChamp.maxTotal=690;
  PokeChamp.tokens = split(data[2], ',');
  PokeChamp.colour = color(222, 227, 0);
  PokeChamp.gImage = loadImage("images3.jpeg");

  //creating the Sonic Racing Crossworlds game object
  SonicRace = new Game();
  SonicRace.yPos= 150;
  SonicRace.maxTotal=1420;
  SonicRace.tokens = split(data[3], ',');
  SonicRace.colour = color(0, 9, 227);
  SonicRace.gImage = loadImage("images4.jpeg");
  
  //creating the Super SmashBros game object
  SmashBros= new Game();
  SmashBros.yPos= 200;
  SmashBros.maxTotal=1285;
  SmashBros.tokens = split(data[4], ',');
  SmashBros.colour = color(255, 68, 0);
  SmashBros.gImage = loadImage("images5.png");
}

void draw() {
  //lowering the frame rate to 1 so that the data is added incremently when the race starts
  frameRate(1);
  background(128);
  
  //setting up the checkpoints to show the hours of playtime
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

  //drawing the games
  noStroke();

  Fortnite.drawGame();
  Overwatch.drawGame();
  PokeChamp.drawGame();
  SonicRace.drawGame();
  SmashBros.drawGame();
  
  //moving the games only when the raace starts;
  if (Fortnite.isMoving) Fortnite.moveGame();
  if (Overwatch.isMoving) Overwatch.moveGame();
  if (PokeChamp.isMoving) PokeChamp.moveGame();
  if (SonicRace.isMoving) SonicRace.moveGame();
  if (SmashBros.isMoving) SmashBros.moveGame();

  //drawing the instructions and prectictions
  drawInstructions();
  drawPrediction();

  //activate the finishRace method when all the games stop moving
  if (raceStarted && !raceFinished) {
    if (!Fortnite.isMoving && !Overwatch.isMoving && !PokeChamp.isMoving && !SonicRace.isMoving && !SmashBros.isMoving) {

      finishRace();
    }
  }
}

//method for starting the game and music
void startRace() {
  if (!raceStarted) {
    raceStarted= true;
    raceMusic.loop();
  }
}

void keyPressed() {

  // if space is pressed, the race starts and all the games start moving
  if (!raceStarted && key == ' ') {
    startRace();

    Fortnite.isMoving = true;
    Overwatch.isMoving = true;
    PokeChamp.isMoving = true;
    SonicRace.isMoving = true;
    SmashBros.isMoving = true;
  }

  //setting up the individual key presses that move each game depending on the key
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
  
  //allowing the user to make a prediction before the game starts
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
  //when the race finishes, stop the music
  if (!raceFinished) {
    raceFinished = true;
    raceMusic.stop();
    
    //setting which game is the winner (the default is Fortnite which is the winner for this data set)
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

    //play the sound effect for when the game finishes
    finishSound.play();
    
    
   
   //checking if a prediction is made and playing either the correct sound effect if the prediction is correct or the incorrect sound effect if the prediction is wrong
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

//method for drawing the instructions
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

//method for drawing how to make a prediction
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
