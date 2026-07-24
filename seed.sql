-- Sample seed matching the topics you already have set up

INSERT INTO topics (name, order_index) VALUES
  ('Recursion [PatternWise]', 1),
  ('Bit Manipulation [Concepts & Problems]', 2),
  ('Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]', 3),
  ('Sliding Window & Two Pointer Combined Problems', 4),
  ('Heaps [Learning, Medium, Hard Problems]', 5),
  ('Greedy Algorithms [Easy, Medium/Hard]', 6),
  ('Binary Trees [Traversals, Medium and Hard Problems]', 7),
  ('Binary Search Trees [Concept and Problems]', 8),
  ('Graphs [Concepts & Problems]', 9),
  ('Dynamic Programming [Patterns and Problems]', 10);

-- Subtopics under Greedy Algorithms, matching the Striver-style sections
INSERT INTO subtopics (topic_id, name, order_index)
SELECT id, 'Easy Problems', 1 FROM topics WHERE name = 'Greedy Algorithms [Easy, Medium/Hard]';
INSERT INTO subtopics (topic_id, name, order_index)
SELECT id, 'Medium/Hard', 2 FROM topics WHERE name = 'Greedy Algorithms [Easy, Medium/Hard]';

-- Easy Greedy problems
INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Assign Cookies', 'Easy', 'https://leetcode.com/problems/assign-cookies/', 1
FROM subtopics WHERE name = 'Easy Problems';

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Lemonade Change', 'Easy', 'https://leetcode.com/problems/lemonade-change/', 2
FROM subtopics WHERE name = 'Easy Problems';

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Jump Game - I', 'Easy', 'https://leetcode.com/problems/jump-game/', 3
FROM subtopics WHERE name = 'Easy Problems';

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Valid Parenthesis String', 'Easy', 'https://leetcode.com/problems/valid-parenthesis-string/', 4
FROM subtopics WHERE name = 'Easy Problems';

-- Medium/Hard Greedy problems
INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'N meetings in one room', 'Medium', NULL, 1
FROM subtopics WHERE name = 'Medium/Hard';

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Jump Game II', 'Medium', 'https://leetcode.com/problems/jump-game-ii/', 2
FROM subtopics WHERE name = 'Medium/Hard';

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Minimum number of platforms required for a railway', 'Medium', NULL, 3
FROM subtopics WHERE name = 'Medium/Hard';

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Job sequencing Problem', 'Medium', NULL, 4
FROM subtopics WHERE name = 'Medium/Hard';

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Candy', 'Hard', 'https://leetcode.com/problems/candy/', 5
FROM subtopics WHERE name = 'Medium/Hard';

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Shortest Job First', 'Medium', NULL, 6
FROM subtopics WHERE name = 'Medium/Hard';

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Program for Least Recently Used (LRU) Page Replacement Algorithm', 'Medium', NULL, 7
FROM subtopics WHERE name = 'Medium/Hard';

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Insert Interval', 'Medium', 'https://leetcode.com/problems/insert-interval/', 8
FROM subtopics WHERE name = 'Medium/Hard';

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Merge Intervals', 'Medium', 'https://leetcode.com/problems/merge-intervals/', 9
FROM subtopics WHERE name = 'Medium/Hard';

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Non-overlapping Intervals', 'Medium', 'https://leetcode.com/problems/non-overlapping-intervals/', 10
FROM subtopics WHERE name = 'Medium/Hard';

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT id, 'Fractional Knapsack Problem', 'Medium', NULL, 11
FROM subtopics WHERE name = 'Medium/Hard';

-- Subtopics under Dynamic Programming, matching your second screenshot
INSERT INTO subtopics (topic_id, name, order_index)
SELECT id, unnest(ARRAY['Introduction to DP','1D DP','2D/3D DP and DP on Grids','DP on Subsequences','DP on Strings','DP on Stocks','DP on LIS','MCM DP | Partition DP','DP on Squares']),
       unnest(ARRAY[1,2,3,4,5,6,7,8,9])
FROM topics WHERE name = 'Dynamic Programming [Patterns and Problems]';

-- Example: attaching today's weekly-contest question under the Merge Intervals problem row
INSERT INTO linked_questions (subtopic_id, problem_id, title, url, source_platform, note)
SELECT p.subtopic_id, p.id, 'Weekly Contest - Merge Overlapping Events', 'https://leetcode.com/problems/example', 'LeetCode',
       'Same merge-intervals pattern as the sheet problems'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
WHERE s.name = 'Medium/Hard'
  AND p.title = 'Merge Intervals';
