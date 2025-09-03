import 'dart:io';
class fruite
{
  String name;
  String color;
  int price;
  fruite(this.name,this.color,this.price);
}
main()
{
  int n=3;
  List<fruite> fr= [];
  for(int i=0;i<n;i++)
  {
    String nm = stdin.readLineSync()!;
    String clr = stdin.readLineSync()!;
    int pric = int.parse(stdin.readLineSync()!);
    fruite frt = fruite(nm, clr, pric);
    fr.add(frt);
  }
  print('Original Fruit Details before Discount:\n');
  printFruits(fr);
  print('\nFruit Details after Discount:');
  fruitsDiscount(fr);
}
void printFruits(List<fruite> fruits) {
  for (var fruit in fruits) {
    print('Name: ${fruit.name}, Color: ${fruit.color}, Price: \$${fruit.price.toStringAsFixed(1)}');
  }
}
void fruitsDiscount(List<fruite> fruits) {
  for (var fruit in fruits) {
    double discount = fruit.price * 0.1;
    double discountedPrice = fruit.price - discount;
    print('Name: ${fruit.name}, Color: ${fruit.color}, Price: \$${discountedPrice.toStringAsFixed(2)}');
  }
}
