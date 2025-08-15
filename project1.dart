// Abdurrahman sudais🏆💕🌹 code

//import my libraries
import 'dart:io';
import 'dart:math';

void main() {
  // created a for loop to make things interesting.
  for (int i = 0; i < 3; i++) {
    // i declared the variable to store a random value where 0 > i > 11 for i in the variable
    var randomNumber = Random().nextInt(10) + 1;
    //me asking for input from the user🥲
    stdout.write("enter a word from 1 - 10:    --->  ");
    //store user input in a variable and converted the stringed variable to an integer using the tryparse which would help traffic inputs that are'nt integers

    int? userNumber = int.tryParse(stdin.readLineSync()!.trim());
    //a condition to catch an error
    if (userNumber == null || userNumber < 1 || userNumber > 10) {
      print("invalid input😹");
      break;
    }
    
    //the main code🥷
    if (userNumber == randomNumber) {
      print("congratulations, you got it right!!! it was $randomNumber");
      continue;
    } else if (userNumber < randomNumber) {
      print(
        "aim higher next time, you almost got it right",
      );
    } else {
      print("aim lower, you were close");
    }
    //to send a message saying the game is over❌
    if (i == 2) {
      print("game over, the answer was $randomNumber");
    }
  }
}
