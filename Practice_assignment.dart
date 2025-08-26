abstract class animal{
  String ? _name;
  animal(this._name);
  makeSound();
  void getName(String s)
  {
    _name = s;
  }
}

 class Lion extends animal{
  int ? maneSize;
  Lion(String ? name,this.maneSize):super(name);
  @override
  makeSound() {
    print("AAAAA");
    print(maneSize);
  }
  
 }
  class Elephant extends animal{
    int ? trunkLength;
  Elephant(String ? name, this.trunkLength):super(name);
  @override
  makeSound() {
    print("BBBBB");
    print("$trunkLength");
  }
  
 }
  class Parrot extends animal{
    int ? vocabolarySize;
  Parrot(String ? name,this.vocabolarySize):super(name);
  @override
  makeSound() {
    print("CCCCC");
    print(vocabolarySize);
  }
  
 }

 void main() {
  Lion lion = Lion("Lion",22);
  Elephant elephant = Elephant("Elephant",23);
  Parrot parrot = Parrot("Parrot",18);
  List<dynamic> l = [];
  l.addAll([lion,elephant,parrot]);
  for(int i=0;i<l.length;i++)
  {
      l[i].makeSound();
  }
}