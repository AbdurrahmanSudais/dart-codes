import 'dart:io';

void main() {
  stdout.write("write first number   ---->    ");
  int? firstNumber = int.tryParse(stdin.readLineSync()!);
  stdout.write("write second number   ---->    ");
  int? secondNumber = int.tryParse(stdin.readLineSync()!);
  stdout.write("write your operator(+, - , * , /)   ---->    ");
  String? operator = stdin.readLineSync()!;

  if (firstNumber == null || secondNumber == null) {
    print("invalid input");
    return;
  }

  var answer;

  if (operator == '+') {
    answer = firstNumber + secondNumber;
  } else if (operator == '-') {
    answer = firstNumber - secondNumber;
  } else if (operator == '*') {
    answer = firstNumber * secondNumber;
  } else if (operator == '/') {
    answer = firstNumber / secondNumber;
  } else {
    print("invalid input");
    return;
  }

  print("$firstNumber $operator $secondNumber = $answer");
}
