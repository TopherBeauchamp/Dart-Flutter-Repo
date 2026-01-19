[Link](https://leetcode.com/problems/find-the-index-of-the-first-occurrence-in-a-string/description/)

The problem statement is as follows:
Given two strings `needle` and `haystack`, return the index of the first occurrence of `needle` in `haystack`, or `-1` if `needle` is not part of `haystack`.

**Input:** haystack = "sadbutsad", needle = "sad"
**Output:** 0
**Explanation:** "sad" occurs at index 0 and 6.
The first occurrence is at index 0, so we return 0.

What kind of a problem is this?
**It's a string matching / substring search problem**

This is fairly obvious: the problem description doesn't leave much room for interpretation. 

Let's watch [a video](https://www.youtube.com/watch?v=xZ4AfXHQ1VQ) regarding the two pointer technique that we can use in order to solve these substring problems: 

- When we see a problem mentioning substrings or subarrays, we want to reach for two pointer. 

- Pointer L and pointer R will start off at the same position. Then, the invariant condition that will follow will be put in place, while pointer R moves forward. If the condition is violated, then L will be moved in a certain way. 
- In the problem we're trying to solve above, the invariant condition will be that the substring created between L and R  in the `haystack` array matches up with the string given in the `needle` parameter. 

This video goes over the solution for the [[Longest Substring without Repeating Characters]] question that i went over with John and Nihar. Let's go over it again! 

Ok, now that we finished that, let's implement logic for our original problem:

We'll have one pointer be the one that iterates over the haystack: `i` 
- `i` will iterate from `0` to `len(haystack) - len(needle)`

And one that iterates over the needle: `j`
- `j` will iterate over the characters of needle and reset to 0 if a break is found

Pseudocode:

```
i, j = 0 
while (i < haystack.length - needle.length){
	while (haystack[i + j] == needle[j]){
		j++
		if(j == needle.length -1){
			return i
		}
	}
	j = 0
	i++
}
return -1
```

Although this pseudocode mostly works, there is one fatal flaw:

if both haystack and needle are one character long, such as `haystack = a` and `needle = a`, then the first while loop will never run, as the condition will always amount to `0 < 1-1`

Thus, to catch this edge case, we can put a `if haystack == needle` at the front 

Another edge case that I fail to catch is this one:

`haystack = "abc"`
`needle = "c"` 

Because `i` cannot be greater than `3 -1 = 2`, thus the max character it can reach is `b` in the haystack string. 

Figured it out; just add a `+1` to the initial while loop!


Final Code in Dart:
```dart
class Solution {
  int strStr(String haystack, String needle) {
    if(haystack == needle){
        return 0;
    }
    int j = 0;
    int i = 0;

    while (i < haystack.length - needle.length +1){
        while (haystack[i + j] == needle[j]){
            if(j == needle.length -1){ 
                return i;
            }
            j += 1;
        }
        j = 0;
        i +=1;
    }
    return -1;
  }
}
```