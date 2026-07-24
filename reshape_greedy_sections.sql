-- Run once to make Greedy Algorithms match:
--   Easy Problems      4 / 4
--   Medium/Hard       10 / 11

ALTER TABLE linked_questions
ADD COLUMN IF NOT EXISTS problem_id INTEGER REFERENCES problems(id) ON DELETE CASCADE;

CREATE INDEX IF NOT EXISTS idx_linked_problem ON linked_questions(problem_id);

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Easy Problems', 1
FROM topics t
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Easy Problems'
  );

INSERT INTO subtopics (topic_id, name, order_index)
SELECT t.id, 'Medium/Hard', 2
FROM topics t
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND NOT EXISTS (
    SELECT 1 FROM subtopics s WHERE s.topic_id = t.id AND s.name = 'Medium/Hard'
  );

UPDATE subtopics
SET order_index = CASE name WHEN 'Easy Problems' THEN 1 WHEN 'Medium/Hard' THEN 2 ELSE order_index END
WHERE topic_id = (SELECT id FROM topics WHERE name = 'Greedy Algorithms [Easy, Medium/Hard]')
  AND name IN ('Easy Problems', 'Medium/Hard');

-- If an old "Merge Intervals" subtopic exists, move its problems and linked questions into Medium/Hard.
UPDATE problems
SET subtopic_id = (
  SELECT id FROM subtopics
  WHERE name = 'Medium/Hard'
    AND topic_id = (SELECT id FROM topics WHERE name = 'Greedy Algorithms [Easy, Medium/Hard]')
)
WHERE subtopic_id IN (
  SELECT id FROM subtopics
  WHERE name IN ('Merge Intervals', 'Activity Selection', 'Job Sequencing')
    AND topic_id = (SELECT id FROM topics WHERE name = 'Greedy Algorithms [Easy, Medium/Hard]')
);

UPDATE linked_questions
SET subtopic_id = (
  SELECT id FROM subtopics
  WHERE name = 'Medium/Hard'
    AND topic_id = (SELECT id FROM topics WHERE name = 'Greedy Algorithms [Easy, Medium/Hard]')
)
WHERE subtopic_id IN (
  SELECT id FROM subtopics
  WHERE name IN ('Merge Intervals', 'Activity Selection', 'Job Sequencing')
    AND topic_id = (SELECT id FROM topics WHERE name = 'Greedy Algorithms [Easy, Medium/Hard]')
);

DELETE FROM subtopics
WHERE name IN ('Merge Intervals', 'Activity Selection', 'Job Sequencing')
  AND topic_id = (SELECT id FROM topics WHERE name = 'Greedy Algorithms [Easy, Medium/Hard]');

-- Easy Problems
INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, v.title, v.difficulty, v.practice_url, v.order_index
FROM subtopics s
CROSS JOIN (VALUES
  ('Assign Cookies', 'Easy', 'https://leetcode.com/problems/assign-cookies/', 1),
  ('Lemonade Change', 'Easy', 'https://leetcode.com/problems/lemonade-change/', 2),
  ('Jump Game - I', 'Easy', 'https://leetcode.com/problems/jump-game/', 3),
  ('Valid Parenthesis String', 'Easy', 'https://leetcode.com/problems/valid-parenthesis-string/', 4)
) AS v(title, difficulty, practice_url, order_index)
WHERE s.name = 'Easy Problems'
  AND s.topic_id = (SELECT id FROM topics WHERE name = 'Greedy Algorithms [Easy, Medium/Hard]')
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = v.title
  );

-- Medium/Hard
INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, v.title, v.difficulty, v.practice_url, v.order_index
FROM subtopics s
CROSS JOIN (VALUES
  ('N meetings in one room', 'Medium', NULL, 1),
  ('Jump Game II', 'Medium', 'https://leetcode.com/problems/jump-game-ii/', 2),
  ('Minimum number of platforms required for a railway', 'Medium', NULL, 3),
  ('Job sequencing Problem', 'Medium', NULL, 4),
  ('Candy', 'Hard', 'https://leetcode.com/problems/candy/', 5),
  ('Shortest Job First', 'Medium', NULL, 6),
  ('Program for Least Recently Used (LRU) Page Replacement Algorithm', 'Medium', NULL, 7),
  ('Insert Interval', 'Medium', 'https://leetcode.com/problems/insert-interval/', 8),
  ('Merge Intervals', 'Medium', 'https://leetcode.com/problems/merge-intervals/', 9),
  ('Non-overlapping Intervals', 'Medium', 'https://leetcode.com/problems/non-overlapping-intervals/', 10),
  ('Fractional Knapsack Problem', 'Medium', NULL, 11)
) AS v(title, difficulty, practice_url, order_index)
WHERE s.name = 'Medium/Hard'
  AND s.topic_id = (SELECT id FROM topics WHERE name = 'Greedy Algorithms [Easy, Medium/Hard]')
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = v.title
  );

-- Keep old weekly contest links attached to the Merge Intervals problem row.
UPDATE linked_questions lq
SET problem_id = p.id
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
WHERE lq.problem_id IS NULL
  AND lq.subtopic_id = s.id
  AND s.name = 'Medium/Hard'
  AND p.title = 'Merge Intervals';

-- Match the progress shown in the screenshot: Easy 4/4, Medium/Hard 10/11.
INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND (
    s.name = 'Easy Problems'
    OR (
      s.name = 'Medium/Hard'
      AND p.title <> 'Program for Least Recently Used (LRU) Page Replacement Algorithm'
    )
  )
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = TRUE, completed_at = now();

INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, FALSE, NULL
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
JOIN topics t ON t.id = s.topic_id
WHERE t.name = 'Greedy Algorithms [Easy, Medium/Hard]'
  AND s.name = 'Medium/Hard'
  AND p.title = 'Program for Least Recently Used (LRU) Page Replacement Algorithm'
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = FALSE, completed_at = NULL;
