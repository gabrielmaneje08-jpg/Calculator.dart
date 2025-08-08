void main() {
  print("Welcome to the Dart Calculator!");

  // Get the first number
  print("Enter the first number:");
  double num1 = double.parse(stdin.readLineSync()!);

  // Get the operator
  print("Enter the operator (+, -, *, /):");
  String operator = stdin.readLineSync()!;

  // Get the second number
  print("Enter the second number:");
  double num2 = double.parse(stdin.readLineSync()!);

  // Perform the calculation based on the operator
  double result;

  switch (operator) {
    case '+':
      result = num1 + num2;
      break;
    case '-':
      result = num1 - num2;
      break;
    case '*':
      result = num1 * num2;
      break;
    case '/':
      if (num2 == 0) {
        print("Error: Cannot divide by zero.");
        return;
      }
      result = num1 / num2;
      break;
    default:
      print("Invalid operator.");
      return;
  }

  // Display the result
  print("Result: $num1 $operator $num2 = $result");
}