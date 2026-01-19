void main() {
  // Maps - Dictionaries in python (Key/Value pairs)
  var toppings =  {"John": "Pepperoni", "Mary": "Cheese"};
  print(toppings);
  print(toppings["John"]);

  // Show Values 
  print(toppings.values);

  // Show Keys
  print(toppings.keys);

  // Show Length
  print(toppings.length);

  // Add something
  toppings["Tim"] = "Sausage";
  print(toppings);

  // Add many things
  toppings.addAll({"Tina": "Bacon", "Steve": "Supreme"});
  print(toppings);

  // Remove something 
  toppings.remove("Steve");
  print(toppings);

  // remove everything 
  toppings.clear();
  print(toppings);
}