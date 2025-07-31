abstract class Role
{
  
  void displayRole();
}
class Person implements Role {
  String? name;
  int? age;
  String? address;
  Person(this.name, this.age, this.address);
  String? get getName => name;
  int? get getAge => age;
  String? get getAddress => address;
  @override
  void displayRole() {
    print("Role: Person");
  }
}
class Student extends Person {
  String studentId;
  List<double> score;
  double avarage_score;
  Student(
    String? name,
    int? age,
    String? address,
    this.studentId,
    this.score,
    this.avarage_score
  ) : super(name, age, address);
  @override
  void displayRole() {
    print("Role: Student");
  }
  void avarScore()
  {
    double s=0;
    for(int i =0;i<3;i++ )
    {
      s = s+ score[i];
    }
    print(s/3);
  }
}
class Teacher extends Person {
  List<String> course;
  Teacher(
    String? name,
    int? age,
    String? address,
    this.course
  ) : super(name, age, address);
  @override
  void displayRole() {
    print("Role: Teacher");
  }
  void displayCourses()
  {
    for(var s in course)
    {
      print("-$s");
    }
  }
}
main()
{
    Student student = Student(
      "John Deo",
      20,
      "123 Main St",
      "S123",
    [90,85,82],
    89.0
    );
    Teacher teacher = Teacher(
      "Mrs. Smith",
      35,
      "456 Oak St",
      ["Math","English","Bangle"]

    );

    print("Student Information:");
    student.displayRole();
    print("Name: ${student.name}");
    print("Age: ${student.age}");
    print("Address: ${student.address}");
    print("Average Score: ${student.avarage_score}\n");

    print("\nTeacher Information:");
    teacher.displayRole();
    print("Name: ${teacher.name}");
    print("Age: ${teacher.age}");
    print("Address: ${teacher.address}");
    teacher.displayCourses();
}