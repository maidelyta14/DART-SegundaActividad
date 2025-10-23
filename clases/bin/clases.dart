void main(){
final person1 = Person("Alice", 30);
person1.greet();
}

class Person{
  String name;
  int age;

  //Constructor

  Person(this.name, this.age);

  void greet(){
  print("Hello, my name is $name and I am $age years old.");
}
}


