void main() { 
  // Variables

  // Strings
  var name = "John";
  String name2 = "John";

  // Integer 
  var x = 41; 
  int x2 = 41;

  // Dynamic
  dynamic firstName = "Tim"; // Not used very often

  // Const and Final
  const String fullName = "John Elder"; // If you know what this var will be at compile time, use const 
  final String nickName = "J"; // If you know what this var will be at runtime, use final

  // Declaring and not using
  var myName; // print(myName) will print Null

  print(myName);
}