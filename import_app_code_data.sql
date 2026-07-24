-- Generated from C:/Users/abhir/Downloads/app code.txt
-- Run from this project folder:
-- & "C:\Program Files\PostgreSQL\YOUR_VERSION\bin\psql.exe" -U postgres -d dsa_tracker -f import_app_code_data.sql

BEGIN;

ALTER TABLE linked_questions
ADD COLUMN IF NOT EXISTS problem_id INTEGER REFERENCES problems(id) ON DELETE CASCADE;

CREATE INDEX IF NOT EXISTS idx_linked_problem ON linked_questions(problem_id);

INSERT INTO topics (name, order_index)
SELECT 'Solve Problems on Arrays [Easy -> Medium -> Hard]', 1
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Easy Problems', 1
FROM topics t
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Easy Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Largest Element in an Array', 'Easy', 'https://leetcode.com/problems/largest-number-at-least-twice-of-others/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Largest Element in an Array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Largest Element in an Array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Second Largest Element', 'Easy', NULL, 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Second Largest Element'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Second Largest Element'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Check if Array is Sorted', 'Easy', NULL, 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Check if Array is Sorted'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Check if Array is Sorted'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Remove Duplicates from Sorted Array', 'Easy', 'https://leetcode.com/problems/remove-duplicates-from-sorted-array/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Remove Duplicates from Sorted Array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Remove Duplicates from Sorted Array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Left Rotate Array by One', 'Easy', NULL, 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Left Rotate Array by One'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Left Rotate Array by One'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Left Rotate Array by D Places', 'Easy', NULL, 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Left Rotate Array by D Places'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Left Rotate Array by D Places'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Move Zeroes', 'Easy', 'https://leetcode.com/problems/move-zeroes/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Move Zeroes'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Move Zeroes'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Linear Search', 'Easy', NULL, 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Linear Search'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Linear Search'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Union of Two Sorted Arrays', 'Easy', NULL, 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Union of Two Sorted Arrays'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Union of Two Sorted Arrays'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Missing Number', 'Easy', 'https://leetcode.com/problems/missing-number/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Missing Number'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Missing Number'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Maximum Consecutive Ones', 'Easy', 'https://leetcode.com/problems/max-consecutive-ones/', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Maximum Consecutive Ones'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Maximum Consecutive Ones'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Single Number', 'Easy', 'https://leetcode.com/problems/single-number/', 12
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Single Number'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Single Number'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Subarray with Given Sum', 'Easy', NULL, 13
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Subarray with Given Sum'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Longest Subarray with Given Sum'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Two Sum', 'Easy', 'https://leetcode.com/problems/two-sum/', 14
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Two Sum'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Easy Problems' AND p.title = 'Two Sum'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Medium Problems', 2
FROM topics t
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Medium Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Sort an array of 0s, 1s and 2s', 'Medium', 'https://leetcode.com/problems/sort-colors/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Sort an array of 0s, 1s and 2s'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Sort an array of 0s, 1s and 2s'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Majority Element (> n/2 times)', 'Medium', 'https://leetcode.com/problems/majority-element/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Majority Element (> n/2 times)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Majority Element (> n/2 times)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Kadane''s Algorithm', 'Medium', 'https://leetcode.com/problems/maximum-subarray/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Kadane''s Algorithm'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Kadane''s Algorithm'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Best Time to Buy and Sell Stock', 'Medium', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Best Time to Buy and Sell Stock'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Best Time to Buy and Sell Stock'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Rearrange Array Elements by Sign', 'Medium', 'https://leetcode.com/problems/rearrange-array-elements-by-sign/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Rearrange Array Elements by Sign'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Rearrange Array Elements by Sign'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Next Permutation', 'Medium', 'https://leetcode.com/problems/next-permutation/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Next Permutation'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Next Permutation'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Leaders in an Array', 'Medium', 'https://practice.geeksforgeeks.org/problems/leaders-in-an-array-1587115620/1', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Leaders in an Array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Leaders in an Array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Consecutive Sequence', 'Medium', 'https://leetcode.com/problems/longest-consecutive-sequence/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Consecutive Sequence'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Longest Consecutive Sequence'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Set Matrix Zeroes', 'Medium', 'https://leetcode.com/problems/set-matrix-zeroes/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Set Matrix Zeroes'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Set Matrix Zeroes'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Rotate Matrix by 90 Degrees', 'Medium', 'https://leetcode.com/problems/rotate-image/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Rotate Matrix by 90 Degrees'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Rotate Matrix by 90 Degrees'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Spiral Matrix', 'Medium', 'https://leetcode.com/problems/spiral-matrix/', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Spiral Matrix'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Spiral Matrix'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Subarrays with Given Sum', 'Medium', 'https://leetcode.com/problems/subarray-sum-equals-k/', 12
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Subarrays with Given Sum'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Count Subarrays with Given Sum'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Binary Subarrays With Sum', 'https://leetcode.com/problems/binary-subarrays-with-sum/', 'LeetCode', 'Same prefix-sum + hashmap pattern'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Count Subarrays with Given Sum'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/binary-subarrays-with-sum/' AND lq.title = 'Binary Subarrays With Sum'
  );

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Continuous Subarray Sum', 'https://leetcode.com/problems/continuous-subarray-sum/', 'LeetCode', 'Prefix-sum based follow-up'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Count Subarrays with Given Sum'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/continuous-subarray-sum/' AND lq.title = 'Continuous Subarray Sum'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Pascal''s Triangle', 'Medium', 'https://leetcode.com/problems/pascals-triangle/', 13
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Pascal''s Triangle'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Pascal''s Triangle'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Majority Element II (> n/3 times)', 'Medium', 'https://leetcode.com/problems/majority-element-ii/', 14
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Majority Element II (> n/3 times)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Medium Problems' AND p.title = 'Majority Element II (> n/3 times)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Hard Problems', 3
FROM topics t
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Hard Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, '3 Sum', 'Hard', 'https://leetcode.com/problems/3sum/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = '3 Sum'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = '3 Sum'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, '3Sum Closest', 'https://leetcode.com/problems/3sum-closest/', 'LeetCode', 'Two pointers variation of 3Sum'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = '3 Sum'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/3sum-closest/' AND lq.title = '3Sum Closest'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, '4 Sum', 'Hard', 'https://leetcode.com/problems/4sum/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = '4 Sum'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = '4 Sum'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, '4Sum II', 'https://leetcode.com/problems/4sum-ii/', 'LeetCode', 'HashMap based follow-up'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = '4 Sum'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/4sum-ii/' AND lq.title = '4Sum II'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Largest Subarray with Sum 0', 'Hard', 'https://practice.geeksforgeeks.org/problems/largest-subarray-with-0-sum/1', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Largest Subarray with Sum 0'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Largest Subarray with Sum 0'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Subarrays with XOR K', 'Hard', 'https://www.geeksforgeeks.org/count-number-subarrays-given-xor/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Subarrays with XOR K'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Count Subarrays with XOR K'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Merge Overlapping Intervals', 'Hard', 'https://leetcode.com/problems/merge-intervals/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Merge Overlapping Intervals'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Merge Overlapping Intervals'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Insert Interval', 'https://leetcode.com/problems/insert-interval/', 'LeetCode', 'Classic follow-up'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Merge Overlapping Intervals'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/insert-interval/' AND lq.title = 'Insert Interval'
  );

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Non-overlapping Intervals', 'https://leetcode.com/problems/non-overlapping-intervals/', 'LeetCode', 'Greedy interval problem'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Merge Overlapping Intervals'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/non-overlapping-intervals/' AND lq.title = 'Non-overlapping Intervals'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Merge Two Sorted Arrays Without Extra Space', 'Hard', 'https://leetcode.com/problems/merge-sorted-array/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Merge Two Sorted Arrays Without Extra Space'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Merge Two Sorted Arrays Without Extra Space'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find the Repeating and Missing Number', 'Hard', 'https://leetcode.com/problems/set-mismatch/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find the Repeating and Missing Number'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Find the Repeating and Missing Number'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Inversions', 'Hard', 'https://practice.geeksforgeeks.org/problems/inversion-of-array-1587115620/1', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Inversions'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Count Inversions'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Reverse Pairs', 'https://leetcode.com/problems/reverse-pairs/', 'LeetCode', 'Merge Sort based variation'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Count Inversions'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/reverse-pairs/' AND lq.title = 'Reverse Pairs'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Reverse Pairs', 'Hard', 'https://leetcode.com/problems/reverse-pairs/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Reverse Pairs'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Reverse Pairs'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Maximum Product Subarray', 'Hard', 'https://leetcode.com/problems/maximum-product-subarray/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Maximum Product Subarray'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Maximum Product Subarray'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Reverse Pairs Using Merge Sort', 'Hard', 'https://leetcode.com/problems/reverse-pairs/', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Reverse Pairs Using Merge Sort'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Count Reverse Pairs Using Merge Sort'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Median of Two Sorted Arrays', 'Hard', 'https://leetcode.com/problems/median-of-two-sorted-arrays/', 12
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Median of Two Sorted Arrays'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Median of Two Sorted Arrays'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'K-th Element of Two Sorted Arrays', 'https://practice.geeksforgeeks.org/problems/k-th-element-of-two-sorted-array1317/1', 'GeeksforGeeks', 'Binary Search extension'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Solve Problems on Arrays [Easy -> Medium -> Hard]' AND s.name = 'Hard Problems' AND p.title = 'Median of Two Sorted Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://practice.geeksforgeeks.org/problems/k-th-element-of-two-sorted-array1317/1' AND lq.title = 'K-th Element of Two Sorted Arrays'
  );

INSERT INTO topics (name, order_index)
SELECT 'Binary Search [1D, 2D Arrays, Search Space]', 2
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Binary Search [1D, 2D Arrays, Search Space]');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'BS on 1D Arrays', 1
FROM topics t
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'BS on 1D Arrays'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Search X in Sorted Array', 'Easy', 'https://leetcode.com/problems/binary-search/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 1D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Search X in Sorted Array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Search X in Sorted Array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Lower Bound', 'Easy', 'https://www.geeksforgeeks.org/implement-lower-bound/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 1D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Lower Bound'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Lower Bound'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Upper Bound', 'Easy', 'https://www.geeksforgeeks.org/implement-upper-bound/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 1D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Upper Bound'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Upper Bound'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Search Insert Position', 'Easy', 'https://leetcode.com/problems/search-insert-position/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 1D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Search Insert Position'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Search Insert Position'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Floor and Ceil in Sorted Array', 'Easy', 'https://practice.geeksforgeeks.org/problems/ceil-the-floor2802/1', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 1D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Floor and Ceil in Sorted Array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Floor and Ceil in Sorted Array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'First and Last Occurrence of an Element', 'Easy', 'https://leetcode.com/problems/find-first-and-last-position-of-element-in-sorted-array/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 1D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'First and Last Occurrence of an Element'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'First and Last Occurrence of an Element'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Occurrences in a Sorted Array', 'Easy', 'https://practice.geeksforgeeks.org/problems/number-of-occurrence2259/1', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 1D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Occurrences in a Sorted Array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Count Occurrences in a Sorted Array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Search in Rotated Sorted Array I', 'Medium', 'https://leetcode.com/problems/search-in-rotated-sorted-array/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 1D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Search in Rotated Sorted Array I'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Search in Rotated Sorted Array I'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Search in Rotated Sorted Array II', 'https://leetcode.com/problems/search-in-rotated-sorted-array-ii/', 'LeetCode', 'Duplicate elements variation'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Search in Rotated Sorted Array I'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/search-in-rotated-sorted-array-ii/' AND lq.title = 'Search in Rotated Sorted Array II'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Search in Rotated Sorted Array II', 'Medium', 'https://leetcode.com/problems/search-in-rotated-sorted-array-ii/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 1D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Search in Rotated Sorted Array II'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Search in Rotated Sorted Array II'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find Minimum in Rotated Sorted Array', 'Easy', 'https://leetcode.com/problems/find-minimum-in-rotated-sorted-array/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 1D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find Minimum in Rotated Sorted Array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Find Minimum in Rotated Sorted Array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find Out How Many Times the Array is Rotated', 'Easy', 'https://practice.geeksforgeeks.org/problems/rotation4723/1', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 1D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find Out How Many Times the Array is Rotated'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Find Out How Many Times the Array is Rotated'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Single Element in a Sorted Array', 'Medium', 'https://leetcode.com/problems/single-element-in-a-sorted-array/', 12
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 1D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Single Element in a Sorted Array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Single Element in a Sorted Array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find Peak Element', 'Medium', 'https://leetcode.com/problems/find-peak-element/', 13
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 1D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find Peak Element'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Find Peak Element'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Peak Index in a Mountain Array', 'https://leetcode.com/problems/peak-index-in-a-mountain-array/', 'LeetCode', 'Binary Search variation'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Find Peak Element'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/peak-index-in-a-mountain-array/' AND lq.title = 'Peak Index in a Mountain Array'
  );

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Find Peak Element II', 'https://leetcode.com/problems/find-a-peak-element-ii/', 'LeetCode', '2D Peak Element'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 1D Arrays' AND p.title = 'Find Peak Element'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/find-a-peak-element-ii/' AND lq.title = 'Find Peak Element II'
  );

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'BS on Answers', 2
FROM topics t
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'BS on Answers'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find Square Root of a Number', 'Medium', 'https://leetcode.com/problems/sqrtx/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find Square Root of a Number'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Find Square Root of a Number'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find Nth Root of a Number', 'Medium', 'https://www.geeksforgeeks.org/nth-root-of-a-number-using-binary-search/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find Nth Root of a Number'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Find Nth Root of a Number'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Koko Eating Bananas', 'Medium', 'https://leetcode.com/problems/koko-eating-bananas/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Koko Eating Bananas'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Koko Eating Bananas'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum Days to Make M Bouquets', 'Medium', 'https://leetcode.com/problems/minimum-number-of-days-to-make-m-bouquets/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum Days to Make M Bouquets'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Minimum Days to Make M Bouquets'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find the Smallest Divisor Given a Threshold', 'Medium', 'https://leetcode.com/problems/find-the-smallest-divisor-given-a-threshold/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find the Smallest Divisor Given a Threshold'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Find the Smallest Divisor Given a Threshold'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Capacity to Ship Packages Within D Days', 'Medium', 'https://leetcode.com/problems/capacity-to-ship-packages-within-d-days/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Capacity to Ship Packages Within D Days'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Capacity to Ship Packages Within D Days'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Kth Missing Positive Number', 'Medium', 'https://leetcode.com/problems/kth-missing-positive-number/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Kth Missing Positive Number'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Kth Missing Positive Number'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Aggressive Cows', 'Hard', 'https://practice.geeksforgeeks.org/problems/aggressive-cows/1', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Aggressive Cows'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Aggressive Cows'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Magnetic Force Between Two Balls', 'https://leetcode.com/problems/magnetic-force-between-two-balls/', 'LeetCode', 'Same binary search on answer pattern'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Aggressive Cows'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/magnetic-force-between-two-balls/' AND lq.title = 'Magnetic Force Between Two Balls'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Book Allocation Problem', 'Hard', 'https://practice.geeksforgeeks.org/problems/allocate-minimum-number-of-pages0937/1', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Book Allocation Problem'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Book Allocation Problem'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Split Array Largest Sum', 'https://leetcode.com/problems/split-array-largest-sum/', 'LeetCode', 'Same allocation pattern'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Book Allocation Problem'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/split-array-largest-sum/' AND lq.title = 'Split Array Largest Sum'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Split Array - Largest Sum', 'Hard', 'https://leetcode.com/problems/split-array-largest-sum/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Split Array - Largest Sum'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Split Array - Largest Sum'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Painter''s Partition Problem', 'Medium', 'https://www.geeksforgeeks.org/painters-partition-problem/', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Painter''s Partition Problem'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Painter''s Partition Problem'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimize Max Distance to Gas Station', 'Hard', 'https://www.geeksforgeeks.org/minimize-the-maximum-distance-between-adjacent-points-after-adding-k-points-anywhere-in-between/', 12
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimize Max Distance to Gas Station'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Minimize Max Distance to Gas Station'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Median of Two Sorted Arrays', 'Hard', 'https://leetcode.com/problems/median-of-two-sorted-arrays/', 13
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Median of Two Sorted Arrays'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Median of Two Sorted Arrays'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Median of Two Sorted Arrays (Hard Follow-up)', 'https://leetcode.com/problems/median-of-two-sorted-arrays/', 'LeetCode', 'Classic Binary Search problem'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Median of Two Sorted Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/median-of-two-sorted-arrays/' AND lq.title = 'Median of Two Sorted Arrays (Hard Follow-up)'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Kth Element of Two Sorted Arrays', 'Medium', 'https://practice.geeksforgeeks.org/problems/k-th-element-of-two-sorted-array1317/1', 14
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on Answers'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Kth Element of Two Sorted Arrays'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on Answers' AND p.title = 'Kth Element of Two Sorted Arrays'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'BS on 2D Arrays', 3
FROM topics t
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'BS on 2D Arrays'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find Row with Maximum 1''s', 'Easy', 'https://practice.geeksforgeeks.org/problems/row-with-max-1s0023/1', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 2D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find Row with Maximum 1''s'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 2D Arrays' AND p.title = 'Find Row with Maximum 1''s'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Search in a 2D Matrix', 'Hard', 'https://leetcode.com/problems/search-a-2d-matrix/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 2D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Search in a 2D Matrix'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 2D Arrays' AND p.title = 'Search in a 2D Matrix'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Search a 2D Matrix (Binary Search Pattern)', 'https://leetcode.com/problems/search-a-2d-matrix/', 'LeetCode', 'Treat the matrix as a sorted 1D array.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 2D Arrays' AND p.title = 'Search in a 2D Matrix'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/search-a-2d-matrix/' AND lq.title = 'Search a 2D Matrix (Binary Search Pattern)'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Search in a 2D Matrix II', 'Hard', 'https://leetcode.com/problems/search-a-2d-matrix-ii/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 2D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Search in a 2D Matrix II'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 2D Arrays' AND p.title = 'Search in a 2D Matrix II'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find Peak Element II', 'Medium', 'https://leetcode.com/problems/find-a-peak-element-ii/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 2D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find Peak Element II'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 2D Arrays' AND p.title = 'Find Peak Element II'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Find Peak Element', 'https://leetcode.com/problems/find-peak-element/', 'LeetCode', '1D version of the same concept.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 2D Arrays' AND p.title = 'Find Peak Element II'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/find-peak-element/' AND lq.title = 'Find Peak Element'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Median in a Row-wise Sorted Matrix', 'Hard', 'https://practice.geeksforgeeks.org/problems/median-in-a-row-wise-sorted-matrix1527/1', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]'
  AND s.name = 'BS on 2D Arrays'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Median in a Row-wise Sorted Matrix'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 2D Arrays' AND p.title = 'Median in a Row-wise Sorted Matrix'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Matrix Median', 'https://www.geeksforgeeks.org/find-median-row-wise-sorted-matrix/', 'GeeksforGeeks', 'Binary Search on answer over matrix values.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search [1D, 2D Arrays, Search Space]' AND s.name = 'BS on 2D Arrays' AND p.title = 'Median in a Row-wise Sorted Matrix'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://www.geeksforgeeks.org/find-median-row-wise-sorted-matrix/' AND lq.title = 'Matrix Median'
  );

INSERT INTO topics (name, order_index)
SELECT 'Strings [Basic and Medium]', 3
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Strings [Basic and Medium]');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Basic and Easy String Problems', 1
FROM topics t
WHERE t.name = 'Strings [Basic and Medium]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Basic and Easy String Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Remove Outermost Parentheses', 'Medium', 'https://leetcode.com/problems/remove-outermost-parentheses/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Basic and Easy String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Remove Outermost Parentheses'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Basic and Easy String Problems' AND p.title = 'Remove Outermost Parentheses'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Reverse Words in a String / Palindrome Check', 'Medium', 'https://leetcode.com/problems/reverse-words-in-a-string/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Basic and Easy String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Reverse Words in a String / Palindrome Check'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Basic and Easy String Problems' AND p.title = 'Reverse Words in a String / Palindrome Check'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Valid Palindrome', 'https://leetcode.com/problems/valid-palindrome/', 'LeetCode', 'Two pointer palindrome problem'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Basic and Easy String Problems' AND p.title = 'Reverse Words in a String / Palindrome Check'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/valid-palindrome/' AND lq.title = 'Valid Palindrome'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Largest Odd Number in a String', 'Easy', 'https://leetcode.com/problems/largest-odd-number-in-string/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Basic and Easy String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Largest Odd Number in a String'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Basic and Easy String Problems' AND p.title = 'Largest Odd Number in a String'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Common Prefix', 'Easy', 'https://leetcode.com/problems/longest-common-prefix/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Basic and Easy String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Common Prefix'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Basic and Easy String Problems' AND p.title = 'Longest Common Prefix'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Isomorphic Strings', 'Easy', 'https://leetcode.com/problems/isomorphic-strings/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Basic and Easy String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Isomorphic Strings'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Basic and Easy String Problems' AND p.title = 'Isomorphic Strings'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Rotate String', 'Easy', 'https://leetcode.com/problems/rotate-string/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Basic and Easy String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Rotate String'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Basic and Easy String Problems' AND p.title = 'Rotate String'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Valid Anagram', 'Easy', 'https://leetcode.com/problems/valid-anagram/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Basic and Easy String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Valid Anagram'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Basic and Easy String Problems' AND p.title = 'Valid Anagram'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Group Anagrams', 'https://leetcode.com/problems/group-anagrams/', 'LeetCode', 'Extension of anagram concept'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Basic and Easy String Problems' AND p.title = 'Valid Anagram'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/group-anagrams/' AND lq.title = 'Group Anagrams'
  );

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Medium String Problems', 2
FROM topics t
WHERE t.name = 'Strings [Basic and Medium]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Medium String Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Sort Characters By Frequency', 'Easy', 'https://leetcode.com/problems/sort-characters-by-frequency/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Medium String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Sort Characters By Frequency'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Medium String Problems' AND p.title = 'Sort Characters By Frequency'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Maximum Nesting Depth of Parentheses', 'Medium', 'https://leetcode.com/problems/maximum-nesting-depth-of-the-parentheses/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Medium String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Maximum Nesting Depth of Parentheses'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Medium String Problems' AND p.title = 'Maximum Nesting Depth of Parentheses'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Roman to Integer', 'Medium', 'https://leetcode.com/problems/roman-to-integer/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Medium String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Roman to Integer'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Medium String Problems' AND p.title = 'Roman to Integer'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Integer to Roman', 'https://leetcode.com/problems/integer-to-roman/', 'LeetCode', 'Reverse conversion problem'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Medium String Problems' AND p.title = 'Roman to Integer'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/integer-to-roman/' AND lq.title = 'Integer to Roman'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'String to Integer (atoi)', 'Medium', 'https://leetcode.com/problems/string-to-integer-atoi/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Medium String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'String to Integer (atoi)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Medium String Problems' AND p.title = 'String to Integer (atoi)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Number of Substrings', 'Easy', 'https://leetcode.com/problems/count-substrings-that-differ-by-one-character/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Medium String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Number of Substrings'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Medium String Problems' AND p.title = 'Count Number of Substrings'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Palindromic Substring', 'Medium', 'https://leetcode.com/problems/longest-palindromic-substring/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Medium String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Palindromic Substring'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Medium String Problems' AND p.title = 'Longest Palindromic Substring'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Palindromic Substrings', 'https://leetcode.com/problems/palindromic-substrings/', 'LeetCode', 'Expand-around-center variation'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Medium String Problems' AND p.title = 'Longest Palindromic Substring'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/palindromic-substrings/' AND lq.title = 'Palindromic Substrings'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Sum of Beauty of All Substrings', 'Medium', 'https://leetcode.com/problems/sum-of-beauty-of-all-substrings/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Medium String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Sum of Beauty of All Substrings'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Medium String Problems' AND p.title = 'Sum of Beauty of All Substrings'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Reverse Every Word in a String', 'Medium', 'https://leetcode.com/problems/reverse-words-in-a-string-iii/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]'
  AND s.name = 'Medium String Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Reverse Every Word in a String'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings [Basic and Medium]' AND s.name = 'Medium String Problems' AND p.title = 'Reverse Every Word in a String'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO topics (name, order_index)
SELECT 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]', 4
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Learn 1D LinkedList', 1
FROM topics t
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Learn 1D LinkedList'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Introduction to Singly Linked List', 'Easy', 'https://www.geeksforgeeks.org/linked-list-set-1-introduction/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Learn 1D LinkedList'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Introduction to Singly Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Learn 1D LinkedList' AND p.title = 'Introduction to Singly Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Insertion at the Head of Linked List', 'Easy', 'https://www.geeksforgeeks.org/insert-a-node-at-front-beginning-of-a-linked-list/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Learn 1D LinkedList'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Insertion at the Head of Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Learn 1D LinkedList' AND p.title = 'Insertion at the Head of Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Deletion of the Head of Linked List', 'Easy', 'https://www.geeksforgeeks.org/remove-first-node-of-the-linked-list/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Learn 1D LinkedList'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Deletion of the Head of Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Learn 1D LinkedList' AND p.title = 'Deletion of the Head of Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find the Length of the Linked List', 'Easy', 'https://www.geeksforgeeks.org/find-length-of-a-linked-list-iterative-and-recursive/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Learn 1D LinkedList'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find the Length of the Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Learn 1D LinkedList' AND p.title = 'Find the Length of the Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Search in Linked List', 'Medium', 'https://leetcode.com/problems/linked-list-cycle/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Learn 1D LinkedList'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Search in Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Learn 1D LinkedList' AND p.title = 'Search in Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Search in Linked List (GFG)', 'https://practice.geeksforgeeks.org/problems/search-in-linked-list-1664434326/1', 'GeeksforGeeks', 'Basic traversal/search implementation'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Learn 1D LinkedList' AND p.title = 'Search in Linked List'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://practice.geeksforgeeks.org/problems/search-in-linked-list-1664434326/1' AND lq.title = 'Search in Linked List (GFG)'
  );

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Learn Doubly LinkedList', 2
FROM topics t
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Learn Doubly LinkedList'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Introduction to Doubly Linked List', 'Easy', 'https://www.geeksforgeeks.org/doubly-linked-list/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Learn Doubly LinkedList'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Introduction to Doubly Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Learn Doubly LinkedList' AND p.title = 'Introduction to Doubly Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Insert Node Before Head in Doubly Linked List', 'Easy', 'https://www.geeksforgeeks.org/insert-a-node-at-front-beginning-of-a-doubly-linked-list/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Learn Doubly LinkedList'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Insert Node Before Head in Doubly Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Learn Doubly LinkedList' AND p.title = 'Insert Node Before Head in Doubly Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Delete Head of Doubly Linked List', 'Easy', 'https://www.geeksforgeeks.org/delete-a-node-in-a-doubly-linked-list/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Learn Doubly LinkedList'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Delete Head of Doubly Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Learn Doubly LinkedList' AND p.title = 'Delete Head of Doubly Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Reverse a Doubly Linked List', 'Medium', 'https://leetcode.com/problems/reverse-linked-list/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Learn Doubly LinkedList'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Reverse a Doubly Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Learn Doubly LinkedList' AND p.title = 'Reverse a Doubly Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Reverse Linked List II', 'https://leetcode.com/problems/reverse-linked-list-ii/', 'LeetCode', 'Reverse only a portion of the linked list.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Learn Doubly LinkedList' AND p.title = 'Reverse a Doubly Linked List'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/reverse-linked-list-ii/' AND lq.title = 'Reverse Linked List II'
  );

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Medium Problems of LL', 3
FROM topics t
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Medium Problems of LL'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Middle of a Linked List (Tortoise-Hare Method)', 'Easy', 'https://leetcode.com/problems/middle-of-the-linked-list/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Middle of a Linked List (Tortoise-Hare Method)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Middle of a Linked List (Tortoise-Hare Method)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Reverse a Linked List (Iterative)', 'Medium', 'https://leetcode.com/problems/reverse-linked-list/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Reverse a Linked List (Iterative)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Reverse a Linked List (Iterative)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Reverse Linked List II', 'https://leetcode.com/problems/reverse-linked-list-ii/', 'LeetCode', 'Reverse only a portion of the linked list.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Reverse a Linked List (Iterative)'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/reverse-linked-list-ii/' AND lq.title = 'Reverse Linked List II'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Reverse a Linked List (Recursive)', 'Medium', 'https://leetcode.com/problems/reverse-linked-list/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Reverse a Linked List (Recursive)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Reverse a Linked List (Recursive)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Linked List Cycle', 'Medium', 'https://leetcode.com/problems/linked-list-cycle/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Linked List Cycle'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Linked List Cycle'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Linked List Cycle II', 'https://leetcode.com/problems/linked-list-cycle-ii/', 'LeetCode', 'Find the node where the cycle begins.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Linked List Cycle'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/linked-list-cycle-ii/' AND lq.title = 'Linked List Cycle II'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find the Starting Point of Loop in LL', 'Medium', 'https://leetcode.com/problems/linked-list-cycle-ii/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find the Starting Point of Loop in LL'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Find the Starting Point of Loop in LL'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Length of Loop in LL', 'Medium', 'https://www.geeksforgeeks.org/find-length-of-loop-in-linked-list/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Length of Loop in LL'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Length of Loop in LL'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Palindrome Linked List', 'Medium', 'https://leetcode.com/problems/palindrome-linked-list/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Palindrome Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Palindrome Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Segregate Odd and Even Nodes in Linked List', 'Medium', 'https://leetcode.com/problems/odd-even-linked-list/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Segregate Odd and Even Nodes in Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Segregate Odd and Even Nodes in Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Remove Nth Node From End of List', 'Medium', 'https://leetcode.com/problems/remove-nth-node-from-end-of-list/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Remove Nth Node From End of List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Remove Nth Node From End of List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Delete the Middle Node of Linked List', 'Medium', 'https://leetcode.com/problems/delete-the-middle-node-of-a-linked-list/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Delete the Middle Node of Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Delete the Middle Node of Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Sort Linked List', 'Hard', 'https://leetcode.com/problems/sort-list/', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Sort Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Sort Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Merge Two Sorted Lists', 'https://leetcode.com/problems/merge-two-sorted-lists/', 'LeetCode', 'Uses merge operation from Merge Sort.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Sort Linked List'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/merge-two-sorted-lists/' AND lq.title = 'Merge Two Sorted Lists'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Sort a Linked List of 0''s, 1''s and 2''s', 'Medium', 'https://www.geeksforgeeks.org/sort-a-linked-list-of-0s-1s-or-2s/', 12
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Sort a Linked List of 0''s, 1''s and 2''s'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Sort a Linked List of 0''s, 1''s and 2''s'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Intersection of Two Linked Lists', 'Medium', 'https://leetcode.com/problems/intersection-of-two-linked-lists/', 13
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Intersection of Two Linked Lists'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Intersection of Two Linked Lists'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Add One to a Number Represented by Linked List', 'Medium', 'https://www.geeksforgeeks.org/add-1-number-represented-linked-list/', 14
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Add One to a Number Represented by Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Add One to a Number Represented by Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Add Two Numbers', 'Medium', 'https://leetcode.com/problems/add-two-numbers/', 15
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Add Two Numbers'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Add Two Numbers'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Add Two Numbers II', 'https://leetcode.com/problems/add-two-numbers-ii/', 'LeetCode', 'Digits stored in forward order.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of LL' AND p.title = 'Add Two Numbers'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/add-two-numbers-ii/' AND lq.title = 'Add Two Numbers II'
  );

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Medium Problems of DLL', 4
FROM topics t
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Medium Problems of DLL'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Delete All Occurrences of a Key in Doubly Linked List', 'Hard', 'https://www.geeksforgeeks.org/delete-all-occurrences-of-a-given-key-in-a-doubly-linked-list/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of DLL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Delete All Occurrences of a Key in Doubly Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of DLL' AND p.title = 'Delete All Occurrences of a Key in Doubly Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find Pairs with Given Sum in Doubly Linked List', 'Medium', 'https://www.geeksforgeeks.org/find-pairs-given-sum-doubly-linked-list/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of DLL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find Pairs with Given Sum in Doubly Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of DLL' AND p.title = 'Find Pairs with Given Sum in Doubly Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Two Sum II - Input Array Is Sorted', 'https://leetcode.com/problems/two-sum-ii-input-array-is-sorted/', 'LeetCode', 'Uses the same two-pointer technique.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of DLL' AND p.title = 'Find Pairs with Given Sum in Doubly Linked List'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/two-sum-ii-input-array-is-sorted/' AND lq.title = 'Two Sum II - Input Array Is Sorted'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Remove Duplicates from Sorted Doubly Linked List', 'Hard', 'https://www.geeksforgeeks.org/remove-duplicates-sorted-doubly-linked-list/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Medium Problems of DLL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Remove Duplicates from Sorted Doubly Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Medium Problems of DLL' AND p.title = 'Remove Duplicates from Sorted Doubly Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Hard Problems of LL', 5
FROM topics t
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Hard Problems of LL'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Reverse Nodes in k-Group', 'Hard', 'https://leetcode.com/problems/reverse-nodes-in-k-group/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Hard Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Reverse Nodes in k-Group'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Hard Problems of LL' AND p.title = 'Reverse Nodes in k-Group'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Swap Nodes in Pairs', 'https://leetcode.com/problems/swap-nodes-in-pairs/', 'LeetCode', 'Simpler k = 2 version of the same concept.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Hard Problems of LL' AND p.title = 'Reverse Nodes in k-Group'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/swap-nodes-in-pairs/' AND lq.title = 'Swap Nodes in Pairs'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Rotate a Linked List', 'Medium', 'https://leetcode.com/problems/rotate-list/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Hard Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Rotate a Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Hard Problems of LL' AND p.title = 'Rotate a Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Flatten a Linked List', 'Hard', 'https://practice.geeksforgeeks.org/problems/flattening-a-linked-list/1', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Hard Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Flatten a Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Hard Problems of LL' AND p.title = 'Flatten a Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Flatten a Multilevel Doubly Linked List', 'https://leetcode.com/problems/flatten-a-multilevel-doubly-linked-list/', 'LeetCode', 'Another popular flattening problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Hard Problems of LL' AND p.title = 'Flatten a Linked List'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/flatten-a-multilevel-doubly-linked-list/' AND lq.title = 'Flatten a Multilevel Doubly Linked List'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Copy List with Random Pointer', 'Hard', 'https://leetcode.com/problems/copy-list-with-random-pointer/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]'
  AND s.name = 'Hard Problems of LL'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Copy List with Random Pointer'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Hard Problems of LL' AND p.title = 'Copy List with Random Pointer'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Clone a Linked List with Next and Random Pointer', 'https://www.geeksforgeeks.org/clone-linked-list-next-random-pointer-o1-space/', 'GeeksforGeeks', 'Same cloning technique with random pointers.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Learn LinkedList [Single LL, Double LL, Medium, Hard Problems]' AND s.name = 'Hard Problems of LL' AND p.title = 'Copy List with Random Pointer'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://www.geeksforgeeks.org/clone-linked-list-next-random-pointer-o1-space/' AND lq.title = 'Clone a Linked List with Next and Random Pointer'
  );

INSERT INTO topics (name, order_index)
SELECT 'Recursion [PatternWise]', 5
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Recursion [PatternWise]');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Get a Strong Hold', 1
FROM topics t
WHERE t.name = 'Recursion [PatternWise]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Get a Strong Hold'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Recursive Implementation of atoi()', 'Medium', 'https://leetcode.com/problems/string-to-integer-atoi/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Get a Strong Hold'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Recursive Implementation of atoi()'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Get a Strong Hold' AND p.title = 'Recursive Implementation of atoi()'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'String to Integer (atoi)', 'https://leetcode.com/problems/string-to-integer-atoi/', 'LeetCode', 'Iterative version of the same problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Get a Strong Hold' AND p.title = 'Recursive Implementation of atoi()'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/string-to-integer-atoi/' AND lq.title = 'String to Integer (atoi)'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Pow(x, n)', 'Easy', 'https://leetcode.com/problems/powx-n/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Get a Strong Hold'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Pow(x, n)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Get a Strong Hold' AND p.title = 'Pow(x, n)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Good Numbers', 'Medium', 'https://leetcode.com/problems/count-good-numbers/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Get a Strong Hold'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Good Numbers'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Get a Strong Hold' AND p.title = 'Count Good Numbers'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Sort a Stack Using Recursion', 'Medium', 'https://www.geeksforgeeks.org/sort-a-stack-using-recursion/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Get a Strong Hold'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Sort a Stack Using Recursion'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Get a Strong Hold' AND p.title = 'Sort a Stack Using Recursion'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Reverse a Stack Using Recursion', 'https://www.geeksforgeeks.org/reverse-a-stack-using-recursion/', 'GeeksforGeeks', 'Good prerequisite before sorting a stack.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Get a Strong Hold' AND p.title = 'Sort a Stack Using Recursion'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://www.geeksforgeeks.org/reverse-a-stack-using-recursion/' AND lq.title = 'Reverse a Stack Using Recursion'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Reverse a Stack', 'Medium', 'https://www.geeksforgeeks.org/reverse-a-stack-using-recursion/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Get a Strong Hold'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Reverse a Stack'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Get a Strong Hold' AND p.title = 'Reverse a Stack'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Subsequences Pattern', 2
FROM topics t
WHERE t.name = 'Recursion [PatternWise]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Subsequences Pattern'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Generate Binary Strings Without Consecutive 1s', 'Medium', 'https://www.geeksforgeeks.org/generate-binary-strings-without-consecutive-1s/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Subsequences Pattern'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Generate Binary Strings Without Consecutive 1s'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Generate Binary Strings Without Consecutive 1s'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Generate Parentheses', 'Medium', 'https://leetcode.com/problems/generate-parentheses/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Subsequences Pattern'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Generate Parentheses'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Generate Parentheses'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Power Set', 'Medium', 'https://leetcode.com/problems/subsets/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Subsequences Pattern'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Power Set'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Power Set'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Subsets', 'https://leetcode.com/problems/subsets/', 'LeetCode', 'Classic power set generation problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Power Set'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/subsets/' AND lq.title = 'Subsets'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Learn All Patterns of Subsequences (Theory)', 'Easy', '', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Subsequences Pattern'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Learn All Patterns of Subsequences (Theory)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Learn All Patterns of Subsequences (Theory)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count All Subsequences with Sum K', 'Easy', 'https://www.geeksforgeeks.org/problems/perfect-sum-problem5633/1', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Subsequences Pattern'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count All Subsequences with Sum K'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Count All Subsequences with Sum K'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Check if There Exists a Subsequence with Sum K', 'Easy', 'https://www.geeksforgeeks.org/problems/subset-sum-problem-1611555638/1', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Subsequences Pattern'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Check if There Exists a Subsequence with Sum K'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Check if There Exists a Subsequence with Sum K'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Combination Sum', 'Medium', 'https://leetcode.com/problems/combination-sum/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Subsequences Pattern'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Combination Sum'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Combination Sum'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Combination Sum II', 'https://leetcode.com/problems/combination-sum-ii/', 'LeetCode', 'Variant with duplicate candidates.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Combination Sum'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/combination-sum-ii/' AND lq.title = 'Combination Sum II'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Combination Sum II', 'Medium', 'https://leetcode.com/problems/combination-sum-ii/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Subsequences Pattern'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Combination Sum II'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Combination Sum II'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Subsets I', 'Medium', 'https://leetcode.com/problems/subsets/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Subsequences Pattern'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Subsets I'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Subsets I'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Subsets II', 'Medium', 'https://leetcode.com/problems/subsets-ii/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Subsequences Pattern'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Subsets II'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Subsets II'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Subsets', 'https://leetcode.com/problems/subsets/', 'LeetCode', 'Base version without duplicates.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Subsets II'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/subsets/' AND lq.title = 'Subsets'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Combination Sum III', 'Medium', 'https://leetcode.com/problems/combination-sum-iii/', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Subsequences Pattern'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Combination Sum III'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Combination Sum III'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Letter Combinations of a Phone Number', 'Hard', 'https://leetcode.com/problems/letter-combinations-of-a-phone-number/', 12
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Subsequences Pattern'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Letter Combinations of a Phone Number'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Subsequences Pattern' AND p.title = 'Letter Combinations of a Phone Number'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Trying out all Combos / Hard', 3
FROM topics t
WHERE t.name = 'Recursion [PatternWise]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Trying out all Combos / Hard'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Palindrome Partitioning', 'Hard', 'https://leetcode.com/problems/palindrome-partitioning/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Trying out all Combos / Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Palindrome Partitioning'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Trying out all Combos / Hard' AND p.title = 'Palindrome Partitioning'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Palindrome Partitioning II', 'https://leetcode.com/problems/palindrome-partitioning-ii/', 'LeetCode', 'DP variant of palindrome partitioning.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Trying out all Combos / Hard' AND p.title = 'Palindrome Partitioning'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/palindrome-partitioning-ii/' AND lq.title = 'Palindrome Partitioning II'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Word Search', 'Hard', 'https://leetcode.com/problems/word-search/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Trying out all Combos / Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Word Search'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Trying out all Combos / Hard' AND p.title = 'Word Search'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Word Search II', 'https://leetcode.com/problems/word-search-ii/', 'LeetCode', 'Trie + Backtracking variation.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Trying out all Combos / Hard' AND p.title = 'Word Search'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/word-search-ii/' AND lq.title = 'Word Search II'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'N-Queens', 'Hard', 'https://leetcode.com/problems/n-queens/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Trying out all Combos / Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'N-Queens'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Trying out all Combos / Hard' AND p.title = 'N-Queens'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'N-Queens II', 'https://leetcode.com/problems/n-queens-ii/', 'LeetCode', 'Count total valid configurations.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Trying out all Combos / Hard' AND p.title = 'N-Queens'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/n-queens-ii/' AND lq.title = 'N-Queens II'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Rat in a Maze', 'Hard', 'https://www.geeksforgeeks.org/problems/rat-in-a-maze-problem/1', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Trying out all Combos / Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Rat in a Maze'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Trying out all Combos / Hard' AND p.title = 'Rat in a Maze'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Word Break', 'Medium', 'https://leetcode.com/problems/word-break/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Trying out all Combos / Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Word Break'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Trying out all Combos / Hard' AND p.title = 'Word Break'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Word Break II', 'https://leetcode.com/problems/word-break-ii/', 'LeetCode', 'Generate all valid sentence combinations.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Trying out all Combos / Hard' AND p.title = 'Word Break'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/word-break-ii/' AND lq.title = 'Word Break II'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'M-Coloring Problem', 'Hard', 'https://www.geeksforgeeks.org/problems/m-coloring-problem-1587115620/1', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Trying out all Combos / Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'M-Coloring Problem'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Trying out all Combos / Hard' AND p.title = 'M-Coloring Problem'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Sudoku Solver', 'Hard', 'https://leetcode.com/problems/sudoku-solver/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Trying out all Combos / Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Sudoku Solver'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Trying out all Combos / Hard' AND p.title = 'Sudoku Solver'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Valid Sudoku', 'https://leetcode.com/problems/valid-sudoku/', 'LeetCode', 'Validation problem before solving.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Trying out all Combos / Hard' AND p.title = 'Sudoku Solver'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/valid-sudoku/' AND lq.title = 'Valid Sudoku'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Expression Add Operators', 'Hard', 'https://leetcode.com/problems/expression-add-operators/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]'
  AND s.name = 'Trying out all Combos / Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Expression Add Operators'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Recursion [PatternWise]' AND s.name = 'Trying out all Combos / Hard' AND p.title = 'Expression Add Operators'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO topics (name, order_index)
SELECT 'Bit Manipulation [Concepts & Problems]', 6
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Bit Manipulation [Concepts & Problems]');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Learn Bit Manipulation', 1
FROM topics t
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Learn Bit Manipulation'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Introduction to Bits and Tricks', 'Easy', 'https://www.geeksforgeeks.org/bitwise-operators-in-c-cpp/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Learn Bit Manipulation'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Introduction to Bits and Tricks'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Learn Bit Manipulation' AND p.title = 'Introduction to Bits and Tricks'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Check if the i-th Bit is Set or Not', 'Easy', 'https://www.geeksforgeeks.org/check-whether-k-th-bit-set-not/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Learn Bit Manipulation'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Check if the i-th Bit is Set or Not'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Learn Bit Manipulation' AND p.title = 'Check if the i-th Bit is Set or Not'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Check if a Number is Odd or Not', 'Easy', 'https://www.geeksforgeeks.org/check-if-a-number-is-odd-or-even-using-bitwise-operators/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Learn Bit Manipulation'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Check if a Number is Odd or Not'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Learn Bit Manipulation' AND p.title = 'Check if a Number is Odd or Not'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Check if a Number is Power of 2 or Not', 'Easy', 'https://leetcode.com/problems/power-of-two/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Learn Bit Manipulation'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Check if a Number is Power of 2 or Not'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Learn Bit Manipulation' AND p.title = 'Check if a Number is Power of 2 or Not'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Power of Four', 'https://leetcode.com/problems/power-of-four/', 'LeetCode', 'Extension of the Power of Two problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Learn Bit Manipulation' AND p.title = 'Check if a Number is Power of 2 or Not'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/power-of-four/' AND lq.title = 'Power of Four'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count the Number of Set Bits', 'Easy', 'https://leetcode.com/problems/number-of-1-bits/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Learn Bit Manipulation'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count the Number of Set Bits'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Learn Bit Manipulation' AND p.title = 'Count the Number of Set Bits'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Counting Bits', 'https://leetcode.com/problems/counting-bits/', 'LeetCode', 'Compute set bits for all numbers from 0 to n.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Learn Bit Manipulation' AND p.title = 'Count the Number of Set Bits'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/counting-bits/' AND lq.title = 'Counting Bits'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Set/Unset the Rightmost Unset Bit', 'Easy', 'https://www.geeksforgeeks.org/set-the-rightmost-unset-bit/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Learn Bit Manipulation'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Set/Unset the Rightmost Unset Bit'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Learn Bit Manipulation' AND p.title = 'Set/Unset the Rightmost Unset Bit'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Swap Two Numbers', 'Easy', 'https://www.geeksforgeeks.org/swap-two-numbers-without-using-temporary-variable/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Learn Bit Manipulation'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Swap Two Numbers'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Learn Bit Manipulation' AND p.title = 'Swap Two Numbers'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Divide Two Numbers Without Multiplication and Division', 'Medium', 'https://leetcode.com/problems/divide-two-integers/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Learn Bit Manipulation'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Divide Two Numbers Without Multiplication and Division'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Learn Bit Manipulation' AND p.title = 'Divide Two Numbers Without Multiplication and Division'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Interview Problems', 2
FROM topics t
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Interview Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum Bit Flips to Convert Number', 'Medium', 'https://leetcode.com/problems/minimum-bit-flips-to-convert-number/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Interview Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum Bit Flips to Convert Number'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Interview Problems' AND p.title = 'Minimum Bit Flips to Convert Number'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Hamming Distance', 'https://leetcode.com/problems/hamming-distance/', 'LeetCode', 'Another application of XOR and bit counting.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Interview Problems' AND p.title = 'Minimum Bit Flips to Convert Number'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/hamming-distance/' AND lq.title = 'Hamming Distance'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Single Number - I', 'Medium', 'https://leetcode.com/problems/single-number/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Interview Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Single Number - I'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Interview Problems' AND p.title = 'Single Number - I'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Single Number II', 'https://leetcode.com/problems/single-number-ii/', 'LeetCode', 'Each element appears three times except one.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Interview Problems' AND p.title = 'Single Number - I'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/single-number-ii/' AND lq.title = 'Single Number II'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Power Set (Bit Manipulation)', 'Medium', 'https://www.geeksforgeeks.org/power-set/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Interview Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Power Set (Bit Manipulation)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Interview Problems' AND p.title = 'Power Set (Bit Manipulation)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Subsets', 'https://leetcode.com/problems/subsets/', 'LeetCode', 'Generate all subsets using bit masking.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Interview Problems' AND p.title = 'Power Set (Bit Manipulation)'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/subsets/' AND lq.title = 'Subsets'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'XOR of Numbers in a Given Range', 'Medium', 'https://www.geeksforgeeks.org/calculate-xor-1-n/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Interview Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'XOR of Numbers in a Given Range'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Interview Problems' AND p.title = 'XOR of Numbers in a Given Range'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Single Number - III', 'Medium', 'https://leetcode.com/problems/single-number-iii/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Interview Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Single Number - III'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Interview Problems' AND p.title = 'Single Number - III'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Single Number', 'https://leetcode.com/problems/single-number/', 'LeetCode', 'Simpler version with one unique element.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Interview Problems' AND p.title = 'Single Number - III'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/single-number/' AND lq.title = 'Single Number'
  );

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Advanced Maths', 3
FROM topics t
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Advanced Maths'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Print Prime Factors of a Number', 'Hard', 'https://www.geeksforgeeks.org/print-all-prime-factors-of-a-given-number/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Advanced Maths'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Print Prime Factors of a Number'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Advanced Maths' AND p.title = 'Print Prime Factors of a Number'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Prime Factorization', 'https://leetcode.com/problems/prime-factorization/', 'LeetCode', 'Practice prime factor decomposition.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Advanced Maths' AND p.title = 'Print Prime Factors of a Number'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/prime-factorization/' AND lq.title = 'Prime Factorization'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Divisors of a Number', 'Easy', 'https://www.geeksforgeeks.org/find-all-factors-of-a-natural-number/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Advanced Maths'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Divisors of a Number'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Advanced Maths' AND p.title = 'Divisors of a Number'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Primes in Range L to R', 'Hard', 'https://www.geeksforgeeks.org/segmented-sieve/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Advanced Maths'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Primes in Range L to R'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Advanced Maths' AND p.title = 'Count Primes in Range L to R'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Count Primes', 'https://leetcode.com/problems/count-primes/', 'LeetCode', 'Classic Sieve of Eratosthenes problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Advanced Maths' AND p.title = 'Count Primes in Range L to R'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/count-primes/' AND lq.title = 'Count Primes'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Prime Factorisation of a Number', 'Hard', 'https://www.geeksforgeeks.org/prime-factorization-using-sieve-olog-n-multiple-queries/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Advanced Maths'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Prime Factorisation of a Number'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Advanced Maths' AND p.title = 'Prime Factorisation of a Number'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Pow(x, n)', 'Easy', 'https://leetcode.com/problems/powx-n/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]'
  AND s.name = 'Advanced Maths'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Pow(x, n)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Advanced Maths' AND p.title = 'Pow(x, n)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Super Pow', 'https://leetcode.com/problems/super-pow/', 'LeetCode', 'Modular exponentiation variant.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Bit Manipulation [Concepts & Problems]' AND s.name = 'Advanced Maths' AND p.title = 'Pow(x, n)'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/super-pow/' AND lq.title = 'Super Pow'
  );

INSERT INTO topics (name, order_index)
SELECT 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]', 7
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Learning', 1
FROM topics t
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Learning'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Implement Stack using Arrays', 'Easy', 'https://www.geeksforgeeks.org/implement-stack-using-array/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Implement Stack using Arrays'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Learning' AND p.title = 'Implement Stack using Arrays'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Implement Queue using Arrays', 'Easy', 'https://www.geeksforgeeks.org/array-implementation-of-queue-simple/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Implement Queue using Arrays'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Learning' AND p.title = 'Implement Queue using Arrays'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Implement Stack using Queue', 'Easy', 'https://leetcode.com/problems/implement-stack-using-queues/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Implement Stack using Queue'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Learning' AND p.title = 'Implement Stack using Queue'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Implement Queue using Stack', 'Easy', 'https://leetcode.com/problems/implement-queue-using-stacks/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Implement Queue using Stack'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Learning' AND p.title = 'Implement Queue using Stack'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Implement Stack using Linked List', 'Easy', 'https://www.geeksforgeeks.org/implement-a-stack-using-singly-linked-list/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Implement Stack using Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Learning' AND p.title = 'Implement Stack using Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Implement Queue using Linked List', 'Easy', 'https://www.geeksforgeeks.org/queue-linked-list-implementation/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Implement Queue using Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Learning' AND p.title = 'Implement Queue using Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Balanced Parentheses', 'Easy', 'https://leetcode.com/problems/valid-parentheses/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Balanced Parentheses'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Learning' AND p.title = 'Balanced Parentheses'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Longest Valid Parentheses', 'https://leetcode.com/problems/longest-valid-parentheses/', 'LeetCode', 'Advanced parentheses problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Learning' AND p.title = 'Balanced Parentheses'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/longest-valid-parentheses/' AND lq.title = 'Longest Valid Parentheses'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Implement Min Stack', 'Hard', 'https://leetcode.com/problems/min-stack/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Implement Min Stack'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Learning' AND p.title = 'Implement Min Stack'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Prefix, Infix, Postfix Conversion Problems', 2
FROM topics t
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Prefix, Infix, Postfix Conversion Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Infix to Postfix Conversion', 'Medium', 'https://www.geeksforgeeks.org/problems/infix-to-postfix-1587115620/1', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Prefix, Infix, Postfix Conversion Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Infix to Postfix Conversion'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Prefix, Infix, Postfix Conversion Problems' AND p.title = 'Infix to Postfix Conversion'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Prefix to Infix Conversion', 'Medium', 'https://www.geeksforgeeks.org/prefix-to-infix-conversion/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Prefix, Infix, Postfix Conversion Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Prefix to Infix Conversion'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Prefix, Infix, Postfix Conversion Problems' AND p.title = 'Prefix to Infix Conversion'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Prefix to Postfix Conversion', 'Medium', 'https://www.geeksforgeeks.org/prefix-postfix-conversion/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Prefix, Infix, Postfix Conversion Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Prefix to Postfix Conversion'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Prefix, Infix, Postfix Conversion Problems' AND p.title = 'Prefix to Postfix Conversion'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Postfix to Prefix Conversion', 'Medium', 'https://www.geeksforgeeks.org/postfix-prefix-conversion/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Prefix, Infix, Postfix Conversion Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Postfix to Prefix Conversion'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Prefix, Infix, Postfix Conversion Problems' AND p.title = 'Postfix to Prefix Conversion'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Postfix to Infix Conversion', 'Easy', 'https://www.geeksforgeeks.org/postfix-to-infix/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Prefix, Infix, Postfix Conversion Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Postfix to Infix Conversion'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Prefix, Infix, Postfix Conversion Problems' AND p.title = 'Postfix to Infix Conversion'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Infix to Prefix Conversion', 'Medium', 'https://www.geeksforgeeks.org/infix-to-prefix-conversion-using-two-stacks/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Prefix, Infix, Postfix Conversion Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Infix to Prefix Conversion'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Prefix, Infix, Postfix Conversion Problems' AND p.title = 'Infix to Prefix Conversion'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Monotonic Stack/Queue Problems [VV. Imp]', 3
FROM topics t
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Next Greater Element', 'Medium', 'https://leetcode.com/problems/next-greater-element-i/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Next Greater Element'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Next Greater Element'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Daily Temperatures', 'https://leetcode.com/problems/daily-temperatures/', 'LeetCode', 'Classic monotonic stack application.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Next Greater Element'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/daily-temperatures/' AND lq.title = 'Daily Temperatures'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Next Greater Element II', 'Medium', 'https://leetcode.com/problems/next-greater-element-ii/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Next Greater Element II'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Next Greater Element II'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Next Smaller Element', 'Medium', 'https://www.geeksforgeeks.org/problems/help-classmates--141631/1', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Next Smaller Element'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Next Smaller Element'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Number of Greater Elements to the Right', 'Easy', 'https://www.geeksforgeeks.org/problems/greater-on-right-side4305/1', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Number of Greater Elements to the Right'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Number of Greater Elements to the Right'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Trapping Rainwater', 'Hard', 'https://leetcode.com/problems/trapping-rain-water/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Trapping Rainwater'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Trapping Rainwater'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Container With Most Water', 'https://leetcode.com/problems/container-with-most-water/', 'LeetCode', 'Another important two-pointer problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Trapping Rainwater'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/container-with-most-water/' AND lq.title = 'Container With Most Water'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Sum of Subarray Minimums', 'Medium', 'https://leetcode.com/problems/sum-of-subarray-minimums/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Sum of Subarray Minimums'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Sum of Subarray Minimums'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Asteroid Collision', 'Medium', 'https://leetcode.com/problems/asteroid-collision/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Asteroid Collision'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Asteroid Collision'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Sum of Subarray Ranges', 'Medium', 'https://leetcode.com/problems/sum-of-subarray-ranges/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Sum of Subarray Ranges'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Sum of Subarray Ranges'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Remove K Digits', 'Medium', 'https://leetcode.com/problems/remove-k-digits/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Remove K Digits'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Remove K Digits'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Largest Rectangle in Histogram', 'Hard', 'https://leetcode.com/problems/largest-rectangle-in-histogram/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Largest Rectangle in Histogram'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Largest Rectangle in Histogram'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Maximal Rectangle', 'https://leetcode.com/problems/maximal-rectangle/', 'LeetCode', 'Extension of Largest Rectangle in Histogram.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Largest Rectangle in Histogram'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/maximal-rectangle/' AND lq.title = 'Maximal Rectangle'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Maximum Rectangles', 'Hard', 'https://leetcode.com/problems/maximal-rectangle/', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Maximum Rectangles'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Monotonic Stack/Queue Problems [VV. Imp]' AND p.title = 'Maximum Rectangles'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Implementation Problems', 4
FROM topics t
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Implementation Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Sliding Window Maximum', 'Hard', 'https://leetcode.com/problems/sliding-window-maximum/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Implementation Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Sliding Window Maximum'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Implementation Problems' AND p.title = 'Sliding Window Maximum'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Sliding Window Median', 'https://leetcode.com/problems/sliding-window-median/', 'LeetCode', 'Advanced sliding window problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Implementation Problems' AND p.title = 'Sliding Window Maximum'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/sliding-window-median/' AND lq.title = 'Sliding Window Median'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Stock Span Problem', 'Hard', 'https://www.geeksforgeeks.org/problems/stock-span-problem-1587115621/1', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Implementation Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Stock Span Problem'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Implementation Problems' AND p.title = 'Stock Span Problem'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Online Stock Span', 'https://leetcode.com/problems/online-stock-span/', 'LeetCode', 'Online version using a monotonic stack.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Implementation Problems' AND p.title = 'Stock Span Problem'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/online-stock-span/' AND lq.title = 'Online Stock Span'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Celebrity Problem', 'Hard', 'https://www.geeksforgeeks.org/problems/the-celebrity-problem/1', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Implementation Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Celebrity Problem'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Implementation Problems' AND p.title = 'Celebrity Problem'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'LRU Cache', 'Medium', 'https://leetcode.com/problems/lru-cache/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Implementation Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'LRU Cache'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Implementation Problems' AND p.title = 'LRU Cache'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Design Browser History', 'https://leetcode.com/problems/design-browser-history/', 'LeetCode', 'Another linked-list based design problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Implementation Problems' AND p.title = 'LRU Cache'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/design-browser-history/' AND lq.title = 'Design Browser History'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'LFU Cache', 'Hard', 'https://leetcode.com/problems/lfu-cache/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]'
  AND s.name = 'Implementation Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'LFU Cache'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Implementation Problems' AND p.title = 'LFU Cache'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'All O`one Data Structure', 'https://leetcode.com/problems/all-oone-data-structure/', 'LeetCode', 'Another O(1) data structure design problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]' AND s.name = 'Implementation Problems' AND p.title = 'LFU Cache'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/all-oone-data-structure/' AND lq.title = 'All O`one Data Structure'
  );

INSERT INTO topics (name, order_index)
SELECT 'Sliding Window & Two Pointer Combined Problems', 8
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Sliding Window & Two Pointer Combined Problems');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Medium Problems', 1
FROM topics t
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Medium Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Substring Without Repeating Characters', 'Medium', 'https://leetcode.com/problems/longest-substring-without-repeating-characters/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Substring Without Repeating Characters'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Medium Problems' AND p.title = 'Longest Substring Without Repeating Characters'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Longest Substring with At Most Two Distinct Characters', 'https://leetcode.com/problems/longest-substring-with-at-most-two-distinct-characters/', 'LeetCode', 'Simpler variant of the k distinct problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Medium Problems' AND p.title = 'Longest Substring Without Repeating Characters'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/longest-substring-with-at-most-two-distinct-characters/' AND lq.title = 'Longest Substring with At Most Two Distinct Characters'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Max Consecutive Ones III', 'Medium', 'https://leetcode.com/problems/max-consecutive-ones-iii/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Max Consecutive Ones III'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Medium Problems' AND p.title = 'Max Consecutive Ones III'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Fruit Into Baskets', 'Medium', 'https://leetcode.com/problems/fruit-into-baskets/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Fruit Into Baskets'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Medium Problems' AND p.title = 'Fruit Into Baskets'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Repeating Character Replacement', 'Hard', 'https://leetcode.com/problems/longest-repeating-character-replacement/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Repeating Character Replacement'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Medium Problems' AND p.title = 'Longest Repeating Character Replacement'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Binary Subarrays With Sum', 'Hard', 'https://leetcode.com/problems/binary-subarrays-with-sum/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Binary Subarrays With Sum'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Medium Problems' AND p.title = 'Binary Subarrays With Sum'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Subarray Sum Equals K', 'https://leetcode.com/problems/subarray-sum-equals-k/', 'LeetCode', 'Prefix sum approach instead of sliding window.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Medium Problems' AND p.title = 'Binary Subarrays With Sum'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/subarray-sum-equals-k/' AND lq.title = 'Subarray Sum Equals K'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Number of Nice Subarrays', 'Hard', 'https://leetcode.com/problems/count-number-of-nice-subarrays/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Number of Nice Subarrays'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Medium Problems' AND p.title = 'Count Number of Nice Subarrays'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Number of Substrings Containing All Three Characters', 'Hard', 'https://leetcode.com/problems/number-of-substrings-containing-all-three-characters/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Number of Substrings Containing All Three Characters'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Medium Problems' AND p.title = 'Number of Substrings Containing All Three Characters'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Maximum Points You Can Obtain from Cards', 'Medium', 'https://leetcode.com/problems/maximum-points-you-can-obtain-from-cards/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Maximum Points You Can Obtain from Cards'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Medium Problems' AND p.title = 'Maximum Points You Can Obtain from Cards'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Hard Problems', 2
FROM topics t
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Hard Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Substring With At Most K Distinct Characters', 'Hard', 'https://leetcode.com/problems/longest-substring-with-at-most-k-distinct-characters/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Substring With At Most K Distinct Characters'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Hard Problems' AND p.title = 'Longest Substring With At Most K Distinct Characters'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Longest Substring with At Most Two Distinct Characters', 'https://leetcode.com/problems/longest-substring-with-at-most-two-distinct-characters/', 'LeetCode', 'Special case where K = 2.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Hard Problems' AND p.title = 'Longest Substring With At Most K Distinct Characters'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/longest-substring-with-at-most-two-distinct-characters/' AND lq.title = 'Longest Substring with At Most Two Distinct Characters'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Subarrays with K Different Integers', 'Medium', 'https://leetcode.com/problems/subarrays-with-k-different-integers/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Subarrays with K Different Integers'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Hard Problems' AND p.title = 'Subarrays with K Different Integers'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Fruit Into Baskets', 'https://leetcode.com/problems/fruit-into-baskets/', 'LeetCode', 'Sliding window with at most two distinct elements.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Hard Problems' AND p.title = 'Subarrays with K Different Integers'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/fruit-into-baskets/' AND lq.title = 'Fruit Into Baskets'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum Window Substring', 'Hard', 'https://leetcode.com/problems/minimum-window-substring/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum Window Substring'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Hard Problems' AND p.title = 'Minimum Window Substring'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Find All Anagrams in a String', 'https://leetcode.com/problems/find-all-anagrams-in-a-string/', 'LeetCode', 'Another variable-size sliding window problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Hard Problems' AND p.title = 'Minimum Window Substring'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/find-all-anagrams-in-a-string/' AND lq.title = 'Find All Anagrams in a String'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum Window Subsequence', 'Hard', 'https://leetcode.com/problems/minimum-window-subsequence/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum Window Subsequence'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Hard Problems' AND p.title = 'Minimum Window Subsequence'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Is Subsequence', 'https://leetcode.com/problems/is-subsequence/', 'LeetCode', 'Basic subsequence checking problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Sliding Window & Two Pointer Combined Problems' AND s.name = 'Hard Problems' AND p.title = 'Minimum Window Subsequence'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/is-subsequence/' AND lq.title = 'Is Subsequence'
  );

INSERT INTO topics (name, order_index)
SELECT 'Heaps [Learning, Medium, Hard Problems]', 9
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Heaps [Learning, Medium, Hard Problems]');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Learning', 1
FROM topics t
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Learning'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Heaps (Theory Video)', 'Easy', 'https://www.geeksforgeeks.org/heap-data-structure/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Heaps (Theory Video)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Learning' AND p.title = 'Heaps (Theory Video)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Implement Min Heap', 'Medium', 'https://leetcode.com/problems/min-stack/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Implement Min Heap'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Learning' AND p.title = 'Implement Min Heap'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Heap Operations', 'https://www.geeksforgeeks.org/problems/operations-on-binary-min-heap/1', 'GeeksforGeeks', 'Practice insert, extract-min and decrease-key operations.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Learning' AND p.title = 'Implement Min Heap'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://www.geeksforgeeks.org/problems/operations-on-binary-min-heap/1' AND lq.title = 'Heap Operations'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Check if an Array Represents a Min Heap', 'Medium', 'https://www.geeksforgeeks.org/problems/does-array-represent-heap4345/1', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Check if an Array Represents a Min Heap'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Learning' AND p.title = 'Check if an Array Represents a Min Heap'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Convert Min Heap to Max Heap', 'Medium', 'https://www.geeksforgeeks.org/problems/convert-min-heap-to-max-heap-1666385109/1', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Convert Min Heap to Max Heap'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Learning' AND p.title = 'Convert Min Heap to Max Heap'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Medium Problems', 2
FROM topics t
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Medium Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Kth Largest Element in an Array', 'Medium', 'https://leetcode.com/problems/kth-largest-element-in-an-array/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Kth Largest Element in an Array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Kth Largest Element in an Array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'K Closest Points to Origin', 'https://leetcode.com/problems/k-closest-points-to-origin/', 'LeetCode', 'Another classic heap application.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Kth Largest Element in an Array'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/k-closest-points-to-origin/' AND lq.title = 'K Closest Points to Origin'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Kth Smallest Element in an Array', 'Medium', 'https://www.geeksforgeeks.org/problems/kth-smallest-element5635/1', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Kth Smallest Element in an Array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Kth Smallest Element in an Array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Kth Largest Element in an Array', 'https://leetcode.com/problems/kth-largest-element-in-an-array/', 'LeetCode', 'Same heap concept in reverse.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Kth Smallest Element in an Array'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/kth-largest-element-in-an-array/' AND lq.title = 'Kth Largest Element in an Array'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Sort a K Sorted Array', 'Easy', 'https://www.geeksforgeeks.org/problems/nearly-sorted-1587115620/1', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Sort a K Sorted Array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Sort a K Sorted Array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Merge K Sorted Lists', 'Hard', 'https://leetcode.com/problems/merge-k-sorted-lists/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Merge K Sorted Lists'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Merge K Sorted Lists'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Merge Two Sorted Lists', 'https://leetcode.com/problems/merge-two-sorted-lists/', 'LeetCode', 'Base case for merging multiple lists.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Merge K Sorted Lists'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/merge-two-sorted-lists/' AND lq.title = 'Merge Two Sorted Lists'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Replace Elements by Their Rank', 'Easy', 'https://www.geeksforgeeks.org/problems/replace-by-rank4223/1', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Replace Elements by Their Rank'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Replace Elements by Their Rank'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Task Scheduler', 'Medium', 'https://leetcode.com/problems/task-scheduler/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Task Scheduler'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Task Scheduler'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Rearrange String k Distance Apart', 'https://leetcode.com/problems/rearrange-string-k-distance-apart/', 'LeetCode', 'Priority queue scheduling variant.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Task Scheduler'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/rearrange-string-k-distance-apart/' AND lq.title = 'Rearrange String k Distance Apart'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Hand of Straights', 'Medium', 'https://leetcode.com/problems/hand-of-straights/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Hand of Straights'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Hand of Straights'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Divide Array in Sets of K Consecutive Numbers', 'https://leetcode.com/problems/divide-array-in-sets-of-k-consecutive-numbers/', 'LeetCode', 'Same greedy + heap/map idea.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Hand of Straights'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/divide-array-in-sets-of-k-consecutive-numbers/' AND lq.title = 'Divide Array in Sets of K Consecutive Numbers'
  );

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Hard Problems', 3
FROM topics t
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Hard Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Design Twitter', 'Medium', 'https://leetcode.com/problems/design-twitter/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Design Twitter'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Design Twitter'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Design Underground System', 'https://leetcode.com/problems/design-underground-system/', 'LeetCode', 'Another popular system design implementation problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Design Twitter'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/design-underground-system/' AND lq.title = 'Design Underground System'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum Cost to Connect Sticks', 'Medium', 'https://leetcode.com/problems/minimum-cost-to-connect-sticks/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum Cost to Connect Sticks'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Minimum Cost to Connect Sticks'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Minimum Cost to Connect Ropes', 'https://www.geeksforgeeks.org/problems/minimum-cost-of-ropes-1587115620/1', 'GeeksforGeeks', 'Identical greedy min-heap approach.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Minimum Cost to Connect Sticks'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://www.geeksforgeeks.org/problems/minimum-cost-of-ropes-1587115620/1' AND lq.title = 'Minimum Cost to Connect Ropes'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Kth Largest Element in a Stream', 'Hard', 'https://leetcode.com/problems/kth-largest-element-in-a-stream/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Kth Largest Element in a Stream'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Kth Largest Element in a Stream'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Find Median from Data Stream', 'https://leetcode.com/problems/find-median-from-data-stream/', 'LeetCode', 'Another streaming heap problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Kth Largest Element in a Stream'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/find-median-from-data-stream/' AND lq.title = 'Find Median from Data Stream'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Maximum Sum Combination', 'Hard', 'https://www.geeksforgeeks.org/problems/maximum-sum-combination/1', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Maximum Sum Combination'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Maximum Sum Combination'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find Median from Data Stream', 'Hard', 'https://leetcode.com/problems/find-median-from-data-stream/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find Median from Data Stream'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Find Median from Data Stream'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Sliding Window Median', 'https://leetcode.com/problems/sliding-window-median/', 'LeetCode', 'Uses the same two-heap concept.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Find Median from Data Stream'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/sliding-window-median/' AND lq.title = 'Sliding Window Median'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Top K Frequent Elements', 'Medium', 'https://leetcode.com/problems/top-k-frequent-elements/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Top K Frequent Elements'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Top K Frequent Elements'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Top K Frequent Words', 'https://leetcode.com/problems/top-k-frequent-words/', 'LeetCode', 'Frequency + priority queue variant.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Heaps [Learning, Medium, Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Top K Frequent Elements'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/top-k-frequent-words/' AND lq.title = 'Top K Frequent Words'
  );

INSERT INTO topics (name, order_index)
SELECT 'Greedy Algorithms [Easy, Medium/Hard]', 10
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Greedy Algorithms [Easy, Medium/Hard]');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Easy Problems', 1
FROM topics t
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Easy Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Assign Cookies', 'Easy', 'https://leetcode.com/problems/assign-cookies/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Assign Cookies'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Easy Problems' AND p.title = 'Assign Cookies'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Lemonade Change', 'Easy', 'https://leetcode.com/problems/lemonade-change/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Lemonade Change'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Easy Problems' AND p.title = 'Lemonade Change'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Jump Game - I', 'Easy', 'https://leetcode.com/problems/jump-game/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Jump Game - I'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Easy Problems' AND p.title = 'Jump Game - I'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Valid Parenthesis String', 'Easy', 'https://leetcode.com/problems/valid-parenthesis-string/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Easy Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Valid Parenthesis String'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Easy Problems' AND p.title = 'Valid Parenthesis String'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Medium/Hard', 2
FROM topics t
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Medium/Hard'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'N meetings in one room', 'Medium', NULL, 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Medium/Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'N meetings in one room'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Medium/Hard' AND p.title = 'N meetings in one room'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Jump Game II', 'Medium', 'https://leetcode.com/problems/jump-game-ii/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Medium/Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Jump Game II'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Medium/Hard' AND p.title = 'Jump Game II'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum number of platforms required for a railway', 'Medium', NULL, 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Medium/Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum number of platforms required for a railway'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Medium/Hard' AND p.title = 'Minimum number of platforms required for a railway'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Job sequencing Problem', 'Medium', NULL, 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Medium/Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Job sequencing Problem'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Medium/Hard' AND p.title = 'Job sequencing Problem'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Candy', 'Hard', 'https://leetcode.com/problems/candy/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Medium/Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Candy'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Medium/Hard' AND p.title = 'Candy'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Shortest Job First', 'Medium', NULL, 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Medium/Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Shortest Job First'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Medium/Hard' AND p.title = 'Shortest Job First'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Program for Least Recently Used (LRU) Page Replacement Algorithm', 'Medium', NULL, 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Medium/Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Program for Least Recently Used (LRU) Page Replacement Algorithm'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Medium/Hard' AND p.title = 'Program for Least Recently Used (LRU) Page Replacement Algorithm'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Insert Interval', 'Medium', 'https://leetcode.com/problems/insert-interval/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Medium/Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Insert Interval'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Medium/Hard' AND p.title = 'Insert Interval'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Merge Intervals', 'Medium', 'https://leetcode.com/problems/merge-intervals/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Medium/Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Merge Intervals'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Medium/Hard' AND p.title = 'Merge Intervals'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Weekly Contest - Merge Overlapping Events', 'https://leetcode.com/contest/', 'LeetCode', 'Same merge-intervals pattern as the sheet problems'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Medium/Hard' AND p.title = 'Merge Intervals'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/contest/' AND lq.title = 'Weekly Contest - Merge Overlapping Events'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Non-overlapping Intervals', 'Medium', 'https://leetcode.com/problems/non-overlapping-intervals/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Medium/Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Non-overlapping Intervals'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Medium/Hard' AND p.title = 'Non-overlapping Intervals'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Fractional Knapsack Problem', 'Medium', NULL, 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Medium/Hard'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Fractional Knapsack Problem'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]' AND s.name = 'Medium/Hard' AND p.title = 'Fractional Knapsack Problem'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO topics (name, order_index)
SELECT 'Binary Trees [Traversals, Medium and Hard Problems]', 11
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Binary Trees [Traversals, Medium and Hard Problems]');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Traversals', 1
FROM topics t
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Traversals'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Introduction to Trees', 'Easy', 'https://www.geeksforgeeks.org/binary-tree-data-structure/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Traversals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Introduction to Trees'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Traversals' AND p.title = 'Introduction to Trees'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Binary Tree Representation in Java', 'Easy', 'https://www.geeksforgeeks.org/binary-tree-set-1-introduction/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Traversals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Binary Tree Representation in Java'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Traversals' AND p.title = 'Binary Tree Representation in Java'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Preorder, Inorder and Postorder in One Traversal', 'Easy', 'https://www.geeksforgeeks.org/preorder-postorder-and-inorder-traversal-of-a-binary-tree-using-a-single-stack/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Traversals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Preorder, Inorder and Postorder in One Traversal'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Traversals' AND p.title = 'Preorder, Inorder and Postorder in One Traversal'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Preorder Traversal', 'Easy', 'https://leetcode.com/problems/binary-tree-preorder-traversal/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Traversals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Preorder Traversal'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Traversals' AND p.title = 'Preorder Traversal'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Inorder Traversal of Binary Tree', 'Easy', 'https://leetcode.com/problems/binary-tree-inorder-traversal/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Traversals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Inorder Traversal of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Traversals' AND p.title = 'Inorder Traversal of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Postorder Traversal', 'Easy', 'https://leetcode.com/problems/binary-tree-postorder-traversal/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Traversals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Postorder Traversal'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Traversals' AND p.title = 'Postorder Traversal'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Level Order Traversal', 'Easy', 'https://leetcode.com/problems/binary-tree-level-order-traversal/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Traversals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Level Order Traversal'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Traversals' AND p.title = 'Level Order Traversal'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Binary Tree Level Order Traversal II', 'https://leetcode.com/problems/binary-tree-level-order-traversal-ii/', 'LeetCode', 'Bottom-up level order traversal.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Traversals' AND p.title = 'Level Order Traversal'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/binary-tree-level-order-traversal-ii/' AND lq.title = 'Binary Tree Level Order Traversal II'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Iterative Preorder Traversal of Binary Tree', 'Easy', 'https://leetcode.com/problems/binary-tree-preorder-traversal/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Traversals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Iterative Preorder Traversal of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Traversals' AND p.title = 'Iterative Preorder Traversal of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Iterative Inorder Traversal of Binary Tree', 'Easy', 'https://leetcode.com/problems/binary-tree-inorder-traversal/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Traversals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Iterative Inorder Traversal of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Traversals' AND p.title = 'Iterative Inorder Traversal of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Postorder Traversal of Binary Tree using 2 Stacks', 'Easy', 'https://leetcode.com/problems/binary-tree-postorder-traversal/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Traversals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Postorder Traversal of Binary Tree using 2 Stacks'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Traversals' AND p.title = 'Postorder Traversal of Binary Tree using 2 Stacks'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Postorder Traversal of Binary Tree using 1 Stack', 'Easy', 'https://www.geeksforgeeks.org/iterative-postorder-traversal-using-stack/', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Traversals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Postorder Traversal of Binary Tree using 1 Stack'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Traversals' AND p.title = 'Postorder Traversal of Binary Tree using 1 Stack'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Preorder, Inorder and Postorder Traversal in One Traversal', 'Easy', 'https://www.geeksforgeeks.org/preorder-postorder-and-inorder-traversal-of-a-binary-tree-using-a-single-stack/', 12
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Traversals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Preorder, Inorder and Postorder Traversal in One Traversal'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Traversals' AND p.title = 'Preorder, Inorder and Postorder Traversal in One Traversal'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Medium Problems', 2
FROM topics t
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Medium Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Maximum Depth of Binary Tree', 'Medium', 'https://leetcode.com/problems/maximum-depth-of-binary-tree/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Maximum Depth of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Maximum Depth of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Minimum Depth of Binary Tree', 'https://leetcode.com/problems/minimum-depth-of-binary-tree/', 'LeetCode', 'Companion problem using BFS/DFS.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Maximum Depth of Binary Tree'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/minimum-depth-of-binary-tree/' AND lq.title = 'Minimum Depth of Binary Tree'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Check for Balanced Binary Tree', 'Medium', 'https://leetcode.com/problems/balanced-binary-tree/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Check for Balanced Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Check for Balanced Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Diameter of Binary Tree', 'Easy', 'https://leetcode.com/problems/diameter-of-binary-tree/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Diameter of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Diameter of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Binary Tree Maximum Path Sum', 'Medium', 'https://leetcode.com/problems/binary-tree-maximum-path-sum/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Binary Tree Maximum Path Sum'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Binary Tree Maximum Path Sum'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Same Tree', 'Medium', 'https://leetcode.com/problems/same-tree/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Same Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Same Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Subtree of Another Tree', 'https://leetcode.com/problems/subtree-of-another-tree/', 'LeetCode', 'Extension of tree comparison.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Same Tree'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/subtree-of-another-tree/' AND lq.title = 'Subtree of Another Tree'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Binary Tree Zigzag Level Order Traversal', 'Medium', 'https://leetcode.com/problems/binary-tree-zigzag-level-order-traversal/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Binary Tree Zigzag Level Order Traversal'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Binary Tree Zigzag Level Order Traversal'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Boundary Traversal of Binary Tree', 'Medium', 'https://www.geeksforgeeks.org/problems/boundary-traversal-of-binary-tree/1', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Boundary Traversal of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Boundary Traversal of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Vertical Order Traversal of Binary Tree', 'Medium', 'https://leetcode.com/problems/vertical-order-traversal-of-a-binary-tree/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Vertical Order Traversal of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Vertical Order Traversal of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Top View of Binary Tree', 'Medium', 'https://www.geeksforgeeks.org/problems/top-view-of-binary-tree/1', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Top View of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Top View of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Bottom View of Binary Tree', 'Medium', 'https://www.geeksforgeeks.org/problems/bottom-view-of-binary-tree/1', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Bottom View of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Bottom View of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Right/Left View of Binary Tree', 'Medium', 'https://leetcode.com/problems/binary-tree-right-side-view/', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Right/Left View of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Right/Left View of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Binary Tree Right Side View', 'https://leetcode.com/problems/binary-tree-right-side-view/', 'LeetCode', 'Right view implementation using level order traversal.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Right/Left View of Binary Tree'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/binary-tree-right-side-view/' AND lq.title = 'Binary Tree Right Side View'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Symmetric Binary Tree', 'Medium', 'https://leetcode.com/problems/symmetric-tree/', 12
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Medium Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Symmetric Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Medium Problems' AND p.title = 'Symmetric Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Hard Problems', 3
FROM topics t
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Hard Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Print Root to Leaf Paths in Binary Tree', 'Medium', 'https://www.geeksforgeeks.org/problems/root-to-leaf-paths/1', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Print Root to Leaf Paths in Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Print Root to Leaf Paths in Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Lowest Common Ancestor of Binary Tree', 'Hard', 'https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-tree/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Lowest Common Ancestor of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Lowest Common Ancestor of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Lowest Common Ancestor of a BST', 'https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-search-tree/', 'LeetCode', 'Simpler BST version.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Lowest Common Ancestor of Binary Tree'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-search-tree/' AND lq.title = 'Lowest Common Ancestor of a BST'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Maximum Width of Binary Tree', 'Medium', 'https://leetcode.com/problems/maximum-width-of-binary-tree/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Maximum Width of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Maximum Width of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Children Sum Property in Binary Tree', 'Medium', 'https://www.geeksforgeeks.org/problems/children-sum-parent/1', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Children Sum Property in Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Children Sum Property in Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'All Nodes Distance K in Binary Tree', 'Hard', 'https://leetcode.com/problems/all-nodes-distance-k-in-binary-tree/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'All Nodes Distance K in Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'All Nodes Distance K in Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum Time Taken to Burn the Binary Tree', 'Hard', 'https://www.geeksforgeeks.org/problems/burning-tree/1', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum Time Taken to Burn the Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Minimum Time Taken to Burn the Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Complete Tree Nodes', 'Easy', 'https://leetcode.com/problems/count-complete-tree-nodes/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Complete Tree Nodes'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Count Complete Tree Nodes'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Requirements Needed to Construct a Unique Binary Tree', 'Medium', 'https://www.geeksforgeeks.org/if-you-are-given-two-traversal-sequences-can-you-construct-the-binary-tree/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Requirements Needed to Construct a Unique Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Requirements Needed to Construct a Unique Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Construct Binary Tree from Preorder and Inorder Traversal', 'Hard', 'https://leetcode.com/problems/construct-binary-tree-from-preorder-and-inorder-traversal/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Construct Binary Tree from Preorder and Inorder Traversal'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Construct Binary Tree from Preorder and Inorder Traversal'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Construct Binary Tree from Postorder and Inorder Traversal', 'Hard', 'https://leetcode.com/problems/construct-binary-tree-from-inorder-and-postorder-traversal/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Construct Binary Tree from Postorder and Inorder Traversal'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Construct Binary Tree from Postorder and Inorder Traversal'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Serialize and Deserialize Binary Tree', 'Hard', 'https://leetcode.com/problems/serialize-and-deserialize-binary-tree/', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Serialize and Deserialize Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Serialize and Deserialize Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Morris Preorder Traversal of Binary Tree', 'Hard', 'https://www.geeksforgeeks.org/morris-traversal-for-preorder/', 12
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Morris Preorder Traversal of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Morris Preorder Traversal of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Morris Inorder Traversal of Binary Tree', 'Hard', 'https://www.geeksforgeeks.org/inorder-tree-traversal-without-recursion-and-without-stack/', 13
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Morris Inorder Traversal of Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Morris Inorder Traversal of Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Flatten Binary Tree to Linked List', 'Medium', 'https://leetcode.com/problems/flatten-binary-tree-to-linked-list/', 14
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Flatten Binary Tree to Linked List'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Flatten Binary Tree to Linked List'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Increasing Order Search Tree', 'https://leetcode.com/problems/increasing-order-search-tree/', 'LeetCode', 'Another tree-flattening variation.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Trees [Traversals, Medium and Hard Problems]' AND s.name = 'Hard Problems' AND p.title = 'Flatten Binary Tree to Linked List'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/increasing-order-search-tree/' AND lq.title = 'Increasing Order Search Tree'
  );

INSERT INTO topics (name, order_index)
SELECT 'Binary Search Trees [Concept and Problems]', 12
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Binary Search Trees [Concept and Problems]');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Concepts', 1
FROM topics t
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Concepts'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Introduction to BST', 'Easy', 'https://www.geeksforgeeks.org/binary-search-tree-data-structure/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Concepts'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Introduction to BST'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Concepts' AND p.title = 'Introduction to BST'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Search in a Binary Search Tree', 'Easy', 'https://leetcode.com/problems/search-in-a-binary-search-tree/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Concepts'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Search in a Binary Search Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Concepts' AND p.title = 'Search in a Binary Search Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find Minimum and Maximum in BST', 'Easy', 'https://www.geeksforgeeks.org/problems/minimum-element-in-bst/1', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Concepts'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find Minimum and Maximum in BST'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Concepts' AND p.title = 'Find Minimum and Maximum in BST'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Minimum Absolute Difference in BST', 'https://leetcode.com/problems/minimum-absolute-difference-in-bst/', 'LeetCode', 'Uses inorder traversal property of BST.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Concepts' AND p.title = 'Find Minimum and Maximum in BST'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/minimum-absolute-difference-in-bst/' AND lq.title = 'Minimum Absolute Difference in BST'
  );

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Practice Problems', 2
FROM topics t
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Practice Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Floor and Ceil in a BST', 'Easy', 'https://www.geeksforgeeks.org/problems/implementing-ceil-in-bst/1', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Practice Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Floor and Ceil in a BST'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Floor and Ceil in a BST'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Floor in a Binary Search Tree', 'Easy', 'https://www.geeksforgeeks.org/problems/floor-in-bst/1', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Practice Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Floor in a Binary Search Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Floor in a Binary Search Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Insert a Node in BST', 'Medium', 'https://leetcode.com/problems/insert-into-a-binary-search-tree/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Practice Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Insert a Node in BST'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Insert a Node in BST'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Delete a Node in BST', 'Medium', 'https://leetcode.com/problems/delete-node-in-a-bst/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Practice Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Delete a Node in BST'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Delete a Node in BST'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Kth Smallest and Largest Element in BST', 'Medium', 'https://www.geeksforgeeks.org/problems/kth-largest-element-in-bst/1', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Practice Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Kth Smallest and Largest Element in BST'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Kth Smallest and Largest Element in BST'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Kth Smallest Element in a BST', 'https://leetcode.com/problems/kth-smallest-element-in-a-bst/', 'LeetCode', 'Classic inorder traversal problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Kth Smallest and Largest Element in BST'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/kth-smallest-element-in-a-bst/' AND lq.title = 'Kth Smallest Element in a BST'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Check if a Tree is a BST or Not', 'Medium', 'https://leetcode.com/problems/validate-binary-search-tree/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Practice Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Check if a Tree is a BST or Not'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Check if a Tree is a BST or Not'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Lowest Common Ancestor in BST', 'Medium', 'https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-search-tree/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Practice Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Lowest Common Ancestor in BST'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Lowest Common Ancestor in BST'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Construct a BST from Preorder Traversal', 'Medium', 'https://leetcode.com/problems/construct-binary-search-tree-from-preorder-traversal/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Practice Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Construct a BST from Preorder Traversal'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Construct a BST from Preorder Traversal'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Inorder Successor/Predecessor in BST', 'Medium', 'https://www.geeksforgeeks.org/problems/predecessor-and-successor/1', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Practice Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Inorder Successor/Predecessor in BST'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Inorder Successor/Predecessor in BST'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Merge 2 BSTs', 'Hard', 'https://www.geeksforgeeks.org/problems/merge-two-bst-s/1', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Practice Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Merge 2 BSTs'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Merge 2 BSTs'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Two Sum IV - Input is a BST', 'Hard', 'https://leetcode.com/problems/two-sum-iv-input-is-a-bst/', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Practice Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Two Sum IV - Input is a BST'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Two Sum IV - Input is a BST'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Recover Binary Search Tree', 'Hard', 'https://leetcode.com/problems/recover-binary-search-tree/', 12
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Practice Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Recover Binary Search Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Recover Binary Search Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Largest BST in Binary Tree', 'Hard', 'https://www.geeksforgeeks.org/problems/largest-bst/1', 13
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]'
  AND s.name = 'Practice Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Largest BST in Binary Tree'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Largest BST in Binary Tree'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Validate Binary Search Tree', 'https://leetcode.com/problems/validate-binary-search-tree/', 'LeetCode', 'Understanding BST validation is useful before solving this problem.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Binary Search Trees [Concept and Problems]' AND s.name = 'Practice Problems' AND p.title = 'Largest BST in Binary Tree'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/validate-binary-search-tree/' AND lq.title = 'Validate Binary Search Tree'
  );

INSERT INTO topics (name, order_index)
SELECT 'Graphs [Concepts & Problems]', 13
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Graphs [Concepts & Problems]');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Learning', 1
FROM topics t
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Learning'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Introduction to Graph', 'Easy', 'https://takeuforward.org/graph/introduction-to-graph/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Introduction to Graph'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Learning' AND p.title = 'Introduction to Graph'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Graph Representation | C++', 'Easy', 'https://www.geeksforgeeks.org/graph-and-its-representations/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Graph Representation | C++'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Learning' AND p.title = 'Graph Representation | C++'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Graph Representation | Java', 'Easy', 'https://www.geeksforgeeks.org/graph-and-its-representations/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Graph Representation | Java'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Learning' AND p.title = 'Graph Representation | Java'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Connected Components', 'Medium', 'https://www.geeksforgeeks.org/program-to-count-number-of-connected-components-in-an-undirected-graph/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Connected Components'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Learning' AND p.title = 'Connected Components'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Traversal Techniques', 'Medium', 'https://takeuforward.org/graph/graph-traversal-techniques-bfs-and-dfs/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Traversal Techniques'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Learning' AND p.title = 'Traversal Techniques'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'DFS', 'Medium', 'https://leetcode.com/problems/find-if-path-exists-in-graph/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Learning'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'DFS'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Learning' AND p.title = 'DFS'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Problems on BFS/DFS', 2
FROM topics t
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Problems on BFS/DFS'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Number of Provinces', 'Medium', 'https://leetcode.com/problems/number-of-provinces/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Number of Provinces'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Number of Provinces'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Connected Components Problem in Matrix', 'Medium', 'https://leetcode.com/problems/number-of-islands/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Connected Components Problem in Matrix'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Connected Components Problem in Matrix'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Rotten Oranges', 'Medium', 'https://leetcode.com/problems/rotting-oranges/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Rotten Oranges'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Rotten Oranges'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Flood Fill Algorithm', 'Medium', 'https://leetcode.com/problems/flood-fill/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Flood Fill Algorithm'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Flood Fill Algorithm'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Cycle Detection in Undirected Graph (BFS)', 'Hard', 'https://www.geeksforgeeks.org/problems/detect-cycle-in-an-undirected-graph/1', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Cycle Detection in Undirected Graph (BFS)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Cycle Detection in Undirected Graph (BFS)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Detect a Cycle in an Undirected Graph (DFS)', 'Hard', 'https://www.geeksforgeeks.org/problems/detect-cycle-in-an-undirected-graph/1', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Detect a Cycle in an Undirected Graph (DFS)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Detect a Cycle in an Undirected Graph (DFS)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Distance of Nearest Cell Having One', 'Medium', 'https://www.geeksforgeeks.org/problems/distance-of-nearest-cell-having-1-1587115620/1', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Distance of Nearest Cell Having One'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Distance of Nearest Cell Having One'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Surrounded Regions', 'Medium', 'https://leetcode.com/problems/surrounded-regions/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Surrounded Regions'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Surrounded Regions'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Number of Enclaves', 'Medium', 'https://leetcode.com/problems/number-of-enclaves/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Number of Enclaves'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Number of Enclaves'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Word Ladder I', 'Hard', 'https://leetcode.com/problems/word-ladder/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Word Ladder I'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Word Ladder I'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Word Ladder II', 'Hard', 'https://leetcode.com/problems/word-ladder-ii/', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Word Ladder II'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Word Ladder II'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Number of Islands', 'Medium', 'https://leetcode.com/problems/number-of-islands/', 12
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Number of Islands'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Number of Islands'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Bipartite Graph (DFS)', 'Hard', 'https://leetcode.com/problems/is-graph-bipartite/', 13
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Bipartite Graph (DFS)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Bipartite Graph (DFS)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Cycle Detection in Directed Graph (DFS)', 'Hard', 'https://www.geeksforgeeks.org/problems/detect-cycle-in-a-directed-graph/1', 14
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Problems on BFS/DFS'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Cycle Detection in Directed Graph (DFS)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Problems on BFS/DFS' AND p.title = 'Cycle Detection in Directed Graph (DFS)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Topo Sort and Problems', 3
FROM topics t
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Topo Sort and Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Topo Sort', 'Hard', 'https://www.geeksforgeeks.org/problems/topological-sort/1', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Topo Sort and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Topo Sort'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Topo Sort and Problems' AND p.title = 'Topo Sort'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Topological Sort (Kahn''s Algorithm)', 'Hard', 'https://www.geeksforgeeks.org/problems/topological-sort/1', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Topo Sort and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Topological Sort (Kahn''s Algorithm)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Topo Sort and Problems' AND p.title = 'Topological Sort (Kahn''s Algorithm)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Detect a Cycle in a Directed Graph', 'Hard', 'https://www.geeksforgeeks.org/problems/detect-cycle-in-a-directed-graph/1', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Topo Sort and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Detect a Cycle in a Directed Graph'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Topo Sort and Problems' AND p.title = 'Detect a Cycle in a Directed Graph'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Course Schedule I', 'Hard', 'https://leetcode.com/problems/course-schedule/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Topo Sort and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Course Schedule I'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Topo Sort and Problems' AND p.title = 'Course Schedule I'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Course Schedule II', 'Medium', 'https://leetcode.com/problems/course-schedule-ii/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Topo Sort and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Course Schedule II'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Topo Sort and Problems' AND p.title = 'Course Schedule II'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find Eventual Safe States', 'Hard', 'https://leetcode.com/problems/find-eventual-safe-states/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Topo Sort and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find Eventual Safe States'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Topo Sort and Problems' AND p.title = 'Find Eventual Safe States'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Alien Dictionary', 'Hard', 'https://www.geeksforgeeks.org/problems/alien-dictionary/1', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Topo Sort and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Alien Dictionary'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Topo Sort and Problems' AND p.title = 'Alien Dictionary'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Shortest Path Algorithms and Problems', 4
FROM topics t
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Shortest Path Algorithms and Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Shortest Path in Undirected Graph with Unit Weights', 'Hard', 'https://www.geeksforgeeks.org/problems/shortest-path-in-undirected-graph-having-unit-distance/1', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Shortest Path Algorithms and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Shortest Path in Undirected Graph with Unit Weights'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Shortest Path Algorithms and Problems' AND p.title = 'Shortest Path in Undirected Graph with Unit Weights'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Shortest Path in DAG', 'Hard', 'https://www.geeksforgeeks.org/problems/shortest-path-in-undirected-graph/1', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Shortest Path Algorithms and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Shortest Path in DAG'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Shortest Path Algorithms and Problems' AND p.title = 'Shortest Path in DAG'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Dijkstra''s Algorithm', 'Hard', 'https://leetcode.com/problems/network-delay-time/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Shortest Path Algorithms and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Dijkstra''s Algorithm'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Shortest Path Algorithms and Problems' AND p.title = 'Dijkstra''s Algorithm'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Why Priority Queue is Used in Dijkstra''s Algorithm', 'Hard', 'https://takeuforward.org/graph/dijkstras-algorithm-using-priority-queue/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Shortest Path Algorithms and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Why Priority Queue is Used in Dijkstra''s Algorithm'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Shortest Path Algorithms and Problems' AND p.title = 'Why Priority Queue is Used in Dijkstra''s Algorithm'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Shortest Distance in a Binary Maze', 'Hard', 'https://www.geeksforgeeks.org/problems/shortest-source-to-destination-path3544/1', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Shortest Path Algorithms and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Shortest Distance in a Binary Maze'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Shortest Path Algorithms and Problems' AND p.title = 'Shortest Distance in a Binary Maze'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Path With Minimum Effort', 'Hard', 'https://leetcode.com/problems/path-with-minimum-effort/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Shortest Path Algorithms and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Path With Minimum Effort'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Shortest Path Algorithms and Problems' AND p.title = 'Path With Minimum Effort'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Cheapest Flight Within K Stops', 'Hard', 'https://leetcode.com/problems/cheapest-flights-within-k-stops/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Shortest Path Algorithms and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Cheapest Flight Within K Stops'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Shortest Path Algorithms and Problems' AND p.title = 'Cheapest Flight Within K Stops'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Network Delay Time', 'Medium', 'https://leetcode.com/problems/network-delay-time/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Shortest Path Algorithms and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Network Delay Time'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Shortest Path Algorithms and Problems' AND p.title = 'Network Delay Time'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Number of Ways to Arrive at Destination', 'Hard', 'https://leetcode.com/problems/number-of-ways-to-arrive-at-destination/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Shortest Path Algorithms and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Number of Ways to Arrive at Destination'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Shortest Path Algorithms and Problems' AND p.title = 'Number of Ways to Arrive at Destination'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum Multiplications to Reach End', 'Hard', 'https://www.geeksforgeeks.org/problems/minimum-multiplications-to-reach-end/1', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Shortest Path Algorithms and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum Multiplications to Reach End'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Shortest Path Algorithms and Problems' AND p.title = 'Minimum Multiplications to Reach End'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Bellman Ford Algorithm', 'Hard', 'https://www.geeksforgeeks.org/problems/distance-from-the-source-bellman-ford-algorithm/1', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Shortest Path Algorithms and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Bellman Ford Algorithm'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Shortest Path Algorithms and Problems' AND p.title = 'Bellman Ford Algorithm'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Floyd Warshall Algorithm', 'Hard', 'https://www.geeksforgeeks.org/problems/implementing-floyd-warshall2042/1', 12
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Shortest Path Algorithms and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Floyd Warshall Algorithm'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Shortest Path Algorithms and Problems' AND p.title = 'Floyd Warshall Algorithm'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find the City With the Smallest Number of Neighbors', 'Hard', 'https://leetcode.com/problems/find-the-city-with-the-smallest-number-of-neighbors-at-a-threshold-distance/', 13
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Shortest Path Algorithms and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find the City With the Smallest Number of Neighbors'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Shortest Path Algorithms and Problems' AND p.title = 'Find the City With the Smallest Number of Neighbors'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'MinimumSpanningTree/Disjoint Set and Problems', 5
FROM topics t
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'MST Theory', 'Easy', 'https://takeuforward.org/graph/minimum-spanning-tree-theory/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'MST Theory'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems' AND p.title = 'MST Theory'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Prim''s Algorithm', 'Hard', 'https://www.geeksforgeeks.org/problems/minimum-spanning-tree/1', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Prim''s Algorithm'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems' AND p.title = 'Prim''s Algorithm'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Disjoint Set', 'Hard', 'https://takeuforward.org/data-structure/disjoint-set-union-by-rank-union-by-size-path-compression/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Disjoint Set'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems' AND p.title = 'Disjoint Set'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Find the MST Weight', 'Hard', 'https://www.geeksforgeeks.org/problems/minimum-spanning-tree/1', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Find the MST Weight'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems' AND p.title = 'Find the MST Weight'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Number of Operations to Make Network Connected', 'Hard', 'https://leetcode.com/problems/number-of-operations-to-make-network-connected/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Number of Operations to Make Network Connected'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems' AND p.title = 'Number of Operations to Make Network Connected'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Most Stones Removed with Same Row or Column', 'Medium', 'https://leetcode.com/problems/most-stones-removed-with-same-row-or-column/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Most Stones Removed with Same Row or Column'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems' AND p.title = 'Most Stones Removed with Same Row or Column'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Accounts Merge', 'Hard', 'https://leetcode.com/problems/accounts-merge/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Accounts Merge'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems' AND p.title = 'Accounts Merge'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Number of Islands II', 'Hard', 'https://www.geeksforgeeks.org/problems/number-of-islands/1', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Number of Islands II'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems' AND p.title = 'Number of Islands II'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Making a Large Island', 'Hard', 'https://leetcode.com/problems/making-a-large-island/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Making a Large Island'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems' AND p.title = 'Making a Large Island'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Swim in Rising Water', 'Medium', 'https://leetcode.com/problems/swim-in-rising-water/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Swim in Rising Water'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'MinimumSpanningTree/Disjoint Set and Problems' AND p.title = 'Swim in Rising Water'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Other Algorithms', 6
FROM topics t
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Other Algorithms'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Bridges in Graph (Tarjan''s Algorithm)', 'Hard', 'https://leetcode.com/problems/critical-connections-in-a-network/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Other Algorithms'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Bridges in Graph (Tarjan''s Algorithm)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Other Algorithms' AND p.title = 'Bridges in Graph (Tarjan''s Algorithm)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Critical Connections in a Network', 'https://leetcode.com/problems/critical-connections-in-a-network/', 'LeetCode', 'Classic application of Tarjan''s algorithm to find bridges.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Other Algorithms' AND p.title = 'Bridges in Graph (Tarjan''s Algorithm)'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://leetcode.com/problems/critical-connections-in-a-network/' AND lq.title = 'Critical Connections in a Network'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Articulation Point in Graph', 'Hard', 'https://www.geeksforgeeks.org/problems/articulation-point2616/1', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Other Algorithms'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Articulation Point in Graph'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Other Algorithms' AND p.title = 'Articulation Point in Graph'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Kosaraju''s Algorithm', 'Hard', 'https://www.geeksforgeeks.org/problems/strongly-connected-components-kosarajus-algo/1', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Other Algorithms'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Kosaraju''s Algorithm'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Other Algorithms' AND p.title = 'Kosaraju''s Algorithm'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Strongly Connected Components (SCC)', 'Hard', 'https://www.geeksforgeeks.org/strongly-connected-components/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]'
  AND s.name = 'Other Algorithms'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Strongly Connected Components (SCC)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Other Algorithms' AND p.title = 'Strongly Connected Components (SCC)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
SELECT s.id, p.id, 1, 'Strongly Connected Components (Kosaraju)', 'https://www.geeksforgeeks.org/problems/strongly-connected-components-kosarajus-algo/1', 'GeeksforGeeks', 'Practice implementing Kosaraju''s algorithm for SCCs.'
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Graphs [Concepts & Problems]' AND s.name = 'Other Algorithms' AND p.title = 'Strongly Connected Components (SCC)'
  AND NOT EXISTS (
    SELECT 1 FROM linked_questions lq WHERE lq.problem_id = p.id AND lq.url = 'https://www.geeksforgeeks.org/problems/strongly-connected-components-kosarajus-algo/1' AND lq.title = 'Strongly Connected Components (Kosaraju)'
  );

INSERT INTO topics (name, order_index)
SELECT 'Dynamic Programming [Patterns and Problems]', 14
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Dynamic Programming [Patterns and Problems]');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Introduction to DP', 1
FROM topics t
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Introduction to DP'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Introduction to Dynamic Programming', 'Easy', 'https://takeuforward.org/dynamic-programming/striver-dp-series-dynamic-programming-problems/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'Introduction to DP'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Introduction to Dynamic Programming'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'Introduction to DP' AND p.title = 'Introduction to Dynamic Programming'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, '1D DP', 2
FROM topics t
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = '1D DP'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Climbing Stairs', 'Medium', 'https://leetcode.com/problems/climbing-stairs/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = '1D DP'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Climbing Stairs'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = '1D DP' AND p.title = 'Climbing Stairs'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Frog Jump', 'Medium', 'https://www.geeksforgeeks.org/problems/geek-jump/1', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = '1D DP'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Frog Jump'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = '1D DP' AND p.title = 'Frog Jump'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Frog Jump with K Distances', 'Medium', 'https://www.geeksforgeeks.org/problems/geek-jump-with-k-distances/1', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = '1D DP'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Frog Jump with K Distances'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = '1D DP' AND p.title = 'Frog Jump with K Distances'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Maximum Sum of Non Adjacent Elements', 'Medium', 'https://www.naukri.com/code360/problems/maximum-sum-of-non-adjacent-elements_843261', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = '1D DP'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Maximum Sum of Non Adjacent Elements'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = '1D DP' AND p.title = 'Maximum Sum of Non Adjacent Elements'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'House Robber', 'Medium', 'https://leetcode.com/problems/house-robber/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = '1D DP'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'House Robber'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = '1D DP' AND p.title = 'House Robber'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, '2D/3D DP and DP on Grids', 3
FROM topics t
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = '2D/3D DP and DP on Grids'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Ninja''s Training', 'Medium', 'https://www.naukri.com/code360/problems/ninja-s-training_3621003', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = '2D/3D DP and DP on Grids'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Ninja''s Training'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = '2D/3D DP and DP on Grids' AND p.title = 'Ninja''s Training'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Grid Unique Paths', 'Medium', 'https://leetcode.com/problems/unique-paths/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = '2D/3D DP and DP on Grids'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Grid Unique Paths'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = '2D/3D DP and DP on Grids' AND p.title = 'Grid Unique Paths'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Unique Paths II', 'Medium', 'https://leetcode.com/problems/unique-paths-ii/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = '2D/3D DP and DP on Grids'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Unique Paths II'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = '2D/3D DP and DP on Grids' AND p.title = 'Unique Paths II'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum Falling Path Sum', 'Medium', 'https://leetcode.com/problems/minimum-falling-path-sum/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = '2D/3D DP and DP on Grids'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum Falling Path Sum'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = '2D/3D DP and DP on Grids' AND p.title = 'Minimum Falling Path Sum'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Triangle', 'Medium', 'https://leetcode.com/problems/triangle/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = '2D/3D DP and DP on Grids'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Triangle'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = '2D/3D DP and DP on Grids' AND p.title = 'Triangle'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Ninja and His Friends', 'Medium', 'https://www.naukri.com/code360/problems/ninja-and-his-friends_3125885', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = '2D/3D DP and DP on Grids'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Ninja and His Friends'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = '2D/3D DP and DP on Grids' AND p.title = 'Ninja and His Friends'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'DP on Subsequences', 4
FROM topics t
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'DP on Subsequences'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Subset Sum Equal to Target', 'Hard', 'https://www.geeksforgeeks.org/problems/subset-sum-problem-1611555638/1', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Subsequences'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Subset Sum Equal to Target'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Subsequences' AND p.title = 'Subset Sum Equal to Target'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Partition Equal Subset Sum', 'Hard', 'https://leetcode.com/problems/partition-equal-subset-sum/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Subsequences'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Partition Equal Subset Sum'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Subsequences' AND p.title = 'Partition Equal Subset Sum'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Partition a Set into Two Subsets with Minimum Absolute Sum Difference', 'Hard', 'https://leetcode.com/problems/partition-array-into-two-arrays-to-minimize-sum-difference/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Subsequences'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Partition a Set into Two Subsets with Minimum Absolute Sum Difference'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Subsequences' AND p.title = 'Partition a Set into Two Subsets with Minimum Absolute Sum Difference'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Subsets with Sum K', 'Hard', 'https://www.geeksforgeeks.org/problems/perfect-sum-problem5633/1', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Subsequences'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Subsets with Sum K'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Subsequences' AND p.title = 'Count Subsets with Sum K'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Partitions with Given Difference', 'Hard', 'https://www.naukri.com/code360/problems/partitions-with-given-difference_3751628', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Subsequences'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Partitions with Given Difference'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Subsequences' AND p.title = 'Count Partitions with Given Difference'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Assign Cookies', 'Easy', 'https://leetcode.com/problems/assign-cookies/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Subsequences'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Assign Cookies'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Subsequences' AND p.title = 'Assign Cookies'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum Coins', 'Hard', 'https://www.geeksforgeeks.org/problems/-minimum-number-of-coins4426/1', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Subsequences'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum Coins'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Subsequences' AND p.title = 'Minimum Coins'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Target Sum', 'Hard', 'https://leetcode.com/problems/target-sum/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Subsequences'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Target Sum'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Subsequences' AND p.title = 'Target Sum'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Coin Change II', 'Hard', 'https://leetcode.com/problems/coin-change-ii/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Subsequences'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Coin Change II'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Subsequences' AND p.title = 'Coin Change II'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Unbounded Knapsack', 'Hard', 'https://www.geeksforgeeks.org/problems/knapsack-with-duplicate-items4201/1', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Subsequences'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Unbounded Knapsack'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Subsequences' AND p.title = 'Unbounded Knapsack'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Rod Cutting Problem', 'Hard', 'https://www.geeksforgeeks.org/problems/rod-cutting0840/1', 11
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Subsequences'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Rod Cutting Problem'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Subsequences' AND p.title = 'Rod Cutting Problem'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'DP on Strings', 5
FROM topics t
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'DP on Strings'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Common Subsequence', 'Hard', 'https://leetcode.com/problems/longest-common-subsequence/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Strings'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Common Subsequence'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Strings' AND p.title = 'Longest Common Subsequence'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Print Longest Common Subsequence', 'Hard', 'https://www.geeksforgeeks.org/problems/print-longest-common-subsequence/1', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Strings'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Print Longest Common Subsequence'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Strings' AND p.title = 'Print Longest Common Subsequence'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Common Substring', 'Hard', 'https://www.geeksforgeeks.org/problems/longest-common-substring1452/1', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Strings'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Common Substring'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Strings' AND p.title = 'Longest Common Substring'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Palindromic Subsequence', 'Hard', 'https://leetcode.com/problems/longest-palindromic-subsequence/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Strings'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Palindromic Subsequence'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Strings' AND p.title = 'Longest Palindromic Subsequence'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum Insertions to Make String Palindrome', 'Hard', 'https://leetcode.com/problems/minimum-insertion-steps-to-make-a-string-palindrome/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Strings'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum Insertions to Make String Palindrome'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Strings' AND p.title = 'Minimum Insertions to Make String Palindrome'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum Insertions or Deletions to Convert String A to B', 'Hard', 'https://www.geeksforgeeks.org/problems/minimum-number-of-deletions-and-insertions0209/1', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Strings'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum Insertions or Deletions to Convert String A to B'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Strings' AND p.title = 'Minimum Insertions or Deletions to Convert String A to B'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Shortest Common Supersequence', 'Hard', 'https://leetcode.com/problems/shortest-common-supersequence/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Strings'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Shortest Common Supersequence'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Strings' AND p.title = 'Shortest Common Supersequence'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Distinct Subsequences', 'Hard', 'https://leetcode.com/problems/distinct-subsequences/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Strings'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Distinct Subsequences'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Strings' AND p.title = 'Distinct Subsequences'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Edit Distance', 'Hard', 'https://leetcode.com/problems/edit-distance/', 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Strings'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Edit Distance'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Strings' AND p.title = 'Edit Distance'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Wildcard Matching', 'Hard', 'https://leetcode.com/problems/wildcard-matching/', 10
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Strings'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Wildcard Matching'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Strings' AND p.title = 'Wildcard Matching'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'DP on Stocks', 6
FROM topics t
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'DP on Stocks'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Best Time to Buy and Sell Stock', 'Easy', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Stocks'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Best Time to Buy and Sell Stock'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Stocks' AND p.title = 'Best Time to Buy and Sell Stock'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Best Time to Buy and Sell Stock II', 'Medium', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-ii/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Stocks'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Best Time to Buy and Sell Stock II'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Stocks' AND p.title = 'Best Time to Buy and Sell Stock II'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Best Time to Buy and Sell Stock III', 'Hard', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-iii/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Stocks'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Best Time to Buy and Sell Stock III'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Stocks' AND p.title = 'Best Time to Buy and Sell Stock III'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Best Time to Buy and Sell Stock IV', 'Hard', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-iv/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Stocks'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Best Time to Buy and Sell Stock IV'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Stocks' AND p.title = 'Best Time to Buy and Sell Stock IV'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Best Time to Buy and Sell Stock with Cooldown', 'Hard', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-with-cooldown/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Stocks'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Best Time to Buy and Sell Stock with Cooldown'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Stocks' AND p.title = 'Best Time to Buy and Sell Stock with Cooldown'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Best Time to Buy and Sell Stock with Transaction Fee', 'Hard', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-with-transaction-fee/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Stocks'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Best Time to Buy and Sell Stock with Transaction Fee'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Stocks' AND p.title = 'Best Time to Buy and Sell Stock with Transaction Fee'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Best Time to Buy and Sell Stock with At Most Two Transactions', 'Hard', 'https://leetcode.com/problems/best-time-to-buy-and-sell-stock-iii/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Stocks'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Best Time to Buy and Sell Stock with At Most Two Transactions'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Stocks' AND p.title = 'Best Time to Buy and Sell Stock with At Most Two Transactions'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Longest Increasing Subsequence', 7
FROM topics t
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Longest Increasing Subsequence'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Increasing Subsequence', 'Hard', 'https://leetcode.com/problems/longest-increasing-subsequence/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'Longest Increasing Subsequence'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Increasing Subsequence'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'Longest Increasing Subsequence' AND p.title = 'Longest Increasing Subsequence'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Printing Longest Increasing Subsequence', 'Hard', 'https://www.geeksforgeeks.org/problems/printing-longest-increasing-subsequence/1', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'Longest Increasing Subsequence'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Printing Longest Increasing Subsequence'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'Longest Increasing Subsequence' AND p.title = 'Printing Longest Increasing Subsequence'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Divisible Subset', 'Hard', 'https://leetcode.com/problems/largest-divisible-subset/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'Longest Increasing Subsequence'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Divisible Subset'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'Longest Increasing Subsequence' AND p.title = 'Longest Divisible Subset'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest String Chain', 'Hard', 'https://leetcode.com/problems/longest-string-chain/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'Longest Increasing Subsequence'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest String Chain'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'Longest Increasing Subsequence' AND p.title = 'Longest String Chain'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Bitonic Subsequence', 'Hard', 'https://www.geeksforgeeks.org/problems/longest-bitonic-subsequence0824/1', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'Longest Increasing Subsequence'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Bitonic Subsequence'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'Longest Increasing Subsequence' AND p.title = 'Longest Bitonic Subsequence'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Number of Longest Increasing Subsequences', 'Hard', 'https://leetcode.com/problems/number-of-longest-increasing-subsequence/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'Longest Increasing Subsequence'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Number of Longest Increasing Subsequences'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'Longest Increasing Subsequence' AND p.title = 'Number of Longest Increasing Subsequences'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'LIS using Binary Search', 'Hard', 'https://takeuforward.org/data-structure/longest-increasing-subsequence-using-binary-search/', 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'Longest Increasing Subsequence'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'LIS using Binary Search'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'Longest Increasing Subsequence' AND p.title = 'LIS using Binary Search'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Increasing Subsequence (Binary Search Implementation)', 'Hard', 'https://leetcode.com/problems/longest-increasing-subsequence/', 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'Longest Increasing Subsequence'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Increasing Subsequence (Binary Search Implementation)'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'Longest Increasing Subsequence' AND p.title = 'Longest Increasing Subsequence (Binary Search Implementation)'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'MCM DP | Partition DP', 8
FROM topics t
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'MCM DP | Partition DP'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Matrix Chain Multiplication', 'Hard', 'https://www.geeksforgeeks.org/problems/matrix-chain-multiplication0303/1', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'MCM DP | Partition DP'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Matrix Chain Multiplication'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'MCM DP | Partition DP' AND p.title = 'Matrix Chain Multiplication'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum Cost to Cut the Stick', 'Hard', 'https://leetcode.com/problems/minimum-cost-to-cut-a-stick/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'MCM DP | Partition DP'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum Cost to Cut the Stick'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'MCM DP | Partition DP' AND p.title = 'Minimum Cost to Cut the Stick'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Burst Balloons', 'Hard', 'https://leetcode.com/problems/burst-balloons/', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'MCM DP | Partition DP'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Burst Balloons'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'MCM DP | Partition DP' AND p.title = 'Burst Balloons'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Boolean Parenthesization', 'Hard', 'https://www.geeksforgeeks.org/problems/boolean-parenthesization5610/1', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'MCM DP | Partition DP'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Boolean Parenthesization'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'MCM DP | Partition DP' AND p.title = 'Boolean Parenthesization'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'DP on Squares', 9
FROM topics t
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'DP on Squares'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Maximal Rectangle', 'Hard', 'https://leetcode.com/problems/maximal-rectangle/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Squares'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Maximal Rectangle'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Squares' AND p.title = 'Maximal Rectangle'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Square Submatrices with All Ones', 'Medium', 'https://leetcode.com/problems/count-square-submatrices-with-all-ones/', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Squares'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Square Submatrices with All Ones'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Squares' AND p.title = 'Count Square Submatrices with All Ones'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Maximum Size Rectangle Sub-matrix with All 1s', 'Hard', 'https://www.geeksforgeeks.org/problems/max-rectangle/1', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]'
  AND s.name = 'DP on Squares'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Maximum Size Rectangle Sub-matrix with All 1s'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Dynamic Programming [Patterns and Problems]' AND s.name = 'DP on Squares' AND p.title = 'Maximum Size Rectangle Sub-matrix with All 1s'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO topics (name, order_index)
SELECT 'Tries', 15
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Tries');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Theory', 1
FROM topics t
WHERE t.name = 'Tries'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Theory'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Trie Implementation and Operations', 'Hard', 'https://takeuforward.org/data-structure/implement-trie-1/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries'
  AND s.name = 'Theory'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Trie Implementation and Operations'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries' AND s.name = 'Theory' AND p.title = 'Trie Implementation and Operations'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Problems', 2
FROM topics t
WHERE t.name = 'Tries'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Trie Implementation and Advanced Operations', 'Hard', 'https://takeuforward.org/data-structure/implement-trie-ii/', 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries'
  AND s.name = 'Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Trie Implementation and Advanced Operations'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries' AND s.name = 'Problems' AND p.title = 'Trie Implementation and Advanced Operations'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest Word with All Prefixes', 'Medium', 'https://www.naukri.com/code360/problems/complete-string_2687860', 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries'
  AND s.name = 'Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest Word with All Prefixes'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries' AND s.name = 'Problems' AND p.title = 'Longest Word with All Prefixes'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Number of Distinct Substrings in a String', 'Medium', 'https://www.naukri.com/code360/problems/number-of-distinct-substring_1465938', 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries'
  AND s.name = 'Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Number of Distinct Substrings in a String'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries' AND s.name = 'Problems' AND p.title = 'Number of Distinct Substrings in a String'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Bit Prerequisites for Trie Problems', 'Easy', 'https://takeuforward.org/data-structure/bit-manipulation/', 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries'
  AND s.name = 'Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Bit Prerequisites for Trie Problems'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries' AND s.name = 'Problems' AND p.title = 'Bit Prerequisites for Trie Problems'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Maximum XOR of Two Numbers in an Array', 'Hard', 'https://leetcode.com/problems/maximum-xor-of-two-numbers-in-an-array/', 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries'
  AND s.name = 'Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Maximum XOR of Two Numbers in an Array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries' AND s.name = 'Problems' AND p.title = 'Maximum XOR of Two Numbers in an Array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Maximum XOR with an Element from Array', 'Hard', 'https://leetcode.com/problems/maximum-xor-with-an-element-from-array/', 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries'
  AND s.name = 'Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Maximum XOR with an Element from Array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Tries' AND s.name = 'Problems' AND p.title = 'Maximum XOR with an Element from Array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO topics (name, order_index)
SELECT 'Strings', 16
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Strings');

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Hard Problems', 1
FROM topics t
WHERE t.name = 'Strings'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Hard Problems'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Minimum number of bracket reversals to make an expression balanced', 'Hard', NULL, 1
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Minimum number of bracket reversals to make an expression balanced'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings' AND s.name = 'Hard Problems' AND p.title = 'Minimum number of bracket reversals to make an expression balanced'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count and say', 'Hard', NULL, 2
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count and say'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings' AND s.name = 'Hard Problems' AND p.title = 'Count and say'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Hashing In Strings | Theory', 'Hard', NULL, 3
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Hashing In Strings | Theory'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings' AND s.name = 'Hard Problems' AND p.title = 'Hashing In Strings | Theory'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Rabin Karp Algorithm', 'Hard', NULL, 4
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Rabin Karp Algorithm'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings' AND s.name = 'Hard Problems' AND p.title = 'Rabin Karp Algorithm'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Z function', 'Hard', NULL, 5
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Z function'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings' AND s.name = 'Hard Problems' AND p.title = 'Z function'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'KMP Algorithm or LPS array', 'Hard', NULL, 6
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'KMP Algorithm or LPS array'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings' AND s.name = 'Hard Problems' AND p.title = 'KMP Algorithm or LPS array'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Shortest Palindrome', 'Hard', NULL, 7
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Shortest Palindrome'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings' AND s.name = 'Hard Problems' AND p.title = 'Shortest Palindrome'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Longest happy prefix', 'Hard', NULL, 8
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Longest happy prefix'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings' AND s.name = 'Hard Problems' AND p.title = 'Longest happy prefix'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Count Palindromic Subsequences', 'Hard', NULL, 9
FROM subtopics s
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings'
  AND s.name = 'Hard Problems'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Count Palindromic Subsequences'
  );

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Strings' AND s.name = 'Hard Problems' AND p.title = 'Count Palindromic Subsequences'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = EXCLUDED.completed, completed_at = EXCLUDED.completed_at;

COMMIT;

-- Verify after running: SELECT COUNT(*) FROM topics; SELECT COUNT(*) FROM subtopics; SELECT COUNT(*) FROM problems; SELECT COUNT(*) FROM linked_questions;