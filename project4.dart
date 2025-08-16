import 'dart:io';
import 'dart:math';

void main() {
  stdout.write("choose a level  <>  (easy / medium / hard)   ---->   ");
  String? userLevel = stdin.readLineSync()?.toLowerCase();
  var randomNumberEasy = Random().nextInt(10) + 1;
  var randomNumberMedium = Random().nextInt(50) + 1;
  var randomNumberHard = Random().nextInt(100) + 1;

  if (userLevel == 'easy') {
    for (int i = 0; i < 5; i++) {
      if(i == 0){
        stdout.write("u have five tries, pick a number from 1 - 10   ---->   ");
      }
      else if(i == 1){
        stdout.write("u have four tries left, pick a number from 1 - 10   ---->   ");
      }
      else if(i == 2){
        stdout.write("just three tries left, pick a number from 1 - 10   ---->   ");
      }
      else if(i == 3){
        stdout.write("two tries to go, pick a number from 1 - 10   ---->   ");
      }
      else if(i == 4){
        stdout.write("just one try left, pick a number from 1 - 10   ---->   ");
      }
      
      int? userInputEasy = int.tryParse(stdin.readLineSync()!.trim());

      if (userInputEasy == null || userInputEasy < 1 || userInputEasy > 10) {
        print("invalid input(number must be from 1-10)");
        break;
      }

      if (randomNumberEasy == userInputEasy) {
        print('congratulations🏆 you guessed right');
        break;
      } else if (randomNumberEasy > userInputEasy) {
        print("too low");
      } else if (randomNumberEasy < userInputEasy) {
        print("too high");
      }

      if (i == 5) {
        print("game over, the number was $randomNumberEasy");
      }
    }
  } else if (userLevel == 'medium') {
    for (int i = 0; i < 7; i++) {
      if(i == 0){
        stdout.write("u have seven tries, pick a number from 1 - 50   ---->   ");
      }
      if(i == 1){
        stdout.write("u have six tries left, pick a number from 1 - 50   ---->   ");
      }
      if(i == 2){
        stdout.write("u have five tries, pick a number from 1 - 50   ---->   ");
      }
      else if(i == 3){
        stdout.write("u have four tries left, pick a number from 1 - 50   ---->   ");
      }
      else if(i == 4){
        stdout.write("just three tries left, pick a number from 1 - 50   ---->   ");
      }
      else if(i == 5){
        stdout.write("two tries to go, pick a number from 1 - 50   ---->   ");
      }
      else if(i == 6){
        stdout.write("just one try left, pick a number from 1 - 50   ---->   ");
      }
      
      int? userInputMedium = int.tryParse(stdin.readLineSync()!.trim());

      if (userInputMedium == null ||
          userInputMedium < 1 ||
          userInputMedium > 50) {
        print("invalid input(number must be from 1-50)");
        break;
      }

      if (randomNumberMedium == userInputMedium) {
        print('spot on bruvaa, you got it right');
        break;
      } else if (randomNumberMedium > userInputMedium) {
        print("too low");
      } else if (randomNumberMedium < userInputMedium) {
        print("too high");
      }

      if (i == 7) {
        print("game over, the number was $randomNumberMedium");
      }
    }
  } else if (userLevel == 'hard') {
    for (int i = 0; i < 10; i++) {
      if(i == 0){
        stdout.write("u have 10 tries in this level to pick a number from 1 - 100   ---->   ");
      }
      if(i == 1){
        stdout.write("u have nine tries, pick a number from 1 - 100   ---->   ");
      }
      if(i == 2){
        stdout.write("u still have eight tries left, pick a number from 1 - 100   ---->   ");
      }
      if(i == 3){
        stdout.write("u have seven tries, pick a number from 1 - 100   ---->   ");
      }
      if(i == 4){
        stdout.write("u have six tries left, pick a number from 1 - 100   ---->   ");
      }
      if(i == 5){
        stdout.write("u have five tries, pick a number from 1 - 100   ---->   ");
      }
      else if(i == 6){
        stdout.write("u have four tries left, pick a number from 1 - 100   ---->   ");
      }
      else if(i == 7){
        stdout.write("just three tries left, pick a number from 1 - 100   ---->   ");
      }
      else if(i == 8){
        stdout.write("two tries to go, pick a number from 1 - 100   ---->   ");
      }
      else if(i == 9){
        stdout.write("just one try left, pick a number from 1 - 100   ---->   ");
      }
      int? userInputHard = int.tryParse(stdin.readLineSync()!.trim());

      if (userInputHard == null || userInputHard < 1 || userInputHard > 100) {
        print("invalid input(number must be from 1-100)");
        break;
      }

      if (randomNumberHard == userInputHard) {
        print('congratulations, you got it right');
        break;
      } else if (randomNumberHard > userInputHard) {
        print("too low");
      } else if (randomNumberHard < userInputHard) {
        print("too high");
      }

      if (i == 10) {
        print("game over, the number was $randomNumberHard");
      }
    }
  } else {
    print("invalid input");
  }
}
