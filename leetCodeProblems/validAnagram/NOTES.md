[Source](https://leetcode.com/problems/valid-anagram/)

Problem description: Given two strings `s` and `t`, return `true` if `t` is an anagram of `s`, and false other wise. 

An anagram is a word or phrase created by rearranging the letters in an original phrase. 

Thus, if one string can be an anagram of another, that means that both strings must contain some variation of the exact the characters. 

There are no numbers allowed here; only lowercase English letters. 

First thing that comes to mind is creating a dictionary / map for both strings, then comparing the key / value pairs of both dictionaries to determine if one can be an anagram of another. 

However, this requires a lot of storage and would be O(n + n) ~ O(n). Maybe we can optimize. 

Let's watch a [Neetcode vid](https://www.youtube.com/watch?v=9UtInBqnCgA)

Aaandd ok, the very first solution that's given is exactly what I was referring to earlier; using two hashmaps, one for each string, and then ensuring that the two maps are the exact same. Let's just try implementing this:

```pseudocode

var tMap = {}
var sMap = {}

for(var char in s){
	sMap[char] += 1
}

for(var char in t){
	tMap[char] += 1
}

if(sMap.values == tMap.values && sMap.keys == tMap.keys){
	return true
} else {
	return false
}
```

When trying to implement this into dart, there are multiple Dart specific errors that I ran into: 


Attempting to do this:
`for(var char in s)` will result in an error: this is becuase a `for-in` loop in dart requires the variable that is being iterating upon to be an **iterable**, which Strings in Dart are not; they are in the **UTF-16** format. 

Thus, the correct way to iterate upon strings in dart is like so:
```dart
for (int i = 0; i < s.length; i++) {
  var char = s[i];
}
``` 

Additionally, the map logic you implemented will throw an error, because we're not initializing map values before incrementing; `sMap[s[i]] += 1` will throw an error every time. 

To get around this, we can initialize the count with a Boolean statement included: `sMap[s[i]] = (sMap[s[i] ?? 0) + 1`

The `x ?? y` operator will use `x` if `x` is not null, but if it is, it will use `y`.  


Finally, `Map.keys` and `Map.values` cannot be compared with the `==` operator; this is because `keys` and `values` return **iterables**, and the `==` operator checks reference equality, not content. 


Couple other caveats: 
- We only need one map, and then subtract from a key every time the same key is found in t. 
- We should include an edge case that will catch if `t` and `s` are different lengths; these cannot be anagrams. 

Final Solution:
```Dart
class Solution {
  bool isAnagram(String s, String t) {
    if (s.length != t.length) return false;

    final Map<String, int> count = {}; 

    for(int i = 0; i < s.length; i++){
        count[s[i]] = (count[s[i]] ?? 0) + 1;
        count[t[i]] = (count[t[i]] ?? 0) - 1;
    }

    for(final value in count.values){
        if (value != 0) return false;
    }

    return true;
  }
}
```