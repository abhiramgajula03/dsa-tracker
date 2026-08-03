const API_BASE = '/api';
const firebaseConfig = { apiKey: 'AIzaSyB1vd4nvMw02xyUjfWptV0tD8JHk8jc7gQ', authDomain: 'dsa-tracker-25343.firebaseapp.com', projectId: 'dsa-tracker-25343', storageBucket: 'dsa-tracker-25343.firebasestorage.app', messagingSenderId: '128414727829', appId: '1:128414727829:web:33fcd7cf17dbb0c418259c' };
firebase.initializeApp(firebaseConfig);
const auth = firebase.auth();
let currentUser = null, treeData = [], playlists = [], activePlaylistId = null, activeSectionId = null, activeLinkedProblem = null, activeStudyItem = null;

const $ = id => document.getElementById(id);
const escapeHtml = value => String(value || '').replace(/[&<>'"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', "'": '&#39;', '"': '&quot;' })[c]);

async function apiFetch(url, options = {}) {
  const token = currentUser ? await currentUser.getIdToken() : '';
  return fetch(url, { ...options, headers: { ...(options.headers || {}), ...(token ? { Authorization: `Bearer ${token}` } : {}) } });
}

function openModal(id) { $(id).classList.add('open'); }
function closeModal(id) { $(id).classList.remove('open'); }
function activePlaylist() { return playlists.find(p => p.id === activePlaylistId); }
function activeSection() { return activePlaylist()?.sections?.find(section => section.id === activeSectionId); }

async function loadData() {
  const [treeResponse, listsResponse] = await Promise.all([apiFetch(`${API_BASE}/tree`), apiFetch(`${API_BASE}/playlists/with-items`)]);
  if (!treeResponse.ok || !listsResponse.ok) throw new Error('Could not load your saved lists.');
  treeData = await treeResponse.json();
  playlists = await listsResponse.json();
  if (!playlists.some(p => p.id === activePlaylistId)) activePlaylistId = playlists[0]?.id || null;
  render();
}

function render() {
  $('listCount').textContent = `${playlists.length} ${playlists.length === 1 ? 'list' : 'lists'}`;
  $('playlistNav').innerHTML = playlists.length ? '' : '<p class="sidebar-empty">No lists yet.</p>';
  playlists.forEach(list => {
    const button = document.createElement('button');
    button.className = `playlist-nav-item ${list.id === activePlaylistId ? 'selected' : ''}`;
    button.innerHTML = `<span class="playlist-nav-color" style="background:${escapeHtml(list.color || '#ff7a3d')}"></span><span>${escapeHtml(list.name)}</span><em>${list.items?.length || 0}</em>`;
    button.onclick = () => { activePlaylistId = list.id; render(); };
    $('playlistNav').appendChild(button);
  });
  const list = activePlaylist();
  $('emptyListState').hidden = !!list;
  $('listDetail').hidden = !list;
  if (!list) return;
  if (!list.sections?.some(section => section.id === activeSectionId)) activeSectionId = list.sections?.[0]?.id || null;
  const color = list.color || '#ff7a3d';
  $('activeListMark').style.background = color;
  $('activeListTitle').textContent = list.name;
  $('activeListMeta').textContent = `${list.sections?.length || 0} ${list.sections?.length === 1 ? 'pattern' : 'patterns'} · ${list.items?.length || 0} questions saved`;
  const items = $('playlistItems'); items.innerHTML = '';
  if (!list.sections?.length && !list.items?.length) { items.innerHTML = '<div class="list-empty-items">Start by creating a pattern subtask. Then add matching DSA questions to that colored group.</div>'; return; }
  const displaySections = list.sections?.length ? list.sections : [{ id: null, name: 'Previously added questions', color, legacy: true }];
  displaySections.forEach(section => {
    const group = document.createElement('section'); group.className = 'pattern-group'; group.style.setProperty('--pattern-color', section.color || '#22c1dc');
    const sectionItems = (list.items || []).filter(item => section.legacy ? !item.section_id : item.section_id === section.id);
    group.innerHTML = `<header><div><span class="pattern-swatch"></span><span class="playlist-card-type">${section.legacy ? 'EXISTING QUESTIONS' : 'PATTERN SUBTASK'}</span><h3>${escapeHtml(section.name)}</h3><p>${sectionItems.length} ${sectionItems.length === 1 ? 'question' : 'questions'}</p></div>${section.legacy ? '' : '<div><button class="btn btn-sm pattern-add-btn">+ Add questions</button><button class="btn btn-sm pattern-delete-btn">Delete</button></div>'}</header><div class="pattern-question-list"></div>`;
    if (!section.legacy) {
      group.querySelector('.pattern-add-btn').onclick = () => { activeSectionId = section.id; renderSourceTree(); openModal('sourceModal'); };
      group.querySelector('.pattern-delete-btn').onclick = () => deleteSection(section);
    }
    const questionList = group.querySelector('.pattern-question-list');
    if (!sectionItems.length) questionList.innerHTML = '<p class="pattern-empty">No questions yet. Add questions from your DSA sheet.</p>';
    sectionItems.forEach(item => {
      const labels = getItemLabels(item); const block = document.createElement('div'); block.className = 'problem-block list-problem-block'; block.style.setProperty('--list-color', section.color || '#22c1dc');
      const problem = labels.problem;
      if (!problem) { block.textContent = labels.title; questionList.appendChild(block); return; }
      const linkedQuestions = problem.linkedQuestions || [];
      block.innerHTML = `
        <div class="problem-row">
          <label class="problem-status"><input type="checkbox" ${problem.completed ? 'checked' : ''} /></label>
          <button class="problem-link-toggle ${linkedQuestions.length ? '' : 'empty'}" title="Open linked questions"><svg class="chevron" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 6l6 6-6 6"/></svg></button>
          <div class="problem-title">${escapeHtml(problem.title)}</div>
          ${linkedQuestions.length ? `<span class="row-link-count">${linkedQuestions.length} weekly</span>` : ''}
          <a class="problem-practice" href="${escapeHtml(problem.practice_url || '#')}" target="_blank" rel="noopener">Solve</a>
          <span class="difficulty difficulty-${escapeHtml((problem.difficulty || 'Other').toLowerCase())}">${escapeHtml(problem.difficulty || 'Other')}</span>
        </div>
        <div class="problem-linked-thread"></div>
        <div class="study-details-summary"></div>
        <button class="btn btn-sm list-remove-question">Remove from list</button>
      `;
      const thread = block.querySelector('.problem-linked-thread');
      const threadTitle = document.createElement('div'); threadTitle.className = 'linked-title'; threadTitle.textContent = `Weekly contest / extra questions for ${problem.title}`; thread.appendChild(threadTitle);
      linkedQuestions.forEach(link => {
        const linkRow = document.createElement('div'); linkRow.className = 'linked-item';
        linkRow.innerHTML = `<div class="linked-item-main"><a href="${escapeHtml(link.url)}" target="_blank" rel="noopener">${escapeHtml(link.title)}</a><span class="linked-platform">${escapeHtml(link.source_platform || 'Link')}</span></div>${link.note ? `<div class="linked-note">${escapeHtml(link.note)}</div>` : ''}`;
        thread.appendChild(linkRow);
      });
      const addLinkButton = document.createElement('button'); addLinkButton.className = 'add-link-btn'; addLinkButton.textContent = '+ Add related question'; addLinkButton.onclick = () => openLinkedQuestionModal(problem); thread.appendChild(addLinkButton);
      renderStudyDetails(block.querySelector('.study-details-summary'), item, problem.title);
      block.querySelector('.problem-link-toggle').onclick = () => block.classList.toggle('links-open');
      block.querySelector('input').onchange = event => updateProblemProgress(problem.id, event.target.checked);
      block.querySelector('.list-remove-question').onclick = () => removeItem(item.id);
      questionList.appendChild(block);
    });
    items.appendChild(group);
  });
}

function getItemLabels(item) {
  for (const topic of treeData) {
    if (item.topic_id === topic.id && !item.subtopic_id) return { type: 'Topic', title: topic.name, context: '' };
    for (const sub of topic.subtopics || []) {
      if (item.subtopic_id === sub.id && !item.problem_id) return { type: 'Pattern', title: sub.name, context: topic.name };
      const problem = (sub.problems || []).find(p => p.id === item.problem_id);
      if (problem) return { type: 'Question', title: problem.title, context: `${topic.name} / ${sub.name}`, problem };
    }
  }
  return { type: 'Saved item', title: 'Question no longer available', context: '' };
}

function openLinkedQuestionModal(problem) {
  activeLinkedProblem = problem;
  $('linkedQuestionContext').textContent = problem.title;
  $('linkedTitle').value = ''; $('linkedUrl').value = ''; $('linkedNote').value = ''; $('linkedPlatform').value = 'LeetCode';
  openModal('linkedQuestionModal');
}

async function saveLinkedQuestion() {
  if (!activeLinkedProblem) return;
  const title = $('linkedTitle').value.trim();
  const url = $('linkedUrl').value.trim();
  if (!title || !url) return alert('Enter both a question title and a link.');
  const response = await apiFetch(`${API_BASE}/problems/${activeLinkedProblem.id}/linked-questions`, {
    method: 'POST', headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ title, url, source_platform: $('linkedPlatform').value, note: $('linkedNote').value.trim() })
  });
  if (!response.ok) { const data = await response.json().catch(() => ({})); return alert(data.error || 'Could not add the linked question.'); }
  closeModal('linkedQuestionModal'); await loadData();
}

async function updateProblemProgress(problemId, completed) {
  const response = await apiFetch(`${API_BASE}/problems/${problemId}/progress`, {
    method: 'PATCH', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ completed })
  });
  if (!response.ok) { alert('Could not save question progress.'); return; }
  await loadData();
}

function formatRevisionDate(value) {
  if (!value) return 'Not scheduled';
  const date = new Date(`${String(value).slice(0, 10)}T00:00:00`);
  return Number.isNaN(date.getTime()) ? String(value) : date.toLocaleDateString();
}

function renderStudyDetails(container, item, problemTitle) {
  const hasDetails = item.approach_note || item.personal_difficulty || item.first_revision_date || item.next_revision_date;
  container.innerHTML = `<div class="study-details-header"><span>Study details</span><button class="btn btn-sm">${hasDetails ? 'Edit details' : '+ Add approach & revisions'}</button></div>${hasDetails ? `<div class="study-details-content">${item.approach_note ? `<p><strong>Approach:</strong> ${escapeHtml(item.approach_note)}</p>` : ''}<div class="study-detail-tags">${item.personal_difficulty ? `<span>My difficulty: ${escapeHtml(item.personal_difficulty)}</span>` : ''}<span>First revision: ${formatRevisionDate(item.first_revision_date)}</span><span>Next revision: ${formatRevisionDate(item.next_revision_date)}</span></div></div>` : ''}`;
  container.querySelector('button').onclick = () => openStudyDetailsModal(item, problemTitle);
}

function openStudyDetailsModal(item, problemTitle) {
  activeStudyItem = item;
  $('studyQuestionTitle').textContent = problemTitle;
  $('approachNote').value = item.approach_note || '';
  $('personalDifficulty').value = item.personal_difficulty || '';
  $('firstRevisionDate').value = item.first_revision_date ? String(item.first_revision_date).slice(0, 10) : '';
  $('nextRevisionDate').value = item.next_revision_date ? String(item.next_revision_date).slice(0, 10) : '';
  openModal('studyDetailsModal');
}

async function saveStudyDetails() {
  if (!activeStudyItem) return;
  const response = await apiFetch(`${API_BASE}/playlists/items/${activeStudyItem.id}/study-details`, {
    method: 'PATCH', headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ approach_note: $('approachNote').value, personal_difficulty: $('personalDifficulty').value, first_revision_date: $('firstRevisionDate').value, next_revision_date: $('nextRevisionDate').value })
  });
  if (!response.ok) { const data = await response.json().catch(() => ({})); return alert(data.error || 'Could not save study details.'); }
  closeModal('studyDetailsModal'); await loadData();
}

async function createList() {
  const name = $('listName').value.trim(); if (!name) { $('listName').focus(); return; }
  const response = await apiFetch(`${API_BASE}/playlists`, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ name, color: $('listColor').value }) });
  if (!response.ok) return alert('Could not create the list. Please try again.');
  const created = await response.json(); activePlaylistId = created.id; closeModal('createListModal'); $('listName').value = ''; await loadData();
}

async function createPattern() {
  const list = activePlaylist(); const name = $('patternName').value.trim();
  if (!list || !name) { $('patternName').focus(); return; }
  const response = await apiFetch(`${API_BASE}/playlists/${list.id}/sections`, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ name, color: $('patternColor').value }) });
  if (!response.ok) {
    const data = await response.json().catch(() => ({}));
    return alert(data.error || 'Could not create the pattern. Restart the local server and try again.');
  }
  const created = await response.json(); activeSectionId = created.id; $('patternName').value = ''; closeModal('patternModal'); await loadData();
}

async function addItem(topicId, subtopicId = null, problemId = null) {
  const list = activePlaylist(); const section = activeSection(); if (!list || !section) return alert('Create or select a pattern first.');
  const duplicate = list.items?.some(i => i.section_id === section.id && i.problem_id === problemId);
  if (duplicate) return alert('That item is already in this list.');
  const response = await apiFetch(`${API_BASE}/playlists/${list.id}/items`, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ topic_id: topicId, subtopic_id: subtopicId, problem_id: problemId, section_id: section.id }) });
  if (!response.ok) {
    const data = await response.json().catch(() => ({}));
    return alert(data.error || 'Could not add that question. Please try again.');
  }
  await loadData();
}

async function deleteSection(section) {
  if (!confirm(`Delete the pattern "${section.name}" and its questions?`)) return;
  const response = await apiFetch(`${API_BASE}/playlists/sections/${section.id}`, { method: 'DELETE' });
  if (!response.ok) return alert('Could not delete the pattern.');
  activeSectionId = null; await loadData();
}

async function removeItem(itemId) {
  const response = await apiFetch(`${API_BASE}/playlists/items/${itemId}`, { method: 'DELETE' });
  if (!response.ok) return alert('Could not remove the item.'); await loadData();
}

async function deleteActiveList() {
  const list = activePlaylist(); if (!list || !confirm(`Delete "${list.name}" and all of its saved items?`)) return;
  const response = await apiFetch(`${API_BASE}/playlists/${list.id}`, { method: 'DELETE' });
  if (!response.ok) return alert('Could not delete the list.'); activePlaylistId = null; await loadData();
}

function renderSourceTree() {
  const section = activeSection(); const root = $('sourceTree'); root.innerHTML = section ? `<div class="source-target" style="--pattern-color:${escapeHtml(section.color || '#22c1dc')}">Adding questions to <strong>${escapeHtml(section.name)}</strong></div>` : '';
  treeData.forEach(topic => {
    const section = document.createElement('section'); section.className = 'source-topic';
    const heading = document.createElement('div'); heading.className = 'source-topic-heading'; heading.innerHTML = `<strong>${escapeHtml(topic.name)}</strong>`; section.appendChild(heading);
    (topic.subtopics || []).forEach(sub => {
      const block = document.createElement('div'); block.className = 'source-subtopic';
      const row = document.createElement('div'); row.className = 'source-subtopic-row'; row.innerHTML = `<span>${escapeHtml(sub.name)}</span>`; block.appendChild(row);
      (sub.problems || []).forEach(problem => { const p = document.createElement('button'); p.className = 'source-problem'; p.innerHTML = `<span>${escapeHtml(problem.title)}</span><small>${escapeHtml(problem.difficulty || '')}</small>`; p.onclick = () => addItem(topic.id, sub.id, problem.id); block.appendChild(p); }); section.appendChild(block);
    }); root.appendChild(section);
  });
}

function startLogin() {
  $('authError').textContent = ''; auth.setPersistence(firebase.auth.Auth.Persistence.LOCAL).then(() => auth.signInWithPopup(new firebase.auth.GoogleAuthProvider())).catch(error => { $('authError').textContent = error.code === 'auth/popup-blocked' ? 'Allow pop-ups and try again.' : error.message; });
}

$('newListBtn').onclick = () => openModal('createListModal'); $('emptyNewListBtn').onclick = () => openModal('createListModal'); $('saveListBtn').onclick = createList;
$('newPatternBtn').onclick = () => openModal('patternModal'); $('savePatternBtn').onclick = createPattern; $('deleteListBtn').onclick = deleteActiveList; $('googleLogin').onclick = startLogin;
$('saveLinkedQuestionBtn').onclick = saveLinkedQuestion;
$('saveStudyDetailsBtn').onclick = saveStudyDetails;
$('signOutBtn').onclick = () => auth.signOut(); document.querySelectorAll('[data-close]').forEach(button => button.onclick = () => closeModal(button.dataset.close));
auth.onAuthStateChanged(async user => { currentUser = user; $('userName').textContent = user ? (user.displayName || user.email || 'Signed in') : 'Not signed in'; $('signOutBtn').hidden = !user; if (!user) { openModal('loginModal'); return; } closeModal('loginModal'); try { await loadData(); } catch (error) { $('playlistNav').innerHTML = `<p class="sidebar-empty">${escapeHtml(error.message)}</p>`; } });
