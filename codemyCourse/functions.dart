void main() {
  // Functions 
  myFunc(){
    return "Hello Functions!";
  }
  var thing = myFunc();
  print(thing);


  myFunc2(String name){
    return "Hello $name";
  }

  var thing2 = myFunc2("John"); 
  print(thing2);

  // IMPORTANT: this does NOT create two string parameters; name1 is a String, but name2 is a dynamic parameter.
  myFunc3(String name1, name2){ 
    return "Hello $name1 and $name2";
  }

  var thing3 = myFunc3("John", "Bob");
  print(thing3);

  // You can make a parameter optional by wrapping it in brackets:
  myFunc4(String name1, [name2]){
    return "Hello $name1 and $name2";
  }

  var thing4 = myFunc4("John");
  print(thing4); // Will print: Hello John and null

  // Defaults, as well as named parameters. Named parameters are optional, and you specify arguments using paramName: value
  myFunc5(String name1, {name2="Friends"}){
    return "Hello $name1 and $name2";    
  }

  var thing5 = myFunc5("John"); 
  print(thing5);

  var thing6 = myFunc5("John", name2: "Bob");
  print(thing6);
}