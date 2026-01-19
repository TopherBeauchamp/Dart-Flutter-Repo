void main() {
  // Lists  (same as an array in Python)
  var myList = [1,2,3];
  print(myList); // Will print entire list
  print(myList[0]); // Will print first element in list 

  // Change an item
  myList[0] = 41; 
  print(myList);

  // Create An Empty List
  var emptyList = [];  
  print(emptyList);

  // Add to empty List
  emptyList.add(41);
  print(emptyList); 

  // Add multiple to empty list
  emptyList.addAll([1,2,3]);
  print(emptyList);

  // Insert at specific position (position, item)
  myList.insert(3, 900); 
  print(myList);

  // Insert many at a position  
  myList.insertAll(1, [99, 98, 97]); 
  print(myList);

  // Mixed Lists 
  var mixedList = [1,2,3, "John", "Bob"];
  print(mixedList);

  // Remove from Lists
  mixedList.remove("John");
  print(mixedList);

  //  Remove from specific location
  mixedList.removeAt(1); 
  print(mixedList);

}