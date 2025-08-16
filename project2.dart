import 'dart:io';
import 'dart:math';

void main() {
  while (3 > 2) {
    var randomNumber = Random().nextInt(6) + 1;
    stdout.write("do you wanna roll a die?");
    String? userInput = stdin.readLineSync();

    if (userInput == "yes" || userInput == "YES") {
      print("you rolled $randomNumber");
    } else if (userInput == "no" || userInput == "no") {
      break;
    } else {
      print("wrong input");
    }
  }
}
