const API_BASE = '/api';
const firebaseConfig = {
  apiKey: "AIzaSyB1vd4nvMw02xyUjfWptV0tD8JHk8jc7gQ",
  authDomain: "dsa-tracker-25343.firebaseapp.com",
  projectId: "dsa-tracker-25343",
  storageBucket: "dsa-tracker-25343.firebasestorage.app",
  messagingSenderId: "128414727829",
  appId: "1:128414727829:web:33fcd7cf17dbb0c418259c"
};

firebase.initializeApp(firebaseConfig);
const auth = firebase.auth();
let currentUser = null;

function setDataStatus(message) {
  const statusEl = document.getElementById('dataStatus');
  if (statusEl) statusEl.textContent = message || '';
}

// Used only if the backend isn't running yet, so you can preview the UI immediately.
const DEMO_DATA = [
  {
    id: 3, name: 'Solve Problems on Arrays [Easy -> Medium -> Hard]', solved: 29, total: 40,
    subtopics: [
      { id: 201,
    name: "Easy Problems",
    solved: 14,
    total: 14,
    linkedQuestions: [],
    problems: [
      { id: 601, title: "Largest Element in an Array", difficulty: "Easy", practice_url: "https://leetcode.com/problems/largest-number-at-least-twice-of-others/", completed: true, linkedQuestions: [] },
      { id: 602, title: "Second Largest Element", difficulty: "Easy", practice_url: "#", completed: true, linkedQuestions: [] },
      { id: 603, title: "Check if Array is Sorted", difficulty: "Easy", practice_url: "#", completed: true, linkedQuestions: [] },
      { id: 604, title: "Remove Duplicates from Sorted Array", difficulty: "Easy", practice_url: "https://leetcode.com/problems/remove-duplicates-from-sorted-array/", completed: true, linkedQuestions: [] },
      { id: 605, title: "Left Rotate Array by One", difficulty: "Easy", practice_url: "#", completed: true, linkedQuestions: [] },
      { id: 606, title: "Left Rotate Array by D Places", difficulty: "Easy", practice_url: "#", completed: true, linkedQuestions: [] },
      { id: 607, title: "Move Zeroes", difficulty: "Easy", practice_url: "https://leetcode.com/problems/move-zeroes/", completed: true, linkedQuestions: [] },
      { id: 608, title: "Linear Search", difficulty: "Easy", practice_url: "#", completed: true, linkedQuestions: [] },
      { id: 609, title: "Union of Two Sorted Arrays", difficulty: "Easy", practice_url: "#", completed: true, linkedQuestions: [] },
      { id: 610, title: "Missing Number", difficulty: "Easy", practice_url: "https://leetcode.com/problems/missing-number/", completed: true, linkedQuestions: [] },
      { id: 611, title: "Maximum Consecutive Ones", difficulty: "Easy", practice_url: "https://leetcode.com/problems/max-consecutive-ones/", completed: true, linkedQuestions: [] },
      { id: 612, title: "Single Number", difficulty: "Easy", practice_url: "https://leetcode.com/problems/single-number/", completed: true, linkedQuestions: [] },
      { id: 613, title: "Longest Subarray with Given Sum", difficulty: "Easy", practice_url: "#", completed: true, linkedQuestions: [] },
      { id: 614, title: "Two Sum", difficulty: "Easy", practice_url: "https://leetcode.com/problems/two-sum/", completed: true, linkedQuestions: [] }
    ]
  },
 {
    id: 202,
    name: "Medium Problems",
    solved: 12,
    total: 14,
    linkedQuestions: [],
    problems: [
      {
        id: 615,
        title: "Sort an array of 0s, 1s and 2s",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/sort-colors/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 616,
        title: "Majority Element (> n/2 times)",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/majority-element/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 617,
        title: "Kadane's Algorithm",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/maximum-subarray/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 618,
        title: "Best Time to Buy and Sell Stock",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/best-time-to-buy-and-sell-stock/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 619,
        title: "Rearrange Array Elements by Sign",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/rearrange-array-elements-by-sign/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 620,
        title: "Next Permutation",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/next-permutation/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 621,
        title: "Leaders in an Array",
        difficulty: "Medium",
        practice_url: "https://practice.geeksforgeeks.org/problems/leaders-in-an-array-1587115620/1",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 622,
        title: "Longest Consecutive Sequence",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/longest-consecutive-sequence/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 623,
        title: "Set Matrix Zeroes",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/set-matrix-zeroes/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 624,
        title: "Rotate Matrix by 90 Degrees",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/rotate-image/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 625,
        title: "Spiral Matrix",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/spiral-matrix/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 626,
        title: "Count Subarrays with Given Sum",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/subarray-sum-equals-k/",
        completed: true,
        linkedQuestions: [
          {
            id: 9101,
            problem_id: 626,
            title: "Binary Subarrays With Sum",
            url: "https://leetcode.com/problems/binary-subarrays-with-sum/",
            source_platform: "LeetCode",
            note: "Same prefix-sum + hashmap pattern"
          },
          {
            id: 9102,
            problem_id: 626,
            title: "Continuous Subarray Sum",
            url: "https://leetcode.com/problems/continuous-subarray-sum/",
            source_platform: "LeetCode",
            note: "Prefix-sum based follow-up"
          }
        ]
      },
      {
        id: 627,
        title: "Pascal's Triangle",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/pascals-triangle/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 628,
        title: "Majority Element II (> n/3 times)",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/majority-element-ii/",
        completed: false,
        linkedQuestions: []
      }
    ]
},
  {
    id: 203,
    name: "Hard Problems",
    solved: 3,
    total: 12,
    linkedQuestions: [],
    problems: [
      {
        id: 629,
        title: "3 Sum",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/3sum/",
        completed: true,
        linkedQuestions: [
          {
            id: 9201,
            problem_id: 629,
            title: "3Sum Closest",
            url: "https://leetcode.com/problems/3sum-closest/",
            source_platform: "LeetCode",
            note: "Two pointers variation of 3Sum"
          }
        ]
      },
      {
        id: 630,
        title: "4 Sum",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/4sum/",
        completed: true,
        linkedQuestions: [
          {
            id: 9202,
            problem_id: 630,
            title: "4Sum II",
            url: "https://leetcode.com/problems/4sum-ii/",
            source_platform: "LeetCode",
            note: "HashMap based follow-up"
          }
        ]
      },
      {
        id: 631,
        title: "Largest Subarray with Sum 0",
        difficulty: "Hard",
        practice_url: "https://practice.geeksforgeeks.org/problems/largest-subarray-with-0-sum/1",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 632,
        title: "Count Subarrays with XOR K",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/count-number-subarrays-given-xor/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 633,
        title: "Merge Overlapping Intervals",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/merge-intervals/",
        completed: false,
        linkedQuestions: [
          {
            id: 9203,
            problem_id: 633,
            title: "Insert Interval",
            url: "https://leetcode.com/problems/insert-interval/",
            source_platform: "LeetCode",
            note: "Classic follow-up"
          },
          {
            id: 9204,
            problem_id: 633,
            title: "Non-overlapping Intervals",
            url: "https://leetcode.com/problems/non-overlapping-intervals/",
            source_platform: "LeetCode",
            note: "Greedy interval problem"
          }
        ]
      },
      {
        id: 634,
        title: "Merge Two Sorted Arrays Without Extra Space",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/merge-sorted-array/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 635,
        title: "Find the Repeating and Missing Number",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/set-mismatch/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 636,
        title: "Count Inversions",
        difficulty: "Hard",
        practice_url: "https://practice.geeksforgeeks.org/problems/inversion-of-array-1587115620/1",
        completed: false,
        linkedQuestions: [
          {
            id: 9205,
            problem_id: 636,
            title: "Reverse Pairs",
            url: "https://leetcode.com/problems/reverse-pairs/",
            source_platform: "LeetCode",
            note: "Merge Sort based variation"
          }
        ]
      },
      {
        id: 637,
        title: "Reverse Pairs",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/reverse-pairs/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 638,
        title: "Maximum Product Subarray",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/maximum-product-subarray/",
        completed:false,
        linkedQuestions: []
      },
      {
        id: 639,
        title: "Count Reverse Pairs Using Merge Sort",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/reverse-pairs/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 640,
        title: "Median of Two Sorted Arrays",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/median-of-two-sorted-arrays/",
        completed: false,
        linkedQuestions: [
          {
            id: 9206,
            problem_id: 640,
            title: "K-th Element of Two Sorted Arrays",
            url: "https://practice.geeksforgeeks.org/problems/k-th-element-of-two-sorted-array1317/1",
            source_platform: "GeeksforGeeks",
            note: "Binary Search extension"
          }
        ]
      }
    ]
}
]
    
  },
  {
    id: 4, name: 'Binary Search [1D, 2D Arrays, Search Space]', solved: 15, total: 32,
    subtopics: [
      {
    id: 204,
    name: "BS on 1D Arrays",
    solved: 13,
    total: 13,
    linkedQuestions: [],
    problems: [
      {
        id: 701,
        title: "Search X in Sorted Array",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/binary-search/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 702,
        title: "Lower Bound",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/implement-lower-bound/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 703,
        title: "Upper Bound",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/implement-upper-bound/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 704,
        title: "Search Insert Position",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/search-insert-position/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 705,
        title: "Floor and Ceil in Sorted Array",
        difficulty: "Easy",
        practice_url: "https://practice.geeksforgeeks.org/problems/ceil-the-floor2802/1",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 706,
        title: "First and Last Occurrence of an Element",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/find-first-and-last-position-of-element-in-sorted-array/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 707,
        title: "Count Occurrences in a Sorted Array",
        difficulty: "Easy",
        practice_url: "https://practice.geeksforgeeks.org/problems/number-of-occurrence2259/1",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 708,
        title: "Search in Rotated Sorted Array I",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/search-in-rotated-sorted-array/",
        completed: true,
        linkedQuestions: [
          {
            id: 9301,
            problem_id: 708,
            title: "Search in Rotated Sorted Array II",
            url: "https://leetcode.com/problems/search-in-rotated-sorted-array-ii/",
            source_platform: "LeetCode",
            note: "Duplicate elements variation"
          }
        ]
      },
      {
        id: 709,
        title: "Search in Rotated Sorted Array II",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/search-in-rotated-sorted-array-ii/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 710,
        title: "Find Minimum in Rotated Sorted Array",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/find-minimum-in-rotated-sorted-array/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 711,
        title: "Find Out How Many Times the Array is Rotated",
        difficulty: "Easy",
        practice_url: "https://practice.geeksforgeeks.org/problems/rotation4723/1",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 712,
        title: "Single Element in a Sorted Array",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/single-element-in-a-sorted-array/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 713,
        title: "Find Peak Element",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/find-peak-element/",
        completed: true,
        linkedQuestions: [
          {
            id: 9302,
            problem_id: 713,
            title: "Peak Index in a Mountain Array",
            url: "https://leetcode.com/problems/peak-index-in-a-mountain-array/",
            source_platform: "LeetCode",
            note: "Binary Search variation"
          },
          {
            id: 9303,
            problem_id: 713,
            title: "Find Peak Element II",
            url: "https://leetcode.com/problems/find-a-peak-element-ii/",
            source_platform: "LeetCode",
            note: "2D Peak Element"
          }
        ]
      }
    ]
},{
    id: 205,
    name: "BS on Answers",
    solved: 2,
    total: 14,
    linkedQuestions: [],
    problems: [
      {
        id: 714,
        title: "Find Square Root of a Number",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/sqrtx/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 715,
        title: "Find Nth Root of a Number",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/nth-root-of-a-number-using-binary-search/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 716,
        title: "Koko Eating Bananas",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/koko-eating-bananas/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 717,
        title: "Minimum Days to Make M Bouquets",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/minimum-number-of-days-to-make-m-bouquets/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 718,
        title: "Find the Smallest Divisor Given a Threshold",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/find-the-smallest-divisor-given-a-threshold/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 719,
        title: "Capacity to Ship Packages Within D Days",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/capacity-to-ship-packages-within-d-days/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 720,
        title: "Kth Missing Positive Number",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/kth-missing-positive-number/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 721,
        title: "Aggressive Cows",
        difficulty: "Hard",
        practice_url: "https://practice.geeksforgeeks.org/problems/aggressive-cows/1",
        completed: false,
        linkedQuestions: [
          {
            id: 9401,
            problem_id: 721,
            title: "Magnetic Force Between Two Balls",
            url: "https://leetcode.com/problems/magnetic-force-between-two-balls/",
            source_platform: "LeetCode",
            note: "Same binary search on answer pattern"
          }
        ]
      },
      {
        id: 722,
        title: "Book Allocation Problem",
        difficulty: "Hard",
        practice_url: "https://practice.geeksforgeeks.org/problems/allocate-minimum-number-of-pages0937/1",
        completed: false,
        linkedQuestions: [
          {
            id: 9402,
            problem_id: 722,
            title: "Split Array Largest Sum",
            url: "https://leetcode.com/problems/split-array-largest-sum/",
            source_platform: "LeetCode",
            note: "Same allocation pattern"
          }
        ]
      },
      {
        id: 723,
        title: "Split Array - Largest Sum",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/split-array-largest-sum/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 724,
        title: "Painter's Partition Problem",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/painters-partition-problem/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 725,
        title: "Minimize Max Distance to Gas Station",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/minimize-the-maximum-distance-between-adjacent-points-after-adding-k-points-anywhere-in-between/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 726,
        title: "Median of Two Sorted Arrays",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/median-of-two-sorted-arrays/",
        completed: false,
        linkedQuestions: [
          {
            id: 9403,
            problem_id: 726,
            title: "Median of Two Sorted Arrays (Hard Follow-up)",
            url: "https://leetcode.com/problems/median-of-two-sorted-arrays/",
            source_platform: "LeetCode",
            note: "Classic Binary Search problem"
          }
        ]
      },
      {
        id: 727,
        title: "Kth Element of Two Sorted Arrays",
        difficulty: "Medium",
        practice_url: "https://practice.geeksforgeeks.org/problems/k-th-element-of-two-sorted-array1317/1",
        completed: false,
        linkedQuestions: []
      }
    ]
},{
    id: 206,
    name: "BS on 2D Arrays",
    solved: 0,
    total: 5,
    linkedQuestions: [],
    problems: [
      {
        id: 728,
        title: "Find Row with Maximum 1's",
        difficulty: "Easy",
        practice_url: "https://practice.geeksforgeeks.org/problems/row-with-max-1s0023/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 729,
        title: "Search in a 2D Matrix",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/search-a-2d-matrix/",
        completed: false,
        linkedQuestions: [
          {
            id: 9501,
            problem_id: 729,
            title: "Search a 2D Matrix (Binary Search Pattern)",
            url: "https://leetcode.com/problems/search-a-2d-matrix/",
            source_platform: "LeetCode",
            note: "Treat the matrix as a sorted 1D array."
          }
        ]
      },
      {
        id: 730,
        title: "Search in a 2D Matrix II",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/search-a-2d-matrix-ii/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 731,
        title: "Find Peak Element II",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/find-a-peak-element-ii/",
        completed: false,
        linkedQuestions: [
          {
            id: 9502,
            problem_id: 731,
            title: "Find Peak Element",
            url: "https://leetcode.com/problems/find-peak-element/",
            source_platform: "LeetCode",
            note: "1D version of the same concept."
          }
        ]
      },
      {
        id: 732,
        title: "Median in a Row-wise Sorted Matrix",
        difficulty: "Hard",
        practice_url: "https://practice.geeksforgeeks.org/problems/median-in-a-row-wise-sorted-matrix1527/1",
        completed: false,
        linkedQuestions: [
          {
            id: 9503,
            problem_id: 732,
            title: "Matrix Median",
            url: "https://www.geeksforgeeks.org/find-median-row-wise-sorted-matrix/",
            source_platform: "GeeksforGeeks",
            note: "Binary Search on answer over matrix values."
          }
        ]
      }
    ]
}
    ]
  },
  {
    id: 5, name: 'Strings [Basic and Medium]', solved: 7, total: 15,
    subtopics: [
      {
    id: 207,
    name: "Basic and Easy String Problems",
    solved: 7,
    total: 7,
    linkedQuestions: [],
    problems: [
      {
        id: 801,
        title: "Remove Outermost Parentheses",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/remove-outermost-parentheses/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 802,
        title: "Reverse Words in a String / Palindrome Check",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/reverse-words-in-a-string/",
        completed: true,
        linkedQuestions: [
          {
            id: 9601,
            problem_id: 802,
            title: "Valid Palindrome",
            url: "https://leetcode.com/problems/valid-palindrome/",
            source_platform: "LeetCode",
            note: "Two pointer palindrome problem"
          }
        ]
      },
      {
        id: 803,
        title: "Largest Odd Number in a String",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/largest-odd-number-in-string/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 804,
        title: "Longest Common Prefix",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/longest-common-prefix/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 805,
        title: "Isomorphic Strings",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/isomorphic-strings/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 806,
        title: "Rotate String",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/rotate-string/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 807,
        title: "Valid Anagram",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/valid-anagram/",
        completed: true,
        linkedQuestions: [
          {
            id: 9602,
            problem_id: 807,
            title: "Group Anagrams",
            url: "https://leetcode.com/problems/group-anagrams/",
            source_platform: "LeetCode",
            note: "Extension of anagram concept"
          }
        ]
      }
    ]
},{
    id: 208,
    name: "Medium String Problems",
    solved: 0,
    total: 8,
    linkedQuestions: [],
    problems: [
      {
        id: 808,
        title: "Sort Characters By Frequency",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/sort-characters-by-frequency/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 809,
        title: "Maximum Nesting Depth of Parentheses",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/maximum-nesting-depth-of-the-parentheses/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 810,
        title: "Roman to Integer",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/roman-to-integer/",
        completed: false,
        linkedQuestions: [
          {
            id: 9603,
            problem_id: 810,
            title: "Integer to Roman",
            url: "https://leetcode.com/problems/integer-to-roman/",
            source_platform: "LeetCode",
            note: "Reverse conversion problem"
          }
        ]
      },
      {
        id: 811,
        title: "String to Integer (atoi)",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/string-to-integer-atoi/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 812,
        title: "Count Number of Substrings",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/count-substrings-that-differ-by-one-character/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 813,
        title: "Longest Palindromic Substring",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/longest-palindromic-substring/",
        completed: false,
        linkedQuestions: [
          {
            id: 9604,
            problem_id: 813,
            title: "Palindromic Substrings",
            url: "https://leetcode.com/problems/palindromic-substrings/",
            source_platform: "LeetCode",
            note: "Expand-around-center variation"
          }
        ]
      },
      {
        id: 814,
        title: "Sum of Beauty of All Substrings",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/sum-of-beauty-of-all-substrings/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 815,
        title: "Reverse Every Word in a String",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/reverse-words-in-a-string-iii/",
        completed: false,
        linkedQuestions: []
      }
    ]
}
    ]
  },
  {
    id: 6, name: 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]', solved: 19, total: 31,
    subtopics: [
      {
    id: 209,
    name: "Learn 1D LinkedList",
    solved: 5,
    total: 5,
    linkedQuestions: [],
    problems: [
      {
        id: 901,
        title: "Introduction to Singly Linked List",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/linked-list-set-1-introduction/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 902,
        title: "Insertion at the Head of Linked List",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/insert-a-node-at-front-beginning-of-a-linked-list/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 903,
        title: "Deletion of the Head of Linked List",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/remove-first-node-of-the-linked-list/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 904,
        title: "Find the Length of the Linked List",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/find-length-of-a-linked-list-iterative-and-recursive/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 905,
        title: "Search in Linked List",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/linked-list-cycle/",
        completed: true,
        linkedQuestions: [
          {
            id: 9801,
            problem_id: 905,
            title: "Search in Linked List (GFG)",
            url: "https://practice.geeksforgeeks.org/problems/search-in-linked-list-1664434326/1",
            source_platform: "GeeksforGeeks",
            note: "Basic traversal/search implementation"
          }
        ]
      }
    ]
},
{
    id: 210,
    name: "Learn Doubly LinkedList",
    solved: 4,
    total: 4,
    linkedQuestions: [],
    problems: [
      {
        id: 906,
        title: "Introduction to Doubly Linked List",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/doubly-linked-list/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 907,
        title: "Insert Node Before Head in Doubly Linked List",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/insert-a-node-at-front-beginning-of-a-doubly-linked-list/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 908,
        title: "Delete Head of Doubly Linked List",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/delete-a-node-in-a-doubly-linked-list/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 909,
        title: "Reverse a Doubly Linked List",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/reverse-linked-list/",
        completed: true,
        linkedQuestions: [
          {
            id: 9802,
            problem_id: 909,
            title: "Reverse Linked List II",
            url: "https://leetcode.com/problems/reverse-linked-list-ii/",
            source_platform: "LeetCode",
            note: "Reverse only a portion of the linked list."
          }
        ]
      }
    ]
},
{
    id: 211,
    name: "Medium Problems of LL",
    solved: 10,
    total: 15,
    linkedQuestions: [],
    problems: [
      {
        id: 910,
        title: "Middle of a Linked List (Tortoise-Hare Method)",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/middle-of-the-linked-list/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 911,
        title: "Reverse a Linked List (Iterative)",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/reverse-linked-list/",
        completed: true,
        linkedQuestions: [
          {
            id: 9901,
            problem_id: 911,
            title: "Reverse Linked List II",
            url: "https://leetcode.com/problems/reverse-linked-list-ii/",
            source_platform: "LeetCode",
            note: "Reverse only a portion of the linked list."
          }
        ]
      },
      {
        id: 912,
        title: "Reverse a Linked List (Recursive)",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/reverse-linked-list/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 913,
        title: "Linked List Cycle",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/linked-list-cycle/",
        completed: true,
        linkedQuestions: [
          {
            id: 9902,
            problem_id: 913,
            title: "Linked List Cycle II",
            url: "https://leetcode.com/problems/linked-list-cycle-ii/",
            source_platform: "LeetCode",
            note: "Find the node where the cycle begins."
          }
        ]
      },
      {
        id: 914,
        title: "Find the Starting Point of Loop in LL",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/linked-list-cycle-ii/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 915,
        title: "Length of Loop in LL",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/find-length-of-loop-in-linked-list/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 916,
        title: "Palindrome Linked List",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/palindrome-linked-list/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 917,
        title: "Segregate Odd and Even Nodes in Linked List",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/odd-even-linked-list/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 918,
        title: "Remove Nth Node From End of List",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/remove-nth-node-from-end-of-list/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 919,
        title: "Delete the Middle Node of Linked List",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/delete-the-middle-node-of-a-linked-list/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 920,
        title: "Sort Linked List",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/sort-list/",
        completed: true,
        linkedQuestions: [
          {
            id: 9903,
            problem_id: 920,
            title: "Merge Two Sorted Lists",
            url: "https://leetcode.com/problems/merge-two-sorted-lists/",
            source_platform: "LeetCode",
            note: "Uses merge operation from Merge Sort."
          }
        ]
      },
      {
        id: 921,
        title: "Sort a Linked List of 0's, 1's and 2's",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/sort-a-linked-list-of-0s-1s-or-2s/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 922,
        title: "Intersection of Two Linked Lists",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/intersection-of-two-linked-lists/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 923,
        title: "Add One to a Number Represented by Linked List",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/add-1-number-represented-linked-list/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 924,
        title: "Add Two Numbers",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/add-two-numbers/",
        completed: true,
        linkedQuestions: [
          {
            id: 9904,
            problem_id: 924,
            title: "Add Two Numbers II",
            url: "https://leetcode.com/problems/add-two-numbers-ii/",
            source_platform: "LeetCode",
            note: "Digits stored in forward order."
          }
        ]
      }
    ]
},
{
    id: 212,
    name: "Medium Problems of DLL",
    solved: 0,
    total: 3,
    linkedQuestions: [],
    problems: [
      {
        id: 925,
        title: "Delete All Occurrences of a Key in Doubly Linked List",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/delete-all-occurrences-of-a-given-key-in-a-doubly-linked-list/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 926,
        title: "Find Pairs with Given Sum in Doubly Linked List",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/find-pairs-given-sum-doubly-linked-list/",
        completed: false,
        linkedQuestions: [
          {
            id: 9951,
            problem_id: 926,
            title: "Two Sum II - Input Array Is Sorted",
            url: "https://leetcode.com/problems/two-sum-ii-input-array-is-sorted/",
            source_platform: "LeetCode",
            note: "Uses the same two-pointer technique."
          }
        ]
      },
      {
        id: 927,
        title: "Remove Duplicates from Sorted Doubly Linked List",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/remove-duplicates-sorted-doubly-linked-list/",
        completed: false,
        linkedQuestions: []
      }
    ]
},
{
    id: 213,
    name: "Hard Problems of LL",
    solved: 0,
    total: 4,
    linkedQuestions: [],
    problems: [
      {
        id: 928,
        title: "Reverse Nodes in k-Group",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/reverse-nodes-in-k-group/",
        completed: false,
        linkedQuestions: [
          {
            id: 9961,
            problem_id: 928,
            title: "Swap Nodes in Pairs",
            url: "https://leetcode.com/problems/swap-nodes-in-pairs/",
            source_platform: "LeetCode",
            note: "Simpler k = 2 version of the same concept."
          }
        ]
      },
      {
        id: 929,
        title: "Rotate a Linked List",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/rotate-list/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 930,
        title: "Flatten a Linked List",
        difficulty: "Hard",
        practice_url: "https://practice.geeksforgeeks.org/problems/flattening-a-linked-list/1",
        completed: false,
        linkedQuestions: [
          {
            id: 9962,
            problem_id: 930,
            title: "Flatten a Multilevel Doubly Linked List",
            url: "https://leetcode.com/problems/flatten-a-multilevel-doubly-linked-list/",
            source_platform: "LeetCode",
            note: "Another popular flattening problem."
          }
        ]
      },
      {
        id: 931,
        title: "Copy List with Random Pointer",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/copy-list-with-random-pointer/",
        completed: false,
        linkedQuestions: [
          {
            id: 9963,
            problem_id: 931,
            title: "Clone a Linked List with Next and Random Pointer",
            url: "https://www.geeksforgeeks.org/clone-linked-list-next-random-pointer-o1-space/",
            source_platform: "GeeksforGeeks",
            note: "Same cloning technique with random pointers."
          }
        ]
      }
    ]
}
    ]
  },
  {
    id: 7, name: 'Recursion [PatternWise]', solved: 23, total: 25,
    subtopics: [
      {
    id: 214,
    name: "Get a Strong Hold",
    solved: 3,
    total: 5,
    linkedQuestions: [],
    problems: [
      {
        id: 932,
        title: "Recursive Implementation of atoi()",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/string-to-integer-atoi/",
        completed: true,
        linkedQuestions: [
          {
            id: 9971,
            problem_id: 932,
            title: "String to Integer (atoi)",
            url: "https://leetcode.com/problems/string-to-integer-atoi/",
            source_platform: "LeetCode",
            note: "Iterative version of the same problem."
          }
        ]
      },
      {
        id: 933,
        title: "Pow(x, n)",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/powx-n/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 934,
        title: "Count Good Numbers",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/count-good-numbers/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 935,
        title: "Sort a Stack Using Recursion",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/sort-a-stack-using-recursion/",
        completed: false,
        linkedQuestions: [
          {
            id: 9972,
            problem_id: 935,
            title: "Reverse a Stack Using Recursion",
            url: "https://www.geeksforgeeks.org/reverse-a-stack-using-recursion/",
            source_platform: "GeeksforGeeks",
            note: "Good prerequisite before sorting a stack."
          }
        ]
      },
      {
        id: 936,
        title: "Reverse a Stack",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/reverse-a-stack-using-recursion/",
        completed: false,
        linkedQuestions: []
      }
    ]
},
{
    id: 215,
    name: "Subsequences Pattern",
    solved: 12,
    total: 12,
    linkedQuestions: [],
    problems: [
      {
        id: 937,
        title: "Generate Binary Strings Without Consecutive 1s",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/generate-binary-strings-without-consecutive-1s/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 938,
        title: "Generate Parentheses",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/generate-parentheses/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 939,
        title: "Power Set",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/subsets/",
        completed: true,
        linkedQuestions: [
          {
            id: 9973,
            problem_id: 939,
            title: "Subsets",
            url: "https://leetcode.com/problems/subsets/",
            source_platform: "LeetCode",
            note: "Classic power set generation problem."
          }
        ]
      },
      {
        id: 940,
        title: "Learn All Patterns of Subsequences (Theory)",
        difficulty: "Easy",
        practice_url: "",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 941,
        title: "Count All Subsequences with Sum K",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/problems/perfect-sum-problem5633/1",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 942,
        title: "Check if There Exists a Subsequence with Sum K",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/problems/subset-sum-problem-1611555638/1",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 943,
        title: "Combination Sum",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/combination-sum/",
        completed: true,
        linkedQuestions: [
          {
            id: 9974,
            problem_id: 943,
            title: "Combination Sum II",
            url: "https://leetcode.com/problems/combination-sum-ii/",
            source_platform: "LeetCode",
            note: "Variant with duplicate candidates."
          }
        ]
      },
      {
        id: 944,
        title: "Combination Sum II",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/combination-sum-ii/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 945,
        title: "Subsets I",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/subsets/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 946,
        title: "Subsets II",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/subsets-ii/",
        completed: true,
        linkedQuestions: [
          {
            id: 9975,
            problem_id: 946,
            title: "Subsets",
            url: "https://leetcode.com/problems/subsets/",
            source_platform: "LeetCode",
            note: "Base version without duplicates."
          }
        ]
      },
      {
        id: 947,
        title: "Combination Sum III",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/combination-sum-iii/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 948,
        title: "Letter Combinations of a Phone Number",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/letter-combinations-of-a-phone-number/",
        completed: true,
        linkedQuestions: []
      }
    ]
},
{
    id: 216,
    name: "Trying out all Combos / Hard",
    solved: 8,
    total: 8,
    linkedQuestions: [],
    problems: [
      {
        id: 949,
        title: "Palindrome Partitioning",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/palindrome-partitioning/",
        completed: true,
        linkedQuestions: [
          {
            id: 9976,
            problem_id: 949,
            title: "Palindrome Partitioning II",
            url: "https://leetcode.com/problems/palindrome-partitioning-ii/",
            source_platform: "LeetCode",
            note: "DP variant of palindrome partitioning."
          }
        ]
      },
      {
        id: 950,
        title: "Word Search",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/word-search/",
        completed: true,
        linkedQuestions: [
          {
            id: 9977,
            problem_id: 950,
            title: "Word Search II",
            url: "https://leetcode.com/problems/word-search-ii/",
            source_platform: "LeetCode",
            note: "Trie + Backtracking variation."
          }
        ]
      },
      {
        id: 951,
        title: "N-Queens",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/n-queens/",
        completed: true,
        linkedQuestions: [
          {
            id: 9978,
            problem_id: 951,
            title: "N-Queens II",
            url: "https://leetcode.com/problems/n-queens-ii/",
            source_platform: "LeetCode",
            note: "Count total valid configurations."
          }
        ]
      },
      {
        id: 952,
        title: "Rat in a Maze",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/problems/rat-in-a-maze-problem/1",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 953,
        title: "Word Break",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/word-break/",
        completed: true,
        linkedQuestions: [
          {
            id: 9979,
            problem_id: 953,
            title: "Word Break II",
            url: "https://leetcode.com/problems/word-break-ii/",
            source_platform: "LeetCode",
            note: "Generate all valid sentence combinations."
          }
        ]
      },
      {
        id: 954,
        title: "M-Coloring Problem",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/problems/m-coloring-problem-1587115620/1",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 955,
        title: "Sudoku Solver",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/sudoku-solver/",
        completed: true,
        linkedQuestions: [
          {
            id: 9980,
            problem_id: 955,
            title: "Valid Sudoku",
            url: "https://leetcode.com/problems/valid-sudoku/",
            source_platform: "LeetCode",
            note: "Validation problem before solving."
          }
        ]
      },
      {
        id: 956,
        title: "Expression Add Operators",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/expression-add-operators/",
        completed: true,
        linkedQuestions: []
      }
    ]
}
    ]
  },
  {
    id: 8, name: 'Bit Manipulation [Concepts & Problems]', solved: 0, total: 18,
    subtopics: [
     {
    id: 217,
    name: "Learn Bit Manipulation",
    solved: 0,
    total: 8,
    linkedQuestions: [],
    problems: [
      {
        id: 957,
        title: "Introduction to Bits and Tricks",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/bitwise-operators-in-c-cpp/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 958,
        title: "Check if the i-th Bit is Set or Not",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/check-whether-k-th-bit-set-not/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 959,
        title: "Check if a Number is Odd or Not",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/check-if-a-number-is-odd-or-even-using-bitwise-operators/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 960,
        title: "Check if a Number is Power of 2 or Not",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/power-of-two/",
        completed: false,
        linkedQuestions: [
          {
            id: 9981,
            problem_id: 960,
            title: "Power of Four",
            url: "https://leetcode.com/problems/power-of-four/",
            source_platform: "LeetCode",
            note: "Extension of the Power of Two problem."
          }
        ]
      },
      {
        id: 961,
        title: "Count the Number of Set Bits",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/number-of-1-bits/",
        completed: false,
        linkedQuestions: [
          {
            id: 9982,
            problem_id: 961,
            title: "Counting Bits",
            url: "https://leetcode.com/problems/counting-bits/",
            source_platform: "LeetCode",
            note: "Compute set bits for all numbers from 0 to n."
          }
        ]
      },
      {
        id: 962,
        title: "Set/Unset the Rightmost Unset Bit",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/set-the-rightmost-unset-bit/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 963,
        title: "Swap Two Numbers",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/swap-two-numbers-without-using-temporary-variable/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 964,
        title: "Divide Two Numbers Without Multiplication and Division",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/divide-two-integers/",
        completed: false,
        linkedQuestions: []
      }
    ]
},
{
    id: 218,
    name: "Interview Problems",
    solved: 0,
    total: 5,
    linkedQuestions: [],
    problems: [
      {
        id: 965,
        title: "Minimum Bit Flips to Convert Number",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/minimum-bit-flips-to-convert-number/",
        completed: false,
        linkedQuestions: [
          {
            id: 9983,
            problem_id: 965,
            title: "Hamming Distance",
            url: "https://leetcode.com/problems/hamming-distance/",
            source_platform: "LeetCode",
            note: "Another application of XOR and bit counting."
          }
        ]
      },
      {
        id: 966,
        title: "Single Number - I",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/single-number/",
        completed: false,
        linkedQuestions: [
          {
            id: 9984,
            problem_id: 966,
            title: "Single Number II",
            url: "https://leetcode.com/problems/single-number-ii/",
            source_platform: "LeetCode",
            note: "Each element appears three times except one."
          }
        ]
      },
      {
        id: 967,
        title: "Power Set (Bit Manipulation)",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/power-set/",
        completed: false,
        linkedQuestions: [
          {
            id: 9985,
            problem_id: 967,
            title: "Subsets",
            url: "https://leetcode.com/problems/subsets/",
            source_platform: "LeetCode",
            note: "Generate all subsets using bit masking."
          }
        ]
      },
      {
        id: 968,
        title: "XOR of Numbers in a Given Range",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/calculate-xor-1-n/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 969,
        title: "Single Number - III",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/single-number-iii/",
        completed: false,
        linkedQuestions: [
          {
            id: 9986,
            problem_id: 969,
            title: "Single Number",
            url: "https://leetcode.com/problems/single-number/",
            source_platform: "LeetCode",
            note: "Simpler version with one unique element."
          }
        ]
      }
    ]
},
{
    id: 219,
    name: "Advanced Maths",
    solved: 0,
    total: 5,
    linkedQuestions: [],
    problems: [
      {
        id: 970,
        title: "Print Prime Factors of a Number",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/print-all-prime-factors-of-a-given-number/",
        completed: false,
        linkedQuestions: [
          {
            id: 9987,
            problem_id: 970,
            title: "Prime Factorization",
            url: "https://leetcode.com/problems/prime-factorization/",
            source_platform: "LeetCode",
            note: "Practice prime factor decomposition."
          }
        ]
      },
      {
        id: 971,
        title: "Divisors of a Number",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/find-all-factors-of-a-natural-number/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 972,
        title: "Count Primes in Range L to R",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/segmented-sieve/",
        completed: false,
        linkedQuestions: [
          {
            id: 9988,
            problem_id: 972,
            title: "Count Primes",
            url: "https://leetcode.com/problems/count-primes/",
            source_platform: "LeetCode",
            note: "Classic Sieve of Eratosthenes problem."
          }
        ]
      },
      {
        id: 973,
        title: "Prime Factorisation of a Number",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/prime-factorization-using-sieve-olog-n-multiple-queries/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 974,
        title: "Pow(x, n)",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/powx-n/",
        completed: false,
        linkedQuestions: [
          {
            id: 9989,
            problem_id: 974,
            title: "Super Pow",
            url: "https://leetcode.com/problems/super-pow/",
            source_platform: "LeetCode",
            note: "Modular exponentiation variant."
          }
        ]
      }
    ]
}
    ]
  },
  {
    id: 9, name: 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]', solved: 2, total: 30,
    subtopics: [
     {
    id: 220,
    name: "Learning",
    solved: 8,
    total: 8,
    linkedQuestions: [],
    problems: [
      {
        id: 975,
        title: "Implement Stack using Arrays",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/implement-stack-using-array/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 976,
        title: "Implement Queue using Arrays",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/array-implementation-of-queue-simple/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 977,
        title: "Implement Stack using Queue",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/implement-stack-using-queues/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 978,
        title: "Implement Queue using Stack",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/implement-queue-using-stacks/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 979,
        title: "Implement Stack using Linked List",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/implement-a-stack-using-singly-linked-list/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 980,
        title: "Implement Queue using Linked List",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/queue-linked-list-implementation/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 981,
        title: "Balanced Parentheses",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/valid-parentheses/",
        completed: true,
        linkedQuestions: [
          {
            id: 9990,
            problem_id: 981,
            title: "Longest Valid Parentheses",
            url: "https://leetcode.com/problems/longest-valid-parentheses/",
            source_platform: "LeetCode",
            note: "Advanced parentheses problem."
          }
        ]
      },
      {
        id: 982,
        title: "Implement Min Stack",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/min-stack/",
        completed: true,
        linkedQuestions: []
      }
    ]
},
{
    id: 221,
    name: "Prefix, Infix, Postfix Conversion Problems",
    solved: 6,
    total: 6,
    linkedQuestions: [],
    problems: [
      {
        id: 983,
        title: "Infix to Postfix Conversion",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/problems/infix-to-postfix-1587115620/1",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 984,
        title: "Prefix to Infix Conversion",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/prefix-to-infix-conversion/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 985,
        title: "Prefix to Postfix Conversion",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/prefix-postfix-conversion/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 986,
        title: "Postfix to Prefix Conversion",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/postfix-prefix-conversion/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 987,
        title: "Postfix to Infix Conversion",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/postfix-to-infix/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 988,
        title: "Infix to Prefix Conversion",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/infix-to-prefix-conversion-using-two-stacks/",
        completed: true,
        linkedQuestions: []
      }
    ]
},
{
    id: 222,
    name: "Monotonic Stack/Queue Problems [VV. Imp]",
    solved: 11,
    total: 11,
    linkedQuestions: [],
    problems: [
      {
        id: 989,
        title: "Next Greater Element",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/next-greater-element-i/",
        completed: true,
        linkedQuestions: [
          {
            id: 9991,
            problem_id: 989,
            title: "Daily Temperatures",
            url: "https://leetcode.com/problems/daily-temperatures/",
            source_platform: "LeetCode",
            note: "Classic monotonic stack application."
          }
        ]
      },
      {
        id: 990,
        title: "Next Greater Element II",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/next-greater-element-ii/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 991,
        title: "Next Smaller Element",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/problems/help-classmates--141631/1",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 992,
        title: "Number of Greater Elements to the Right",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/problems/greater-on-right-side4305/1",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 993,
        title: "Trapping Rainwater",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/trapping-rain-water/",
        completed: true,
        linkedQuestions: [
          {
            id: 9992,
            problem_id: 993,
            title: "Container With Most Water",
            url: "https://leetcode.com/problems/container-with-most-water/",
            source_platform: "LeetCode",
            note: "Another important two-pointer problem."
          }
        ]
      },
      {
        id: 994,
        title: "Sum of Subarray Minimums",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/sum-of-subarray-minimums/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 995,
        title: "Asteroid Collision",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/asteroid-collision/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 996,
        title: "Sum of Subarray Ranges",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/sum-of-subarray-ranges/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 997,
        title: "Remove K Digits",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/remove-k-digits/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 998,
        title: "Largest Rectangle in Histogram",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/largest-rectangle-in-histogram/",
        completed: true,
        linkedQuestions: [
          {
            id: 9993,
            problem_id: 998,
            title: "Maximal Rectangle",
            url: "https://leetcode.com/problems/maximal-rectangle/",
            source_platform: "LeetCode",
            note: "Extension of Largest Rectangle in Histogram."
          }
        ]
      },
      {
        id: 999,
        title: "Maximum Rectangles",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/maximal-rectangle/",
        completed: true,
        linkedQuestions: []
      }
    ]
},
{
    id: 223,
    name: "Implementation Problems",
    solved: 3,
    total: 5,
    linkedQuestions: [],
    problems: [
      {
        id: 1000,
        title: "Sliding Window Maximum",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/sliding-window-maximum/",
        completed: true,
        linkedQuestions: [
          {
            id: 9994,
            problem_id: 1000,
            title: "Sliding Window Median",
            url: "https://leetcode.com/problems/sliding-window-median/",
            source_platform: "LeetCode",
            note: "Advanced sliding window problem."
          }
        ]
      },
      {
        id: 1001,
        title: "Stock Span Problem",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/problems/stock-span-problem-1587115621/1",
        completed: true,
        linkedQuestions: [
          {
            id: 9995,
            problem_id: 1001,
            title: "Online Stock Span",
            url: "https://leetcode.com/problems/online-stock-span/",
            source_platform: "LeetCode",
            note: "Online version using a monotonic stack."
          }
        ]
      },
      {
        id: 1002,
        title: "Celebrity Problem",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/problems/the-celebrity-problem/1",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1003,
        title: "LRU Cache",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/lru-cache/",
        completed: false,
        linkedQuestions: [
          {
            id: 9996,
            problem_id: 1003,
            title: "Design Browser History",
            url: "https://leetcode.com/problems/design-browser-history/",
            source_platform: "LeetCode",
            note: "Another linked-list based design problem."
          }
        ]
      },
      {
        id: 1004,
        title: "LFU Cache",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/lfu-cache/",
        completed: false,
        linkedQuestions: [
          {
            id: 9997,
            problem_id: 1004,
            title: "All O`one Data Structure",
            url: "https://leetcode.com/problems/all-oone-data-structure/",
            source_platform: "LeetCode",
            note: "Another O(1) data structure design problem."
          }
        ]
      }
    ]
}

    ]
  },
  {
    id: 10, name: 'Sliding Window & Two Pointer Combined Problems', solved: 12, total: 12,
    subtopics: [
      {
    id: 224,
    name: "Medium Problems",
    solved: 8,
    total: 8,
    linkedQuestions: [],
    problems: [
      {
        id: 1005,
        title: "Longest Substring Without Repeating Characters",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/longest-substring-without-repeating-characters/",
        completed: true,
        linkedQuestions: [
          {
            id: 9998,
            problem_id: 1005,
            title: "Longest Substring with At Most Two Distinct Characters",
            url: "https://leetcode.com/problems/longest-substring-with-at-most-two-distinct-characters/",
            source_platform: "LeetCode",
            note: "Simpler variant of the k distinct problem."
          }
        ]
      },
      {
        id: 1006,
        title: "Max Consecutive Ones III",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/max-consecutive-ones-iii/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1007,
        title: "Fruit Into Baskets",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/fruit-into-baskets/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1008,
        title: "Longest Repeating Character Replacement",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/longest-repeating-character-replacement/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1009,
        title: "Binary Subarrays With Sum",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/binary-subarrays-with-sum/",
        completed: true,
        linkedQuestions: [
          {
            id: 9999,
            problem_id: 1009,
            title: "Subarray Sum Equals K",
            url: "https://leetcode.com/problems/subarray-sum-equals-k/",
            source_platform: "LeetCode",
            note: "Prefix sum approach instead of sliding window."
          }
        ]
      },
      {
        id: 1010,
        title: "Count Number of Nice Subarrays",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/count-number-of-nice-subarrays/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1011,
        title: "Number of Substrings Containing All Three Characters",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/number-of-substrings-containing-all-three-characters/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1012,
        title: "Maximum Points You Can Obtain from Cards",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/maximum-points-you-can-obtain-from-cards/",
        completed: true,
        linkedQuestions: []
      }
    ]
},
{
    id: 225,
    name: "Hard Problems",
    solved: 4,
    total: 4,
    linkedQuestions: [],
    problems: [
      {
        id: 1013,
        title: "Longest Substring With At Most K Distinct Characters",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/longest-substring-with-at-most-k-distinct-characters/",
        completed: true,
        linkedQuestions: [
          {
            id: 10000,
            problem_id: 1013,
            title: "Longest Substring with At Most Two Distinct Characters",
            url: "https://leetcode.com/problems/longest-substring-with-at-most-two-distinct-characters/",
            source_platform: "LeetCode",
            note: "Special case where K = 2."
          }
        ]
      },
      {
        id: 1014,
        title: "Subarrays with K Different Integers",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/subarrays-with-k-different-integers/",
        completed: true,
        linkedQuestions: [
          {
            id: 10001,
            problem_id: 1014,
            title: "Fruit Into Baskets",
            url: "https://leetcode.com/problems/fruit-into-baskets/",
            source_platform: "LeetCode",
            note: "Sliding window with at most two distinct elements."
          }
        ]
      },
      {
        id: 1015,
        title: "Minimum Window Substring",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/minimum-window-substring/",
        completed: true,
        linkedQuestions: [
          {
            id: 10002,
            problem_id: 1015,
            title: "Find All Anagrams in a String",
            url: "https://leetcode.com/problems/find-all-anagrams-in-a-string/",
            source_platform: "LeetCode",
            note: "Another variable-size sliding window problem."
          }
        ]
      },
      {
        id: 1016,
        title: "Minimum Window Subsequence",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/minimum-window-subsequence/",
        completed: true,
        linkedQuestions: [
          {
            id: 10003,
            problem_id: 1016,
            title: "Is Subsequence",
            url: "https://leetcode.com/problems/is-subsequence/",
            source_platform: "LeetCode",
            note: "Basic subsequence checking problem."
          }
        ]
      }
    ]
}
    ]
  },
  {
    id: 11, name: 'Heaps [Learning, Medium, Hard Problems]', solved: 0, total: 17,
    subtopics: [
      {
    id: 226,
    name: "Learning",
    solved: 0,
    total: 4,
    linkedQuestions: [],
    problems: [
      {
        id: 1017,
        title: "Heaps (Theory Video)",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/heap-data-structure/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1018,
        title: "Implement Min Heap",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/min-stack/",
        completed: false,
        linkedQuestions: [
          {
            id: 10004,
            problem_id: 1018,
            title: "Heap Operations",
            url: "https://www.geeksforgeeks.org/problems/operations-on-binary-min-heap/1",
            source_platform: "GeeksforGeeks",
            note: "Practice insert, extract-min and decrease-key operations."
          }
        ]
      },
      {
        id: 1019,
        title: "Check if an Array Represents a Min Heap",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/problems/does-array-represent-heap4345/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1020,
        title: "Convert Min Heap to Max Heap",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/problems/convert-min-heap-to-max-heap-1666385109/1",
        completed: false,
        linkedQuestions: []
      }
    ]
},
{
    id: 227,
    name: "Medium Problems",
    solved: 0,
    total: 7,
    linkedQuestions: [],
    problems: [
      {
        id: 1021,
        title: "Kth Largest Element in an Array",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/kth-largest-element-in-an-array/",
        completed: false,
        linkedQuestions: [
          {
            id: 10005,
            problem_id: 1021,
            title: "K Closest Points to Origin",
            url: "https://leetcode.com/problems/k-closest-points-to-origin/",
            source_platform: "LeetCode",
            note: "Another classic heap application."
          }
        ]
      },
      {
        id: 1022,
        title: "Kth Smallest Element in an Array",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/problems/kth-smallest-element5635/1",
        completed: false,
        linkedQuestions: [
          {
            id: 10006,
            problem_id: 1022,
            title: "Kth Largest Element in an Array",
            url: "https://leetcode.com/problems/kth-largest-element-in-an-array/",
            source_platform: "LeetCode",
            note: "Same heap concept in reverse."
          }
        ]
      },
      {
        id: 1023,
        title: "Sort a K Sorted Array",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/problems/nearly-sorted-1587115620/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1024,
        title: "Merge K Sorted Lists",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/merge-k-sorted-lists/",
        completed: false,
        linkedQuestions: [
          {
            id: 10007,
            problem_id: 1024,
            title: "Merge Two Sorted Lists",
            url: "https://leetcode.com/problems/merge-two-sorted-lists/",
            source_platform: "LeetCode",
            note: "Base case for merging multiple lists."
          }
        ]
      },
      {
        id: 1025,
        title: "Replace Elements by Their Rank",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/problems/replace-by-rank4223/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1026,
        title: "Task Scheduler",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/task-scheduler/",
        completed: false,
        linkedQuestions: [
          {
            id: 10008,
            problem_id: 1026,
            title: "Rearrange String k Distance Apart",
            url: "https://leetcode.com/problems/rearrange-string-k-distance-apart/",
            source_platform: "LeetCode",
            note: "Priority queue scheduling variant."
          }
        ]
      },
      {
        id: 1027,
        title: "Hand of Straights",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/hand-of-straights/",
        completed: false,
        linkedQuestions: [
          {
            id: 10009,
            problem_id: 1027,
            title: "Divide Array in Sets of K Consecutive Numbers",
            url: "https://leetcode.com/problems/divide-array-in-sets-of-k-consecutive-numbers/",
            source_platform: "LeetCode",
            note: "Same greedy + heap/map idea."
          }
        ]
      }
    ]
},
{
    id: 228,
    name: "Hard Problems",
    solved: 0,
    total: 6,
    linkedQuestions: [],
    problems: [
      {
        id: 1028,
        title: "Design Twitter",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/design-twitter/",
        completed: false,
        linkedQuestions: [
          {
            id: 10010,
            problem_id: 1028,
            title: "Design Underground System",
            url: "https://leetcode.com/problems/design-underground-system/",
            source_platform: "LeetCode",
            note: "Another popular system design implementation problem."
          }
        ]
      },
      {
        id: 1029,
        title: "Minimum Cost to Connect Sticks",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/minimum-cost-to-connect-sticks/",
        completed: false,
        linkedQuestions: [
          {
            id: 10011,
            problem_id: 1029,
            title: "Minimum Cost to Connect Ropes",
            url: "https://www.geeksforgeeks.org/problems/minimum-cost-of-ropes-1587115620/1",
            source_platform: "GeeksforGeeks",
            note: "Identical greedy min-heap approach."
          }
        ]
      },
      {
        id: 1030,
        title: "Kth Largest Element in a Stream",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/kth-largest-element-in-a-stream/",
        completed: false,
        linkedQuestions: [
          {
            id: 10012,
            problem_id: 1030,
            title: "Find Median from Data Stream",
            url: "https://leetcode.com/problems/find-median-from-data-stream/",
            source_platform: "LeetCode",
            note: "Another streaming heap problem."
          }
        ]
      },
      {
        id: 1031,
        title: "Maximum Sum Combination",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/problems/maximum-sum-combination/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1032,
        title: "Find Median from Data Stream",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/find-median-from-data-stream/",
        completed: false,
        linkedQuestions: [
          {
            id: 10013,
            problem_id: 1032,
            title: "Sliding Window Median",
            url: "https://leetcode.com/problems/sliding-window-median/",
            source_platform: "LeetCode",
            note: "Uses the same two-heap concept."
          }
        ]
      },
      {
        id: 1033,
        title: "Top K Frequent Elements",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/top-k-frequent-elements/",
        completed: false,
        linkedQuestions: [
          {
            id: 10014,
            problem_id: 1033,
            title: "Top K Frequent Words",
            url: "https://leetcode.com/problems/top-k-frequent-words/",
            source_platform: "LeetCode",
            note: "Frequency + priority queue variant."
          }
        ]
      }
    ]
}
    ]
  },
  {
    id: 12, name: 'Greedy Algorithms [Easy, Medium/Hard]', solved: 14, total: 15,
    subtopics: [
      {
        id: 112,
        name: 'Easy Problems',
        solved: 4,
        total: 4,
        linkedQuestions: [],
        problems: [
          { id: 503, title: 'Assign Cookies', difficulty: 'Easy', practice_url: 'https://leetcode.com/problems/assign-cookies/', completed: true, linkedQuestions: [] },
          { id: 504, title: 'Lemonade Change', difficulty: 'Easy', practice_url: 'https://leetcode.com/problems/lemonade-change/', completed: true, linkedQuestions: [] },
          { id: 505, title: 'Jump Game - I', difficulty: 'Easy', practice_url: 'https://leetcode.com/problems/jump-game/', completed: true, linkedQuestions: [] },
          { id: 506, title: 'Valid Parenthesis String', difficulty: 'Easy', practice_url: 'https://leetcode.com/problems/valid-parenthesis-string/', completed: true, linkedQuestions: [] },
        ],
      },
      {
        id: 119,
        name: 'Medium/Hard',
        solved: 10,
        total: 11,
        linkedQuestions: [],
        problems: [
          { id: 507, title: 'N meetings in one room', difficulty: 'Medium', practice_url: '#', completed: true, linkedQuestions: [] },
          { id: 508, title: 'Jump Game II', difficulty: 'Medium', practice_url: 'https://leetcode.com/problems/jump-game-ii/', completed: true, linkedQuestions: [] },
          { id: 509, title: 'Minimum number of platforms required for a railway', difficulty: 'Medium', practice_url: '#', completed: true, linkedQuestions: [] },
          { id: 510, title: 'Job sequencing Problem', difficulty: 'Medium', practice_url: '#', completed: true, linkedQuestions: [] },
          { id: 511, title: 'Candy', difficulty: 'Hard', practice_url: 'https://leetcode.com/problems/candy/', completed: true, linkedQuestions: [] },
          { id: 512, title: 'Shortest Job First', difficulty: 'Medium', practice_url: '#', completed: true, linkedQuestions: [] },
          { id: 513, title: 'Program for Least Recently Used (LRU) Page Replacement Algorithm', difficulty: 'Medium', practice_url: '#', completed: false, linkedQuestions: [] },
          { id: 514, title: 'Insert Interval', difficulty: 'Medium', practice_url: 'https://leetcode.com/problems/insert-interval/', completed: true, linkedQuestions: [] },
          {
            id: 501,
            title: 'Merge Intervals',
            difficulty: 'Medium',
            practice_url: 'https://leetcode.com/problems/merge-intervals/',
            completed: true,
            linkedQuestions: [
              {
                id: 9001,
                problem_id: 501,
                title: 'Weekly Contest - Merge Overlapping Events',
                url: 'https://leetcode.com/contest/',
                source_platform: 'LeetCode',
                note: 'Same merge-intervals pattern as the sheet problems',
              },
            ],
          },
          {
            id: 502,
            title: 'Non-overlapping Intervals',
            difficulty: 'Medium',
            practice_url: 'https://leetcode.com/problems/non-overlapping-intervals/',
            completed: true,
            linkedQuestions: [],
          },
          { id: 515, title: 'Fractional Knapsack Problem', difficulty: 'Medium', practice_url: '#', completed: true, linkedQuestions: [] },
        ],
      },
    ]
  },
  {
    id: 13, name: 'Binary Trees [Traversals, Medium and Hard Problems]', solved: 9, total: 38,
    subtopics: [
      {
    id: 229,
    name: "Traversals",
    solved: 9,
    total: 12,
    linkedQuestions: [],
    problems: [
      {
        id: 1034,
        title: "Introduction to Trees",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/binary-tree-data-structure/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1035,
        title: "Binary Tree Representation in Java",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/binary-tree-set-1-introduction/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1036,
        title: "Preorder, Inorder and Postorder in One Traversal",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/preorder-postorder-and-inorder-traversal-of-a-binary-tree-using-a-single-stack/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1037,
        title: "Preorder Traversal",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/binary-tree-preorder-traversal/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1038,
        title: "Inorder Traversal of Binary Tree",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/binary-tree-inorder-traversal/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1039,
        title: "Postorder Traversal",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/binary-tree-postorder-traversal/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1040,
        title: "Level Order Traversal",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/binary-tree-level-order-traversal/",
        completed: false,
        linkedQuestions: [
          {
            id: 10015,
            problem_id: 1040,
            title: "Binary Tree Level Order Traversal II",
            url: "https://leetcode.com/problems/binary-tree-level-order-traversal-ii/",
            source_platform: "LeetCode",
            note: "Bottom-up level order traversal."
          }
        ]
      },
      {
        id: 1041,
        title: "Iterative Preorder Traversal of Binary Tree",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/binary-tree-preorder-traversal/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1042,
        title: "Iterative Inorder Traversal of Binary Tree",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/binary-tree-inorder-traversal/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1043,
        title: "Postorder Traversal of Binary Tree using 2 Stacks",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/binary-tree-postorder-traversal/",
        completed: true,
        linkedQuestions: []
      },
      {
        id: 1044,
        title: "Postorder Traversal of Binary Tree using 1 Stack",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/iterative-postorder-traversal-using-stack/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1045,
        title: "Preorder, Inorder and Postorder Traversal in One Traversal",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/preorder-postorder-and-inorder-traversal-of-a-binary-tree-using-a-single-stack/",
        completed: false,
        linkedQuestions: []
      }
    ]
},
{
    id: 230,
    name: "Medium Problems",
    solved: 0,
    total: 12,
    linkedQuestions: [],
    problems: [
      {
        id: 1046,
        title: "Maximum Depth of Binary Tree",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/maximum-depth-of-binary-tree/",
        completed: false,
        linkedQuestions: [
          {
            id: 10016,
            problem_id: 1046,
            title: "Minimum Depth of Binary Tree",
            url: "https://leetcode.com/problems/minimum-depth-of-binary-tree/",
            source_platform: "LeetCode",
            note: "Companion problem using BFS/DFS."
          }
        ]
      },
      {
        id: 1047,
        title: "Check for Balanced Binary Tree",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/balanced-binary-tree/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1048,
        title: "Diameter of Binary Tree",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/diameter-of-binary-tree/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1049,
        title: "Binary Tree Maximum Path Sum",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/binary-tree-maximum-path-sum/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1050,
        title: "Same Tree",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/same-tree/",
        completed: false,
        linkedQuestions: [
          {
            id: 10017,
            problem_id: 1050,
            title: "Subtree of Another Tree",
            url: "https://leetcode.com/problems/subtree-of-another-tree/",
            source_platform: "LeetCode",
            note: "Extension of tree comparison."
          }
        ]
      },
      {
        id: 1051,
        title: "Binary Tree Zigzag Level Order Traversal",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/binary-tree-zigzag-level-order-traversal/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1052,
        title: "Boundary Traversal of Binary Tree",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/problems/boundary-traversal-of-binary-tree/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1053,
        title: "Vertical Order Traversal of Binary Tree",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/vertical-order-traversal-of-a-binary-tree/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1054,
        title: "Top View of Binary Tree",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/problems/top-view-of-binary-tree/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1055,
        title: "Bottom View of Binary Tree",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/problems/bottom-view-of-binary-tree/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1056,
        title: "Right/Left View of Binary Tree",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/binary-tree-right-side-view/",
        completed: false,
        linkedQuestions: [
          {
            id: 10018,
            problem_id: 1056,
            title: "Binary Tree Right Side View",
            url: "https://leetcode.com/problems/binary-tree-right-side-view/",
            source_platform: "LeetCode",
            note: "Right view implementation using level order traversal."
          }
        ]
      },
      {
        id: 1057,
        title: "Symmetric Binary Tree",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/symmetric-tree/",
        completed: false,
        linkedQuestions: []
      }
    ]
},{
    id: 231,
    name: "Hard Problems",
    solved: 0,
    total: 14,
    linkedQuestions: [],
    problems: [
      {
        id: 1058,
        title: "Print Root to Leaf Paths in Binary Tree",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/problems/root-to-leaf-paths/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1059,
        title: "Lowest Common Ancestor of Binary Tree",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-tree/",
        completed: false,
        linkedQuestions: [
          {
            id: 10019,
            problem_id: 1059,
            title: "Lowest Common Ancestor of a BST",
            url: "https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-search-tree/",
            source_platform: "LeetCode",
            note: "Simpler BST version."
          }
        ]
      },
      {
        id: 1060,
        title: "Maximum Width of Binary Tree",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/maximum-width-of-binary-tree/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1061,
        title: "Children Sum Property in Binary Tree",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/problems/children-sum-parent/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1062,
        title: "All Nodes Distance K in Binary Tree",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/all-nodes-distance-k-in-binary-tree/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1063,
        title: "Minimum Time Taken to Burn the Binary Tree",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/problems/burning-tree/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1064,
        title: "Count Complete Tree Nodes",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/count-complete-tree-nodes/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1065,
        title: "Requirements Needed to Construct a Unique Binary Tree",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/if-you-are-given-two-traversal-sequences-can-you-construct-the-binary-tree/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1066,
        title: "Construct Binary Tree from Preorder and Inorder Traversal",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/construct-binary-tree-from-preorder-and-inorder-traversal/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1067,
        title: "Construct Binary Tree from Postorder and Inorder Traversal",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/construct-binary-tree-from-inorder-and-postorder-traversal/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1068,
        title: "Serialize and Deserialize Binary Tree",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/serialize-and-deserialize-binary-tree/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1069,
        title: "Morris Preorder Traversal of Binary Tree",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/morris-traversal-for-preorder/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1070,
        title: "Morris Inorder Traversal of Binary Tree",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/inorder-tree-traversal-without-recursion-and-without-stack/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1071,
        title: "Flatten Binary Tree to Linked List",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/flatten-binary-tree-to-linked-list/",
        completed: false,
        linkedQuestions: [
          {
            id: 10020,
            problem_id: 1071,
            title: "Increasing Order Search Tree",
            url: "https://leetcode.com/problems/increasing-order-search-tree/",
            source_platform: "LeetCode",
            note: "Another tree-flattening variation."
          }
        ]
      }
    ]
}
    ]
  },
  {
    id: 14, name: 'Binary Search Trees [Concept and Problems]', solved: 0, total: 16,
    subtopics: [
     {
    id: 232,
    name: "Concepts",
    solved: 0,
    total: 3,
    linkedQuestions: [],
    problems: [
      {
        id: 1072,
        title: "Introduction to BST",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/binary-search-tree-data-structure/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1073,
        title: "Search in a Binary Search Tree",
        difficulty: "Easy",
        practice_url: "https://leetcode.com/problems/search-in-a-binary-search-tree/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1074,
        title: "Find Minimum and Maximum in BST",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/problems/minimum-element-in-bst/1",
        completed: false,
        linkedQuestions: [
          {
            id: 10021,
            problem_id: 1074,
            title: "Minimum Absolute Difference in BST",
            url: "https://leetcode.com/problems/minimum-absolute-difference-in-bst/",
            source_platform: "LeetCode",
            note: "Uses inorder traversal property of BST."
          }
        ]
      }
    ]
},
{
    id: 233,
    name: "Practice Problems",
    solved: 0,
    total: 13,
    linkedQuestions: [],
    problems: [
      {
        id: 1075,
        title: "Floor and Ceil in a BST",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/problems/implementing-ceil-in-bst/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1076,
        title: "Floor in a Binary Search Tree",
        difficulty: "Easy",
        practice_url: "https://www.geeksforgeeks.org/problems/floor-in-bst/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1077,
        title: "Insert a Node in BST",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/insert-into-a-binary-search-tree/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1078,
        title: "Delete a Node in BST",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/delete-node-in-a-bst/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1079,
        title: "Kth Smallest and Largest Element in BST",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/problems/kth-largest-element-in-bst/1",
        completed: false,
        linkedQuestions: [
          {
            id: 10022,
            problem_id: 1079,
            title: "Kth Smallest Element in a BST",
            url: "https://leetcode.com/problems/kth-smallest-element-in-a-bst/",
            source_platform: "LeetCode",
            note: "Classic inorder traversal problem."
          }
        ]
      },
      {
        id: 1080,
        title: "Check if a Tree is a BST or Not",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/validate-binary-search-tree/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1081,
        title: "Lowest Common Ancestor in BST",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-search-tree/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1082,
        title: "Construct a BST from Preorder Traversal",
        difficulty: "Medium",
        practice_url: "https://leetcode.com/problems/construct-binary-search-tree-from-preorder-traversal/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1083,
        title: "Inorder Successor/Predecessor in BST",
        difficulty: "Medium",
        practice_url: "https://www.geeksforgeeks.org/problems/predecessor-and-successor/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1084,
        title: "Merge 2 BSTs",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/problems/merge-two-bst-s/1",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1085,
        title: "Two Sum IV - Input is a BST",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/two-sum-iv-input-is-a-bst/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1086,
        title: "Recover Binary Search Tree",
        difficulty: "Hard",
        practice_url: "https://leetcode.com/problems/recover-binary-search-tree/",
        completed: false,
        linkedQuestions: []
      },
      {
        id: 1087,
        title: "Largest BST in Binary Tree",
        difficulty: "Hard",
        practice_url: "https://www.geeksforgeeks.org/problems/largest-bst/1",
        completed: false,
        linkedQuestions: [
          {
            id: 10023,
            problem_id: 1087,
            title: "Validate Binary Search Tree",
            url: "https://leetcode.com/problems/validate-binary-search-tree/",
            source_platform: "LeetCode",
            note: "Understanding BST validation is useful before solving this problem."
          }
        ]
      }
    ]
}

    ]
  },
  {
    id: 15, name: 'Graphs [Concepts & Problems]', solved: 45, total: 53,
    subtopics: [
      {
  id: 115,
  name: 'Learning',
  solved: 6,
  total: 6,
  linkedQuestions: [],
  problems: [
    {
      id: 1801,
      title: 'Introduction to Graph',
      difficulty: 'Easy',
      practice_url: 'https://takeuforward.org/graph/introduction-to-graph/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1802,
      title: 'Graph Representation | C++',
      difficulty: 'Easy',
      practice_url: 'https://www.geeksforgeeks.org/graph-and-its-representations/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1803,
      title: 'Graph Representation | Java',
      difficulty: 'Easy',
      practice_url: 'https://www.geeksforgeeks.org/graph-and-its-representations/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1804,
      title: 'Connected Components',
      difficulty: 'Medium',
      practice_url: 'https://www.geeksforgeeks.org/program-to-count-number-of-connected-components-in-an-undirected-graph/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1805,
      title: 'Traversal Techniques',
      difficulty: 'Medium',
      practice_url: 'https://takeuforward.org/graph/graph-traversal-techniques-bfs-and-dfs/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1806,
      title: 'DFS',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/find-if-path-exists-in-graph/',
      completed: true,
      linkedQuestions: []
    }
  ]
},
{
  id: 116,
  name: 'Problems on BFS/DFS',
  solved: 13,
  total: 14,
  linkedQuestions: [],
  problems: [
    {
      id: 1807,
      title: 'Number of Provinces',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/number-of-provinces/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1808,
      title: 'Connected Components Problem in Matrix',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/number-of-islands/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1809,
      title: 'Rotten Oranges',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/rotting-oranges/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1810,
      title: 'Flood Fill Algorithm',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/flood-fill/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1811,
      title: 'Cycle Detection in Undirected Graph (BFS)',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/detect-cycle-in-an-undirected-graph/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1812,
      title: 'Detect a Cycle in an Undirected Graph (DFS)',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/detect-cycle-in-an-undirected-graph/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1813,
      title: 'Distance of Nearest Cell Having One',
      difficulty: 'Medium',
      practice_url: 'https://www.geeksforgeeks.org/problems/distance-of-nearest-cell-having-1-1587115620/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1814,
      title: 'Surrounded Regions',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/surrounded-regions/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1815,
      title: 'Number of Enclaves',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/number-of-enclaves/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1816,
      title: 'Word Ladder I',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/word-ladder/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1817,
      title: 'Word Ladder II',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/word-ladder-ii/',
      completed: false,
      linkedQuestions: []
    },
    {
      id: 1818,
      title: 'Number of Islands',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/number-of-islands/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1819,
      title: 'Bipartite Graph (DFS)',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/is-graph-bipartite/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1820,
      title: 'Cycle Detection in Directed Graph (DFS)',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/detect-cycle-in-a-directed-graph/1',
      completed: true,
      linkedQuestions: []
    }
  ]
},
{
  id: 117,
  name: 'Topo Sort and Problems',
  solved: 6,
  total: 7,
  linkedQuestions: [],
  problems: [
    {
      id: 1821,
      title: 'Topo Sort',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/topological-sort/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1822,
      title: "Topological Sort (Kahn's Algorithm)",
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/topological-sort/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1823,
      title: 'Detect a Cycle in a Directed Graph',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/detect-cycle-in-a-directed-graph/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1824,
      title: 'Course Schedule I',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/course-schedule/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1825,
      title: 'Course Schedule II',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/course-schedule-ii/',
      completed: false,
      linkedQuestions: []
    },
    {
      id: 1826,
      title: 'Find Eventual Safe States',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/find-eventual-safe-states/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1827,
      title: 'Alien Dictionary',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/alien-dictionary/1',
      completed: true,
      linkedQuestions: []
    }
  ]
},
{
  id: 118,
  name: 'Shortest Path Algorithms and Problems',
  solved: 12,
  total: 13,
  linkedQuestions: [],
  problems: [
    {
      id: 1828,
      title: 'Shortest Path in Undirected Graph with Unit Weights',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/shortest-path-in-undirected-graph-having-unit-distance/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1829,
      title: 'Shortest Path in DAG',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/shortest-path-in-undirected-graph/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1830,
      title: "Dijkstra's Algorithm",
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/network-delay-time/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1831,
      title: "Why Priority Queue is Used in Dijkstra's Algorithm",
      difficulty: 'Hard',
      practice_url: 'https://takeuforward.org/graph/dijkstras-algorithm-using-priority-queue/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1832,
      title: 'Shortest Distance in a Binary Maze',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/shortest-source-to-destination-path3544/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1833,
      title: 'Path With Minimum Effort',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/path-with-minimum-effort/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1834,
      title: 'Cheapest Flight Within K Stops',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/cheapest-flights-within-k-stops/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1835,
      title: 'Network Delay Time',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/network-delay-time/',
      completed: false,
      linkedQuestions: []
    },
    {
      id: 1836,
      title: 'Number of Ways to Arrive at Destination',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/number-of-ways-to-arrive-at-destination/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1837,
      title: 'Minimum Multiplications to Reach End',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/minimum-multiplications-to-reach-end/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1838,
      title: 'Bellman Ford Algorithm',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/distance-from-the-source-bellman-ford-algorithm/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1839,
      title: 'Floyd Warshall Algorithm',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/implementing-floyd-warshall2042/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1840,
      title: 'Find the City With the Smallest Number of Neighbors',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/find-the-city-with-the-smallest-number-of-neighbors-at-a-threshold-distance/',
      completed: true,
      linkedQuestions: []
    }
  ]
},
{
  id: 119,
  name: 'MinimumSpanningTree/Disjoint Set and Problems',
  solved: 8,
  total: 10,
  linkedQuestions: [],
  problems: [
    {
      id: 1841,
      title: 'MST Theory',
      difficulty: 'Easy',
      practice_url: 'https://takeuforward.org/graph/minimum-spanning-tree-theory/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1842,
      title: "Prim's Algorithm",
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/minimum-spanning-tree/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1843,
      title: 'Disjoint Set',
      difficulty: 'Hard',
      practice_url: 'https://takeuforward.org/data-structure/disjoint-set-union-by-rank-union-by-size-path-compression/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1844,
      title: 'Find the MST Weight',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/minimum-spanning-tree/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1845,
      title: 'Number of Operations to Make Network Connected',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/number-of-operations-to-make-network-connected/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1846,
      title: 'Most Stones Removed with Same Row or Column',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/most-stones-removed-with-same-row-or-column/',
      completed: false,
      linkedQuestions: []
    },
    {
      id: 1847,
      title: 'Accounts Merge',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/accounts-merge/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1848,
      title: 'Number of Islands II',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/number-of-islands/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1849,
      title: 'Making a Large Island',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/making-a-large-island/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1850,
      title: 'Swim in Rising Water',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/swim-in-rising-water/',
      completed: false,
      linkedQuestions: []
    }
  ]
},
{
  id: 120,
  name: 'Other Algorithms',
  solved: 2,
  total: 4,
  linkedQuestions: [],
  problems: [
    {
      id: 1851,
      title: 'Bridges in Graph (Tarjan\'s Algorithm)',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/critical-connections-in-a-network/',
      completed: true,
      linkedQuestions: [
        {
          id: 10024,
          problem_id: 1851,
          title: 'Critical Connections in a Network',
          url: 'https://leetcode.com/problems/critical-connections-in-a-network/',
          source_platform: 'LeetCode',
          note: 'Classic application of Tarjan\'s algorithm to find bridges.'
        }
      ]
    },
    {
      id: 1852,
      title: 'Articulation Point in Graph',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/articulation-point2616/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1853,
      title: 'Kosaraju\'s Algorithm',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/strongly-connected-components-kosarajus-algo/1',
      completed: false,
      linkedQuestions: []
    },
    {
      id: 1854,
      title: 'Strongly Connected Components (SCC)',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/strongly-connected-components/',
      completed: false,
      linkedQuestions: [
        {
          id: 10025,
          problem_id: 1854,
          title: 'Strongly Connected Components (Kosaraju)',
          url: 'https://www.geeksforgeeks.org/problems/strongly-connected-components-kosarajus-algo/1',
          source_platform: 'GeeksforGeeks',
          note: 'Practice implementing Kosaraju\'s algorithm for SCCs.'
        }
      ]
    }
  ]
}
    ]
  },
  {
    id: 16, name: 'Dynamic Programming [Patterns and Problems]', solved: 49, total: 55,
    subtopics: [
      {
  id: 17,
  name: 'Introduction to DP',
  solved: 1,
  total: 1,
  linkedQuestions: [],
  problems: [
    {
      id: 1901,
      title: 'Introduction to Dynamic Programming',
      difficulty: 'Easy',
      practice_url: 'https://takeuforward.org/dynamic-programming/striver-dp-series-dynamic-programming-problems/',
      completed: true,
      linkedQuestions: []
    }
  ]
},
{
  id: 18,
  name: '1D DP',
  solved: 5,
  total: 5,
  linkedQuestions: [],
  problems: [
    {
      id: 1902,
      title: 'Climbing Stairs',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/climbing-stairs/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1903,
      title: 'Frog Jump',
      difficulty: 'Medium',
      practice_url: 'https://www.geeksforgeeks.org/problems/geek-jump/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1904,
      title: 'Frog Jump with K Distances',
      difficulty: 'Medium',
      practice_url: 'https://www.geeksforgeeks.org/problems/geek-jump-with-k-distances/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1905,
      title: 'Maximum Sum of Non Adjacent Elements',
      difficulty: 'Medium',
      practice_url: 'https://www.naukri.com/code360/problems/maximum-sum-of-non-adjacent-elements_843261',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1906,
      title: 'House Robber',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/house-robber/',
      completed: true,
      linkedQuestions: []
    }
  ]
},
{
  id: 19,
  name: '2D/3D DP and DP on Grids',
  solved: 6,
  total: 6,
  linkedQuestions: [],
  problems: [
    {
      id: 1907,
      title: "Ninja's Training",
      difficulty: 'Medium',
      practice_url: 'https://www.naukri.com/code360/problems/ninja-s-training_3621003',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1908,
      title: 'Grid Unique Paths',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/unique-paths/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1909,
      title: 'Unique Paths II',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/unique-paths-ii/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1910,
      title: 'Minimum Falling Path Sum',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/minimum-falling-path-sum/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1911,
      title: 'Triangle',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/triangle/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1912,
      title: 'Ninja and His Friends',
      difficulty: 'Medium',
      practice_url: 'https://www.naukri.com/code360/problems/ninja-and-his-friends_3125885',
      completed: true,
      linkedQuestions: []
    }
  ]
},
{
  id: 20,
  name: 'DP on Subsequences',
  solved: 10,
  total: 11,
  linkedQuestions: [],
  problems: [
    {
      id: 1913,
      title: 'Subset Sum Equal to Target',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/subset-sum-problem-1611555638/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1914,
      title: 'Partition Equal Subset Sum',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/partition-equal-subset-sum/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1915,
      title: 'Partition a Set into Two Subsets with Minimum Absolute Sum Difference',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/partition-array-into-two-arrays-to-minimize-sum-difference/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1916,
      title: 'Count Subsets with Sum K',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/perfect-sum-problem5633/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1917,
      title: 'Count Partitions with Given Difference',
      difficulty: 'Hard',
      practice_url: 'https://www.naukri.com/code360/problems/partitions-with-given-difference_3751628',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1918,
      title: 'Assign Cookies',
      difficulty: 'Easy',
      practice_url: 'https://leetcode.com/problems/assign-cookies/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1919,
      title: 'Minimum Coins',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/-minimum-number-of-coins4426/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1920,
      title: 'Target Sum',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/target-sum/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1921,
      title: 'Coin Change II',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/coin-change-ii/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1922,
      title: 'Unbounded Knapsack',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/knapsack-with-duplicate-items4201/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1923,
      title: 'Rod Cutting Problem',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/rod-cutting0840/1',
      completed: false,
      linkedQuestions: []
    }
  ]
},
{
  id: 21,
  name: 'DP on Strings',
  solved: 10,
  total: 10,
  linkedQuestions: [],
  problems: [
    {
      id: 1924,
      title: 'Longest Common Subsequence',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/longest-common-subsequence/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1925,
      title: 'Print Longest Common Subsequence',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/print-longest-common-subsequence/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1926,
      title: 'Longest Common Substring',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/longest-common-substring1452/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1927,
      title: 'Longest Palindromic Subsequence',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/longest-palindromic-subsequence/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1928,
      title: 'Minimum Insertions to Make String Palindrome',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/minimum-insertion-steps-to-make-a-string-palindrome/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1929,
      title: 'Minimum Insertions or Deletions to Convert String A to B',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/minimum-number-of-deletions-and-insertions0209/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1930,
      title: 'Shortest Common Supersequence',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/shortest-common-supersequence/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1931,
      title: 'Distinct Subsequences',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/distinct-subsequences/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1932,
      title: 'Edit Distance',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/edit-distance/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1933,
      title: 'Wildcard Matching',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/wildcard-matching/',
      completed: true,
      linkedQuestions: []
    }
  ]
},
{
  id: 22,
  name: 'DP on Stocks',
  solved: 7,
  total: 7,
  linkedQuestions: [],
  problems: [
    {
      id: 1934,
      title: 'Best Time to Buy and Sell Stock',
      difficulty: 'Easy',
      practice_url: 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1935,
      title: 'Best Time to Buy and Sell Stock II',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-ii/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1936,
      title: 'Best Time to Buy and Sell Stock III',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-iii/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1937,
      title: 'Best Time to Buy and Sell Stock IV',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-iv/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1938,
      title: 'Best Time to Buy and Sell Stock with Cooldown',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-with-cooldown/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1939,
      title: 'Best Time to Buy and Sell Stock with Transaction Fee',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-with-transaction-fee/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1940,
      title: 'Best Time to Buy and Sell Stock with At Most Two Transactions',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-iii/',
      completed: true,
      linkedQuestions: []
    }
  ]
},
{
  id: 23,
  name: 'Longest Increasing Subsequence',
  solved: 7,
  total: 8,
  linkedQuestions: [],
  problems: [
    {
      id: 1941,
      title: 'Longest Increasing Subsequence',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/longest-increasing-subsequence/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1942,
      title: 'Printing Longest Increasing Subsequence',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/printing-longest-increasing-subsequence/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1943,
      title: 'Longest Divisible Subset',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/largest-divisible-subset/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1944,
      title: 'Longest String Chain',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/longest-string-chain/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1945,
      title: 'Longest Bitonic Subsequence',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/longest-bitonic-subsequence0824/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1946,
      title: 'Number of Longest Increasing Subsequences',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/number-of-longest-increasing-subsequence/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1947,
      title: 'LIS using Binary Search',
      difficulty: 'Hard',
      practice_url: 'https://takeuforward.org/data-structure/longest-increasing-subsequence-using-binary-search/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1948,
      title: 'Longest Increasing Subsequence (Binary Search Implementation)',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/longest-increasing-subsequence/',
      completed: false,
      linkedQuestions: []
    }
  ]
},
{
  id: 24,
  name: 'MCM DP | Partition DP',
  solved: 3,
  total: 4,
  linkedQuestions: [],
  problems: [
    {
      id: 1949,
      title: 'Matrix Chain Multiplication',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/matrix-chain-multiplication0303/1',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1950,
      title: 'Minimum Cost to Cut the Stick',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/minimum-cost-to-cut-a-stick/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1951,
      title: 'Burst Balloons',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/burst-balloons/',
      completed: true,
      linkedQuestions: []
    },
    {
      id: 1952,
      title: 'Boolean Parenthesization',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/boolean-parenthesization5610/1',
      completed: false,
      linkedQuestions: []
    }
  ]
},
{
  id: 25,
  name: 'DP on Squares',
  solved: 0,
  total: 3,
  linkedQuestions: [],
  problems: [
    {
      id: 1953,
      title: 'Maximal Rectangle',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/maximal-rectangle/',
      completed: false,
      linkedQuestions: []
    },
    {
      id: 1954,
      title: 'Count Square Submatrices with All Ones',
      difficulty: 'Medium',
      practice_url: 'https://leetcode.com/problems/count-square-submatrices-with-all-ones/',
      completed: false,
      linkedQuestions: []
    },
    {
      id: 1955,
      title: 'Maximum Size Rectangle Sub-matrix with All 1s',
      difficulty: 'Hard',
      practice_url: 'https://www.geeksforgeeks.org/problems/max-rectangle/1',
      completed: false,
      linkedQuestions: []
    }
  ]
}
    ]
  },
  {
    id: 17, name: 'Tries', solved: 0, total: 7,
    subtopics: [
      {
  id: 26,
  name: 'Theory',
  solved: 0,
  total: 1,
  linkedQuestions: [],
  problems: [
    {
      id: 1956,
      title: 'Trie Implementation and Operations',
      difficulty: 'Hard',
      practice_url: 'https://takeuforward.org/data-structure/implement-trie-1/',
      completed: false,
      linkedQuestions: []
    }
  ]
},
{
  id: 27,
  name: 'Problems',
  solved: 0,
  total: 6,
  linkedQuestions: [],
  problems: [
    {
      id: 1957,
      title: 'Trie Implementation and Advanced Operations',
      difficulty: 'Hard',
      practice_url: 'https://takeuforward.org/data-structure/implement-trie-ii/',
      completed: false,
      linkedQuestions: []
    },
    {
      id: 1958,
      title: 'Longest Word with All Prefixes',
      difficulty: 'Medium',
      practice_url: 'https://www.naukri.com/code360/problems/complete-string_2687860',
      completed: false,
      linkedQuestions: []
    },
    {
      id: 1959,
      title: 'Number of Distinct Substrings in a String',
      difficulty: 'Medium',
      practice_url: 'https://www.naukri.com/code360/problems/number-of-distinct-substring_1465938',
      completed: false,
      linkedQuestions: []
    },
    {
      id: 1960,
      title: 'Bit Prerequisites for Trie Problems',
      difficulty: 'Easy',
      practice_url: 'https://takeuforward.org/data-structure/bit-manipulation/',
      completed: false,
      linkedQuestions: []
    },
    {
      id: 1961,
      title: 'Maximum XOR of Two Numbers in an Array',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/maximum-xor-of-two-numbers-in-an-array/',
      completed: false,
      linkedQuestions: []
    },
    {
      id: 1962,
      title: 'Maximum XOR with an Element from Array',
      difficulty: 'Hard',
      practice_url: 'https://leetcode.com/problems/maximum-xor-with-an-element-from-array/',
      completed: false,
      linkedQuestions: []
    }
  ]
}
    ]
  },
  {
    id: 18, name: 'Strings', solved: 0, total: 9,
    subtopics: [
      {
      id: 28,
      name: 'Hard Problems',
      solved: 0,
      total: 9,
      linkedQuestions: [],
      problems:[
        {
      id: 1963,
      title: 'Minimum number of bracket reversals to make an expression balanced',
      difficulty: 'Hard',
      practice_url: '#',
      completed: false,
      linkedQuestions: []
    },
     {
      id: 1964,
      title: 'Count and say',
      difficulty: 'Hard',
      practice_url: '#',
      completed: false,
      linkedQuestions: []
    },
     {
      id: 1965,
      title: 'Hashing In Strings | Theory',
      difficulty: 'Hard',
      practice_url: '#',
      completed: false,
      linkedQuestions: []
    },
     {
      id: 1966,
      title: 'Rabin Karp Algorithm',
      difficulty: 'Hard',
      practice_url: '#',
      completed: false,
      linkedQuestions: []
    },
     {
      id: 1967,
      title: 'Z function',
      difficulty: 'Hard',
      practice_url: '#',
      completed: false,
      linkedQuestions: []
    },
     {
      id: 1968,
      title: 'KMP Algorithm or LPS array',
      difficulty: 'Hard',
      practice_url: '#',
      completed: false,
      linkedQuestions: []
    },
     {
      id: 1969,
      title: 'Shortest Palindrome',
      difficulty: 'Hard',
      practice_url: '#',
      completed: false,
      linkedQuestions: []
    },
     {
      id: 1970,
      title: 'Longest happy prefix',
      difficulty: 'Hard',
      practice_url: '#',
      completed: false,
      linkedQuestions: []
    },
     {
      id: 1971,
      title: 'Count Palindromic Subsequences',
      difficulty: 'Hard',
      practice_url: '#',
      completed: false,
      linkedQuestions: []
    },

      ]
      }  
    ]
  },
];

let treeData = [];
let activeSubtopicId = null;
let activeProblemId = null;
let treeStatusMessage = '';
const openTopicIds = new Set();
const openSubtopicIds = new Set();
const openProblemLinkIds = new Set();

async function loadTree() {
  if (!currentUser) {
    treeData = [];
    treeStatusMessage = 'Sign in to load your DSA topics, questions, progress, and linked problem dashboard.';
    setDataStatus('Sign in to load your tracker.');
    render();
    return;
  }

  try {
    setDataStatus('Loading topics from PostgreSQL...');
    const res = await apiFetch(`${API_BASE}/tree`);
    const data = await res.json();
    if (!res.ok) throw new Error(`${res.status}: ${data.error || 'Failed to load topics'}`);
    if (!Array.isArray(data)) throw new Error('The server returned invalid topic data');
    treeData = data;
    treeStatusMessage = data.length
      ? ''
      : 'No topics found in PostgreSQL. Open /api/health to check counts, then import your SQL into the dsa_tracker database.';
    setDataStatus(data.length ? `Loaded ${data.length} topics.` : treeStatusMessage);
  } catch (e) {
    console.error('Could not load topics from the API.', e);
    treeData = [];
    treeStatusMessage = `Could not load topics: ${e.message}`;
    setDataStatus(treeStatusMessage);
  }
  render();
}

function render() {
  const container = document.getElementById('topics');
  container.innerHTML = '';
  if (!treeData.length) {
    const empty = document.createElement('div');
    empty.className = 'empty-state';
    if (!currentUser) {
      empty.innerHTML = `
        <strong>Login required to access questions</strong>
        <span>${escapeHtml(treeStatusMessage)}</span>
        <div class="empty-action">
          <button class="btn btn-primary" id="inlineLoginBtn">Sign in to continue</button>
        </div>
      `;
      empty.querySelector('#inlineLoginBtn').addEventListener('click', openAuthPanel);
    } else {
      empty.textContent = treeStatusMessage || 'No topics are loaded yet.';
    }
    container.appendChild(empty);
  }
  treeData.forEach(topic => container.appendChild(renderTopic(topic)));
  renderLinkSidebar();
  if (currentUser && document.getElementById('myListsOverview')) {
    loadPlaylists();
  } else if (document.getElementById('myListsOverview')) {
    playlistsData = [];
    renderMyListsSidebar();
  }
}

function renderTopic(topic) {
  const el = document.createElement('div');
  el.className = 'topic';
  if (openTopicIds.has(String(topic.id))) el.classList.add('open');
  el.innerHTML = `
    <div class="topic-row">
      <svg class="chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 6l6 6-6 6"/></svg>
      <div class="topic-name">${escapeHtml(topic.name)}</div>
      <div class="progress-track"><div class="progress-fill" style="width:${pct(topic.solved, topic.total)}%"></div></div>
      <div class="progress-count">${topic.solved} / ${topic.total}</div>
    </div>
    <div class="subtopics"></div>
  `;
  el.querySelector('.topic-row').addEventListener('click', () => {
    el.classList.toggle('open');
    syncOpenState(openTopicIds, topic.id, el.classList.contains('open'));
  });
  const subContainer = el.querySelector('.subtopics');
  (topic.subtopics || []).forEach(sub => subContainer.appendChild(renderSubtopic(sub)));

  if (currentUser && document.getElementById('myListsOverview')) {
    const playlistBtn = document.createElement('button');
    playlistBtn.className = 'add-link-btn';
    playlistBtn.textContent = '+ Add this topic to playlist';
    playlistBtn.style.marginTop = '4px';
    playlistBtn.style.marginLeft = '40px';
    playlistBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      openAddToPlaylistModal(topic.id, null, null);
    });
    el.querySelector('.subtopics').appendChild(playlistBtn);
  }

  return el;
}

function renderSubtopic(sub) {
  const el = document.createElement('div');
  el.className = 'subtopic';
  if (openSubtopicIds.has(String(sub.id))) el.classList.add('open');
  const linkCount = countSubtopicLinks(sub);
  const problemCount = (sub.problems || []).length;
  const subtopicColor = getPlaylistColor(null, sub.id);
  el.innerHTML = `
    <div class="subtopic-row">
      <svg class="chevron" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 6l6 6-6 6"/></svg>
      <div class="subtopic-name">${escapeHtml(sub.name)}</div>
      ${subtopicColor ? `<span class="pattern-color-dot" style="background:${subtopicColor}"></span>` : ''}
      <div class="progress-track subtopic-progress"><div class="progress-fill" style="width:${pct(sub.solved, sub.total)}%"></div></div>
      <div class="progress-count">${sub.solved} / ${sub.total}</div>
    </div>
    <div class="subtopic-body">
      <div class="problem-table"></div>
    </div>
  `;
  el.querySelector('.subtopic-row').addEventListener('click', () => {
    el.classList.toggle('open');
    syncOpenState(openSubtopicIds, sub.id, el.classList.contains('open'));
  });

  const problemTable = el.querySelector('.problem-table');
  const problems = attachLegacyLinksToProblems(sub);
  problems.forEach(problem => problemTable.appendChild(renderProblemRow(problem, sub)));
  if (!problemCount) problemTable.remove();

  if (currentUser && document.getElementById('myListsOverview')) {
    const playlistBtn = document.createElement('button');
    playlistBtn.className = 'add-link-btn';
    playlistBtn.textContent = '+ Add this pattern to playlist';
    playlistBtn.style.marginTop = '6px';
    playlistBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      openAddToPlaylistModal(null, sub.id, null);
    });
    const subtopicBody = el.querySelector('.subtopic-body');
    if (subtopicBody) subtopicBody.appendChild(playlistBtn);
  }

  return el;
}

function renderProblemRow(problem, sub) {
  const el = document.createElement('div');
  el.className = 'problem-block';
  if (openProblemLinkIds.has(String(problem.id))) el.classList.add('links-open');
  const linkedQuestions = problem.linkedQuestions || [];
  const hasLinks = linkedQuestions.length > 0;
  const playlistColor = getPlaylistColor(problem.id, null);
  const hasPlaylistColor = !!playlistColor;
  el.innerHTML = `
    <div class="problem-row">
      <label class="problem-status">
        <input type="checkbox" ${problem.completed ? 'checked' : ''} />
      </label>
      <button class="problem-link-toggle ${hasLinks ? '' : 'empty'}" title="Open weekly contest links">
        <svg class="chevron" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 6l6 6-6 6"/></svg>
      </button>
      <div class="problem-title">${escapeHtml(problem.title)}</div>
      ${hasLinks ? `<span class="row-link-count">${linkedQuestions.length} weekly</span>` : ''}
      ${hasPlaylistColor ? `<span class="pattern-color-dot" style="background:${playlistColor}"></span>` : ''}
      <a class="problem-practice" href="${escapeAttr(problem.practice_url || '#')}" target="_blank" rel="noopener">Solve</a>
      <span class="difficulty difficulty-${escapeAttr(problem.difficulty || 'Other').toLowerCase()}">${escapeHtml(problem.difficulty || 'Other')}</span>
    </div>
    <div class="problem-linked-thread"></div>
  `;
  el.querySelector('.problem-status').addEventListener('click', e => e.stopPropagation());
  el.querySelector('input').addEventListener('change', async (e) => {
    e.stopPropagation();
    await updateProblemProgress(problem.id, e.target.checked);
  });
  const toggle = el.querySelector('.problem-link-toggle');
  toggle.addEventListener('click', (e) => {
    e.stopPropagation();
    el.classList.toggle('links-open');
    syncOpenState(openProblemLinkIds, problem.id, el.classList.contains('links-open'));
  });

  const thread = el.querySelector('.problem-linked-thread');
  const linkedTitle = document.createElement('div');
  linkedTitle.className = 'linked-title';
  linkedTitle.textContent = `Weekly contest / extra questions for ${problem.title}`;
  thread.appendChild(linkedTitle);
  linkedQuestions.forEach(lq => thread.appendChild(renderLinkedItem(lq)));

  const addBtn = document.createElement('button');
  addBtn.className = 'add-link-btn';
  addBtn.textContent = '+ Add related question';
  addBtn.addEventListener('click', (e) => {
    e.stopPropagation();
    openModal(sub, problem);
  });
  thread.appendChild(addBtn);

  if (currentUser && document.getElementById('myListsOverview')) {
    const playlistBtn = document.createElement('button');
    playlistBtn.className = 'add-link-btn';
    playlistBtn.textContent = '+ Add to playlist';
    playlistBtn.style.marginLeft = '8px';
    playlistBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      openAddToPlaylistModal(null, sub.id, problem.id);
    });
    thread.appendChild(playlistBtn);
  }

  if (hasPlaylistColor) {
    el.style.borderLeft = `3px solid ${playlistColor}`;
  }

  return el;
}

function renderLinkedItem(lq) {
  const el = document.createElement('div');
  el.className = 'linked-item';
  el.innerHTML = `
    <div class="linked-item-main">
      <a href="${escapeAttr(lq.url)}" target="_blank" rel="noopener">${escapeHtml(lq.title)}</a>
      <span class="linked-platform">${escapeHtml(lq.source_platform || 'Link')}</span>
      <button class="linked-preview" title="Preview inside dashboard">Preview</button>
      <button class="linked-remove" title="Remove">&times;</button>
    </div>
    ${lq.note ? `<div class="linked-note">${escapeHtml(lq.note)}</div>` : ''}
    <div class="linked-preview-frame">
      <iframe src="${escapeAttr(lq.url)}" title="${escapeAttr(lq.title)}"></iframe>
    </div>
  `;
  el.querySelector('.linked-preview').addEventListener('click', (e) => {
    e.stopPropagation();
    el.classList.toggle('preview-open');
  });
  el.querySelector('.linked-remove').addEventListener('click', async (e) => {
    e.stopPropagation();
    await removeLinkedQuestion(lq.id);
  });
  return el;
}

function pct(solved, total) {
  if (!total) return 0;
  return Math.round((solved / total) * 100);
}

function escapeHtml(str) {
  return String(str).replace(/[&<>"']/g, c => ({ '&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;' }[c]));
}
function escapeAttr(str) { return escapeHtml(str); }

// --- Modal / add link flow ---

const overlay = document.getElementById('modalOverlay');
const modalContext = document.getElementById('modalContext');

function openModal(sub, problem = null) {
  activeSubtopicId = sub.id;
  activeProblemId = problem ? problem.id : null;
  modalContext.textContent = problem
    ? `Attaching under: ${sub.name} -> ${problem.title}`
    : `Attaching under: ${sub.name}`;
  document.getElementById('linkTitle').value = '';
  document.getElementById('linkUrl').value = '';
  document.getElementById('linkNote').value = '';
  overlay.classList.add('open');
}

document.getElementById('cancelLink').addEventListener('click', () => overlay.classList.remove('open'));

document.getElementById('saveLink').addEventListener('click', async () => {
  const title = document.getElementById('linkTitle').value.trim();
  const url = document.getElementById('linkUrl').value.trim();
  const source_platform = document.getElementById('linkPlatform').value;
  const note = document.getElementById('linkNote').value.trim();
  if (!title || !url) return;

  try {
    const endpoint = activeProblemId
      ? `${API_BASE}/problems/${activeProblemId}/linked-questions`
      : `${API_BASE}/subtopics/${activeSubtopicId}/linked-questions`;
    const res = await apiFetch(endpoint, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ title, url, source_platform, note }),
    });
    if (!res.ok) throw new Error('save failed');
  } catch (e) {
    // Demo fallback: mutate in-memory data so the UI still reflects the add.
    const sub = findSubtopic(activeSubtopicId);
    if (sub && activeProblemId) {
      const problem = (sub.problems || []).find(p => p.id === activeProblemId);
      if (problem) {
        problem.linkedQuestions = problem.linkedQuestions || [];
        problem.linkedQuestions.push({ id: Date.now(), problem_id: activeProblemId, title, url, source_platform, note });
      }
    } else if (sub) {
      sub.linkedQuestions.push({ id: Date.now(), title, url, source_platform, note });
    }
  }

  overlay.classList.remove('open');
  await loadTree();
});

async function updateProblemProgress(id, completed) {
  try {
    const res = await apiFetch(`${API_BASE}/problems/${id}/progress`, {
      method: 'PATCH',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ completed }),
    });
    if (!res.ok) throw new Error('progress update failed');
  } catch (e) {
    for (const topic of treeData) {
      for (const sub of topic.subtopics || []) {
        const problem = (sub.problems || []).find(p => p.id === id);
        if (problem) problem.completed = completed;
      }
    }
  }
  await loadTree();
}

async function removeLinkedQuestion(id) {
  try {
    const res = await apiFetch(`${API_BASE}/linked-questions/${id}`, { method: 'DELETE' });
    if (!res.ok) throw new Error('delete failed');
  } catch (e) {
    for (const topic of treeData) {
      for (const sub of topic.subtopics) {
        sub.linkedQuestions = sub.linkedQuestions.filter(lq => lq.id !== id);
        for (const problem of sub.problems || []) {
          problem.linkedQuestions = (problem.linkedQuestions || []).filter(lq => lq.id !== id);
        }
      }
    }
  }
  await loadTree();
}

function findSubtopic(id) {
  for (const topic of treeData) {
    const found = (topic.subtopics || []).find(s => s.id === id);
    if (found) return found;
  }
  return null;
}

function attachLegacyLinksToProblems(sub) {
  const problems = (sub.problems || []).map(problem => ({
    ...problem,
    linkedQuestions: [...(problem.linkedQuestions || [])],
  }));
  const legacyLinks = (sub.linkedQuestions || []).filter(lq => !lq.problem_id);

  legacyLinks.forEach(lq => {
    const target = problems.find(problem => problem.title.toLowerCase() === sub.name.toLowerCase()) || problems[0];
    if (target) target.linkedQuestions.push(lq);
  });

  return problems;
}

function countSubtopicLinks(sub) {
  const directLinks = (sub.linkedQuestions || []).length;
  const problemLinks = (sub.problems || []).reduce(
    (total, problem) => total + (problem.linkedQuestions || []).length,
    0
  );
  return directLinks + problemLinks;
}

function syncOpenState(store, id, isOpen) {
  const key = String(id);
  if (isOpen) {
    store.add(key);
  } else {
    store.delete(key);
  }
}

function renderLinkSidebar() {
  const totalEl = document.getElementById('linkedTotal');
  const statsEl = document.getElementById('platformStats');
  const listEl = document.getElementById('linkedOverview');
  if (!totalEl || !statsEl || !listEl) return;

  const links = collectLinkedQuestions();
  const counts = links.reduce((acc, item) => {
    const platform = item.platform;
    acc[platform] = (acc[platform] || 0) + 1;
    return acc;
  }, {});

  totalEl.textContent = `${links.length} ${links.length === 1 ? 'link' : 'links'} added`;
  statsEl.innerHTML = '';
  listEl.innerHTML = '';

  if (!links.length) {
    statsEl.innerHTML = '<div class="platform-empty">No linked questions yet</div>';
    listEl.innerHTML = '<div class="sidebar-empty">Open any problem row and add a related question link from any website.</div>';
    return;
  }

  Object.entries(counts)
    .sort((a, b) => b[1] - a[1] || a[0].localeCompare(b[0]))
    .forEach(([platform, count]) => {
      const stat = document.createElement('div');
      stat.className = 'platform-stat';
      stat.innerHTML = `
        <span>${escapeHtml(platform)}</span>
        <strong>${count}</strong>
      `;
      statsEl.appendChild(stat);
    });

  groupLinksByTopic(links).forEach(group => {
    const topicGroup = document.createElement('section');
    topicGroup.className = 'sidebar-topic-group';
    topicGroup.innerHTML = `
      <div class="sidebar-topic-heading">
        <span>${escapeHtml(group.topicName)}</span>
        <strong>${group.links.length}</strong>
      </div>
    `;

    group.links.forEach(item => {
      const row = document.createElement('a');
      row.className = 'sidebar-link-item';
      row.href = item.url || '#';
      row.target = '_blank';
      row.rel = 'noopener';
      row.innerHTML = `
        <div class="sidebar-link-top">
          <span>${escapeHtml(item.title)}</span>
          <em>${escapeHtml(item.platform)}</em>
        </div>
        <div class="sidebar-path">${escapeHtml(item.subtopicName)}${item.problemTitle ? ` / ${escapeHtml(item.problemTitle)}` : ''}</div>
      `;
      topicGroup.appendChild(row);
    });

    listEl.appendChild(topicGroup);
  });
}

function collectLinkedQuestions() {
  const links = [];
  for (const topic of treeData) {
    for (const sub of topic.subtopics || []) {
      for (const link of sub.linkedQuestions || []) {
        links.push({
          ...link,
          topicName: topic.name,
          subtopicName: sub.name,
          problemTitle: '',
          platform: getLinkPlatform(link),
        });
      }
      for (const problem of sub.problems || []) {
        for (const link of problem.linkedQuestions || []) {
          links.push({
            ...link,
            topicName: topic.name,
            subtopicName: sub.name,
            problemTitle: problem.title,
            platform: getLinkPlatform(link),
          });
        }
      }
    }
  }
  return links;
}

function normalizePlatform(platform) {
  const raw = String(platform || 'Other').trim();
  const compact = raw.toLowerCase().replace(/[^a-z]/g, '');
  if (compact === 'leetcode') return 'LeetCode';
  if (compact === 'geeksforgeeks' || compact === 'gfg' || compact === 'geekforgeeks') return 'GeeksforGeeks';
  if (compact === 'codeforces') return 'Codeforces';
  if (compact === 'codechef') return 'CodeChef';
  return raw || 'Other';
}

function getLinkPlatform(link) {
  const fromSelect = normalizePlatform(link.source_platform);
  if (fromSelect !== 'Other') return fromSelect;

  try {
    const host = new URL(link.url).hostname.replace(/^www\./, '');
    const domain = host.split('.').slice(-2).join('.');
    const known = {
      'leetcode.com': 'LeetCode',
      'geeksforgeeks.org': 'GeeksforGeeks',
      'codeforces.com': 'Codeforces',
      'codechef.com': 'CodeChef',
      'naukri.com': 'Code360',
      'codingninjas.com': 'Code360',
      'takeuforward.org': 'TakeUForward',
      'hackerrank.com': 'HackerRank',
      'hackerearth.com': 'HackerEarth',
      'atcoder.jp': 'AtCoder',
      'interviewbit.com': 'InterviewBit',
    };
    return known[domain] || host;
  } catch (e) {
    return fromSelect;
  }
}

function groupLinksByTopic(links) {
  const groups = new Map();
  links.forEach(link => {
    if (!groups.has(link.topicName)) {
      groups.set(link.topicName, { topicName: link.topicName, links: [] });
    }
    groups.get(link.topicName).links.push(link);
  });
  return [...groups.values()];
}

async function apiFetch(url, options = {}) {
  if (!currentUser) throw new Error('Login required');
  let token = '';
  try {
    token = await withTimeout(currentUser.getIdToken(), 5000, 'Timed out while reading Firebase login token');
  } catch (e) {
    console.warn(e.message);
  }

  const controller = new AbortController();
  const timeoutId = setTimeout(() => controller.abort(), 12000);
  const response = await fetch(url, {
    ...options,
    signal: controller.signal,
    headers: {
      ...(options.headers || {}),
      ...(token ? { Authorization: `Bearer ${token}` } : {}),
      'X-Firebase-Uid': currentUser.uid,
      'X-User-Email': currentUser.email || '',
      'X-User-Name': currentUser.displayName || '',
    },
  });
  clearTimeout(timeoutId);
  return response;
}

function withTimeout(promise, ms, message) {
  return Promise.race([
    promise,
    new Promise((_, reject) => setTimeout(() => reject(new Error(message)), ms)),
  ]);
}

function setupAuthUi() {
  document.getElementById('closeAuth').addEventListener('click', closeAuthPanel);

  document.getElementById('googleLogin').addEventListener('click', async () => {
    clearAuthError();
    const googleBtn = document.getElementById('googleLogin');
    googleBtn.disabled = true;
    googleBtn.textContent = 'Opening Google...';
    try {
      await auth.setPersistence(firebase.auth.Auth.Persistence.LOCAL);
      const provider = new firebase.auth.GoogleAuthProvider();
      provider.setCustomParameters({ prompt: 'select_account' });
      await auth.signInWithPopup(provider);
    } catch (e) {
      if (['auth/popup-blocked', 'auth/popup-closed-by-user', 'auth/cancelled-popup-request'].includes(e.code)) {
        try {
          const provider = new firebase.auth.GoogleAuthProvider();
          provider.setCustomParameters({ prompt: 'select_account' });
          await auth.signInWithRedirect(provider);
          return;
        } catch (redirectError) {
          showAuthError(formatAuthError(redirectError));
        }
      } else {
        showAuthError(formatAuthError(e));
      }
      googleBtn.disabled = false;
      googleBtn.textContent = 'Continue with Google';
    }
  });

  document.getElementById('logoutBtn').addEventListener('click', async () => {
    if (currentUser) {
      await auth.signOut();
    } else {
      openAuthPanel();
    }
  });

  const footerLogin = document.getElementById('footerLogin');
  if (footerLogin) footerLogin.addEventListener('click', openAuthPanel);

  const contactEmail = document.getElementById('contactEmail');
  if (contactEmail) {
    contactEmail.addEventListener('click', async () => {
      const email = contactEmail.dataset.email || 'personusage123@gmail.com';
      try {
        if (navigator.clipboard) {
          await navigator.clipboard.writeText(email);
          contactEmail.textContent = 'Email copied';
        } else {
          contactEmail.textContent = email;
        }
      } catch (e) {
        contactEmail.textContent = email;
      }
      window.clearTimeout(contactEmail.resetTimer);
      contactEmail.resetTimer = window.setTimeout(() => {
        contactEmail.textContent = 'Contact us';
      }, 2200);
    });
  }

  auth.getRedirectResult().catch(e => {
    showAuthError(formatAuthError(e));
  });

  auth.onAuthStateChanged(async user => {
    currentUser = user;
    if (user) {
      updateAuthState(user);
      await loadTree();
    } else {
      updateAuthState(null);
      openAuthPanel();
      await loadTree();
    }
  });
}

function updateAuthState(user, options = {}) {
  const pendingName = !!options.pendingName;
  document.body.classList.toggle('logged-in', !!user && !pendingName);
  if (!pendingName) document.body.classList.remove('show-auth');
  const googleBtn = document.getElementById('googleLogin');
  const authActionBtn = document.getElementById('logoutBtn');
  if (googleBtn) {
    googleBtn.disabled = false;
    googleBtn.textContent = 'Continue with Google';
  }
  const nameEl = document.getElementById('authUserName');
  if (nameEl) {
    nameEl.textContent = user ? (user.displayName || user.email || 'Signed in') : 'Not signed in';
  }
  if (authActionBtn) {
    authActionBtn.textContent = user ? 'Logout' : 'Sign in';
  }
  const footerLogin = document.getElementById('footerLogin');
  if (footerLogin) footerLogin.textContent = user ? 'Signed in' : 'Sign in';
}

function openAuthPanel() {
  clearAuthError();
  document.body.classList.add('show-auth');
}

function closeAuthPanel() {
  document.body.classList.remove('show-auth');
}

function formatAuthError(error) {
  if (error.code === 'auth/popup-blocked') {
    return 'Google popup was blocked. Allow popups for localhost or open the app in Chrome/Edge.';
  }
  if (error.code === 'auth/unauthorized-domain') {
    return 'Firebase blocked this domain. Add localhost in Firebase Authentication authorized domains.';
  }
  return error.message || 'Sign in failed. Please try again.';
}

function showAuthError(message) {
  const errorEl = document.getElementById('authError');
  if (errorEl) errorEl.textContent = message;
}

function clearAuthError() {
  const errorEl = document.getElementById('authError');
  if (errorEl) errorEl.textContent = '';
}

// --- Playlists ---

let playlistsData = [];
let activePlaylistItemId = null;

async function loadPlaylists() {
  if (!currentUser) {
    playlistsData = [];
    renderMyListsSidebar();
    return;
  }
  try {
    const res = await apiFetch('/api/playlists/with-items');
    if (!res.ok) throw new Error('Failed to load playlists');
    const data = await res.json();
    playlistsData = data;
  } catch (e) {
    console.error('Could not load playlists.', e);
    playlistsData = [];
  }
  renderMyListsSidebar();
}

function renderMyListsSidebar() {
  const container = document.getElementById('myListsOverview');
  if (!container) return;
  container.innerHTML = '';
  if (!playlistsData.length) {
    container.innerHTML = '<div class="sidebar-empty">No playlists yet. Create one to organize your practice.</div>';
    return;
  }
  playlistsData.forEach(playlist => {
    const item = document.createElement('div');
    item.className = 'mylists-item';
    item.style.borderLeftColor = playlist.color || '#3ddc97';
    item.innerHTML = `
      <div class="mylists-item-header">
        <span class="mylists-item-name" style="color:${playlist.color || '#3ddc97'}">${escapeHtml(playlist.name)}</span>
        <span class="mylists-item-count">${playlist.items ? playlist.items.length : 0}</span>
      </div>
      <div class="mylists-item-actions">
        <button class="btn btn-sm mylists-view-btn" data-id="${playlist.id}">View</button>
        <button class="btn btn-sm mylists-delete-btn" data-id="${playlist.id}" data-name="${escapeAttr(playlist.name)}">Delete</button>
      </div>
    `;
    item.querySelector('.mylists-view-btn').addEventListener('click', () => openPlaylistDetail(playlist.id));
    item.querySelector('.mylists-delete-btn').addEventListener('click', async (e) => {
      e.stopPropagation();
      const btn = e.target;
      if (!confirm(`Delete playlist "${btn.dataset.name}"?`)) return;
      await deletePlaylist(btn.dataset.id);
    });
    container.appendChild(item);
  });
}

function openPlaylistDetail(playlistId) {
  const playlist = playlistsData.find(p => p.id === playlistId);
  if (!playlist) return;
  const titleEl = document.getElementById('playlistDetailTitle');
  const subEl = document.getElementById('playlistDetailSub');
  const itemsEl = document.getElementById('playlistDetailItems');
  if (titleEl) titleEl.textContent = playlist.name;
  if (subEl) subEl.textContent = `${playlist.items ? playlist.items.length : 0} items`;
  if (!itemsEl) return;
  itemsEl.innerHTML = '';
  if (!playlist.items || !playlist.items.length) {
    itemsEl.innerHTML = '<div class="sidebar-empty">No items in this playlist yet.</div>';
  } else {
    playlist.items.forEach(item => {
      const row = document.createElement('div');
      row.className = 'playlist-detail-item';
      row.style.borderLeftColor = playlist.color || '#3ddc97';
      const topicName = item.topic_name || '';
      const subtopicName = item.subtopic_name || '';
      const problemTitle = item.problem_title || '';
      row.innerHTML = `
        <div class="playlist-detail-item-info">
          <span class="playlist-detail-topic">${escapeHtml(topicName)}</span>
          ${subtopicName ? `<span class="playlist-detail-subtopic">${escapeHtml(subtopicName)}</span>` : ''}
          ${problemTitle ? `<span class="playlist-detail-problem">${escapeHtml(problemTitle)}</span>` : ''}
        </div>
        <button class="btn btn-sm playlist-remove-item" data-id="${item.id}">Remove</button>
      `;
      row.querySelector('.playlist-remove-item').addEventListener('click', async (e) => {
        e.stopPropagation();
        await removePlaylistItem(item.id, playlistId);
      });
      itemsEl.appendChild(row);
    });
  }
  document.getElementById('playlistDetailModal').classList.add('open');
}

const closePlaylistDetailBtn = document.getElementById('closePlaylistDetail');
if (closePlaylistDetailBtn) closePlaylistDetailBtn.addEventListener('click', () => {
  document.getElementById('playlistDetailModal').classList.remove('open');
});

async function createPlaylist() {
  const name = document.getElementById('playlistName').value.trim();
  const color = document.getElementById('playlistColor').value;
  if (!name) return;
  try {
    const res = await apiFetch('/api/playlists', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ name, color }),
    });
    if (!res.ok) throw new Error('Failed to create playlist');
    document.getElementById('playlistName').value = '';
    document.getElementById('playlistModal').classList.remove('open');
    await loadPlaylists();
  } catch (e) {
    console.error('Failed to create playlist', e);
  }
}

async function deletePlaylist(id) {
  try {
    const res = await apiFetch(`/api/playlists/${id}`, { method: 'DELETE' });
    if (!res.ok) throw new Error('Failed to delete playlist');
    await loadPlaylists();
  } catch (e) {
    console.error('Failed to delete playlist', e);
  }
}

async function addToPlaylist(playlistId, topicId, subtopicId, problemId) {
  try {
    const res = await apiFetch(`/api/playlists/${playlistId}/items`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ topic_id: topicId || null, subtopic_id: subtopicId || null, problem_id: problemId || null, order_index: 0 }),
    });
    if (!res.ok) throw new Error('Failed to add item');
    document.getElementById('addToPlaylistModal').classList.remove('open');
    await loadPlaylists();
  } catch (e) {
    console.error('Failed to add to playlist', e);
  }
}

async function removePlaylistItem(itemId, playlistId) {
  try {
    const res = await apiFetch(`/api/playlists/items/${itemId}`, { method: 'DELETE' });
    if (!res.ok) throw new Error('Failed to remove item');
    await loadPlaylists();
    const detailModal = document.getElementById('playlistDetailModal');
    if (detailModal && detailModal.classList.contains('open')) {
      openPlaylistDetail(playlistId);
    }
  } catch (e) {
    console.error('Failed to remove playlist item', e);
  }
}

function openAddToPlaylistModal(topicId, subtopicId, problemId) {
  const select = document.getElementById('addToPlaylistSelect');
  const contextEl = document.getElementById('addToPlaylistContext');
  if (!select || !contextEl) return;
  select.innerHTML = '';
  if (!playlistsData.length) {
    select.innerHTML = '<option>No playlists yet</option>';
    contextEl.textContent = 'Create a playlist first to add items.';
  } else {
    playlistsData.forEach(p => {
      const opt = document.createElement('option');
      opt.value = p.id;
      opt.textContent = p.name;
      select.appendChild(opt);
    });
    const topicName = topicId ? (findTopic(topicId)?.name || '') : '';
    const subtopicName = subtopicId ? (findSubtopicInTree(subtopicId)?.name || '') : '';
    const problemName = problemId ? (findProblemInTree(problemId)?.title || '') : '';
    contextEl.textContent = [topicName, subtopicName, problemName].filter(Boolean).join(' > ');
  }
  activePlaylistItemId = { topic_id: topicId || null, subtopic_id: subtopicId || null, problem_id: problemId || null };
  document.getElementById('addToPlaylistModal').classList.add('open');
}

const createPlaylistBtn = document.getElementById('createPlaylistBtn');
if (createPlaylistBtn) createPlaylistBtn.addEventListener('click', () => {
  document.getElementById('playlistName').value = '';
  document.getElementById('playlistColor').value = '#3ddc97';
  document.getElementById('playlistModal').classList.add('open');
});

const cancelPlaylistBtn = document.getElementById('cancelPlaylist');
if (cancelPlaylistBtn) cancelPlaylistBtn.addEventListener('click', () => {
  document.getElementById('playlistModal').classList.remove('open');
});

const savePlaylistBtn = document.getElementById('savePlaylist');
if (savePlaylistBtn) savePlaylistBtn.addEventListener('click', createPlaylist);

const cancelAddToPlaylistBtn = document.getElementById('cancelAddToPlaylist');
if (cancelAddToPlaylistBtn) cancelAddToPlaylistBtn.addEventListener('click', () => {
  document.getElementById('addToPlaylistModal').classList.remove('open');
});

const confirmAddToPlaylistBtn = document.getElementById('confirmAddToPlaylist');
if (confirmAddToPlaylistBtn) confirmAddToPlaylistBtn.addEventListener('click', () => {
  const select = document.getElementById('addToPlaylistSelect');
  const playlistId = select ? select.value : null;
  if (!playlistId || !activePlaylistItemId) return;
  addToPlaylist(parseInt(playlistId), activePlaylistItemId.topic_id, activePlaylistItemId.subtopic_id, activePlaylistItemId.problem_id);
});

function findTopic(id) {
  for (const topic of treeData) {
    if (topic.id === id) return topic;
  }
  return null;
}

function findSubtopicInTree(id) {
  for (const topic of treeData) {
    for (const sub of topic.subtopics || []) {
      if (sub.id === id) return sub;
    }
  }
  return null;
}

function findProblemInTree(id) {
  for (const topic of treeData) {
    for (const sub of topic.subtopics || []) {
      for (const problem of sub.problems || []) {
        if (problem.id === id) return problem;
      }
    }
  }
  return null;
}

function getPlaylistColor(problemId, subtopicId) {
  for (const playlist of playlistsData) {
    const color = playlist.color || '#3ddc97';
    for (const item of playlist.items || []) {
      if (problemId && item.problem_id === problemId) return color;
      if (subtopicId && item.subtopic_id === subtopicId && !item.problem_id) return color;
    }
  }
  return null;
}

setupAuthUi();
