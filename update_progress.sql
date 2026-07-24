-- Run this in your dsa_tracker Query Tool.
-- It only touches the two topics whose progress changed
-- (safe to re-run any time, it won't duplicate rows).

-- Stack and Queues: 0/30 -> 2/30
INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON p.subtopic_id = s.id
WHERE s.topic_id = (SELECT id FROM topics WHERE name = 'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]')
  AND s.name = 'All problems'
  AND p.order_index <= 2
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = TRUE, completed_at = now();

-- Dynamic Programming: 34/55 -> 49/55
INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
SELECT 1, p.id, TRUE, now()
FROM problems p
JOIN subtopics s ON p.subtopic_id = s.id
WHERE s.topic_id = (SELECT id FROM topics WHERE name = 'Dynamic Programming [Patterns and Problems]')
  AND s.name = 'All problems'
  AND p.order_index <= 49
ON CONFLICT (user_id, problem_id)
DO UPDATE SET completed = TRUE, completed_at = now();

-- Verify:
SELECT t.name,
       COUNT(*) FILTER (WHERE up.completed) AS solved,
       COUNT(*) AS total
FROM topics t
JOIN subtopics s ON s.topic_id = t.id
JOIN problems p ON p.subtopic_id = s.id
LEFT JOIN user_progress up ON up.problem_id = p.id AND up.user_id = 1
WHERE t.name IN (
  'Stack and Queues [Learning, Pre-In-Post-fix, Monotonic Stack, Implementation]',
  'Dynamic Programming [Patterns and Problems]'
)
GROUP BY t.name;
