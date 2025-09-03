import 'dart:io';

main(){
    int n= int.parse(stdin.readLineSync()!);
    Set<int> a1 = {};
    Set<int> a2 = {};
    for(int i=1;i<=n;i++){
        int y = int.parse(stdin.readLineSync()!);
        a1.add(y);
    }
    for(int i=1;i<=n;i++){
        int y = int.parse(stdin.readLineSync()!);
        a2.add(y);
    }

    Set<int> Union = a1.union(a2);
    Set <int> Intersection = a1.intersection(a2);
    print('Union of the sets\n');
    for(var a in Union)
    {
        print(a);
    }
    print('Intersection of the Sets\n');
    for(var a in Intersection)
    {
        print(a);
    }
    
}