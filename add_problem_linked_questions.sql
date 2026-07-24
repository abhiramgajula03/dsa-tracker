-- Run this once if your existing database was created before problem-level weekly links.

ALTER TABLE linked_questions
ADD COLUMN IF NOT EXISTS problem_id INTEGER REFERENCES problems(id) ON DELETE CASCADE;

CREATE INDEX IF NOT EXISTS idx_linked_problem ON linked_questions(problem_id);

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Insert Interval', 'Medium', 'https://leetcode.com/problems/insert-interval/', 1
FROM subtopics s
WHERE s.name = 'Merge Intervals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Insert Interval'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Merge Intervals', 'Medium', 'https://leetcode.com/problems/merge-intervals/', 2
FROM subtopics s
WHERE s.name = 'Merge Intervals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Merge Intervals'
  );

INSERT INTO problems (subtopic_id, title, difficulty, practice_url, order_index)
SELECT s.id, 'Non-overlapping Intervals', 'Medium', 'https://leetcode.com/problems/non-overlapping-intervals/', 3
FROM subtopics s
WHERE s.name = 'Merge Intervals'
  AND NOT EXISTS (
    SELECT 1 FROM problems p WHERE p.subtopic_id = s.id AND p.title = 'Non-overlapping Intervals'
  );

-- Move old Merge Intervals subtopic links under the actual "Merge Intervals" problem row.
UPDATE linked_questions lq
SET problem_id = p.id
FROM problems p
JOIN subtopics s ON s.id = p.subtopic_id
WHERE lq.problem_id IS NULL
  AND lq.subtopic_id = s.id
  AND s.name = 'Merge Intervals'
  AND p.title = 'Merge Intervals';
