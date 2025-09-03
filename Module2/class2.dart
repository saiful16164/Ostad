
import 'dart:io';
void main() {
  String ? name;
  name = stdin.readLineSync();
  int  n = int.parse(stdin.readLineSync()!);
  print(n);
  print("Your Inputed Value is : $n");

  print(name);
}