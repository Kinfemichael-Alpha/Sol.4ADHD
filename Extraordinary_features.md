# Extraordinary Features: Solnest (S2)

> Purpose: turn the 234 real-life ADHD / discipline-routine problems (S1) into concrete, offline-first, on-device solutions.
> Constraint: **no internet required**. No cloud AI. No account. Data stays on the phone.
> Product rule: **one screen, one next action, no shame**.

## 0) How to read this document

- **Part A** explains *why* these problems happen (root causes).
- **Part B** defines the "genius" offline solution mechanisms (building blocks).
- **Part C** maps **every S1 problem (1-234)** to a solution mechanism. No problem is skipped.
- **Part D** gives a realistic build order.

This is a product/engineering blueprint, not medical advice. Solnest is a self-help tool, not a diagnosis or treatment.

---
## Part A — Root causes (why these 234 problems happen)

These are the real mechanisms behind most items in S1. One problem can have several causes.

1. **Working-memory drop**: thoughts/instructions disappear before they are acted on.
2. **Task initiation failure (activation wall)**: the brain knows what to do but cannot start without urgency/interest.
3. **Time blindness**: duration, "how long left", and future deadlines are not felt accurately.
4. **Executive planning overload**: too many steps/choices; no clear first step or priority.
5. **Attention volatility**: distractibility on boring tasks + hyperfocus on stimulating tasks.
6. **Transition friction**: stopping/switching/returning after interruption is costly.
7. **Object/action blindness**: "out of sight = out of mind"; forget objects, meds, messages, bills.
8. **Reward/dopamine mismatch**: delayed rewards don't motivate; immediate comfort wins.
9. **Emotional dysregulation / shame / RSD**: frustration, rejection sensitivity, all-or-nothing thinking.
10. **Sleep-circadian drift**: late sleep -> low morning energy -> worse executive function.
11. **Decision fatigue**: small repeated choices drain the start energy.
12. **Memory/context fragmentation**: information lives in many places; no single trusted system.
13. **Understimulation / overload swing**: needs stimulation to start, but too much input causes paralysis.
14. **Friction & environment mismatch**: the right action is physically/digitally harder than the wrong one.

**Design consequence:** the app must not ask the user to "try harder". It must **externalize** memory, time, steps, cues, and starting energy.

---
## Part B — The solution building blocks (offline, on-device)

Each block is implementable with Android + Flutter, local storage, local notifications, local sensors/ML. No server.

### B1. One-Tap Capture Inbox (external working memory)
- One button/widget/share-sheet to capture text (and optional voice note). Saved locally with timestamp.
- Auto-tags: time-of-day, source (share/widget/app). No typing required beyond the thought.
- "Capture now, sort later" inbox; nothing is lost.

### B2. Next-Action Breaker (rule-based, no AI)
- Turns a vague task into the smallest physical first action using local templates.
- Templates by problem type: clean, message, pay, study, cook, leave home, exercise, admin.
- Rule engine (on-device): if task has no verb -> suggest verb; if > 5 words -> propose a 2-minute starter step; always produce **one** next action.

### B3. 2-Minute Ramp + Commitment Ladder
- "Just start for 2 minutes" timer. At end: *stop / +2 min / +5 min / finish*.
- Reduces activation wall; stopping is allowed (no shame).

### B4. Time Reality Engine (on-device personal model)
- Visual timer (ring) + spoken/large remaining time.
- **Personal duration estimator**: stores actual durations locally per task type and shows "last time this took X".
- "Leave by" calculator: deadline minus prep minus travel buffer (user-set) = start/leave time.
- Time anchors: gentle chimes at 25/50/75% (optional).

### B5. Gentle Nudge Escalator (local notifications)
- Escalating, varied local notifications (gentle -> firm) until answered.
- Actions on notification: Done / Snooze 10m / Start 2 min / Open.
- Quiet hours, catch-up on reboot, exact-alarm fallback, battery-help page.
- "Last nudge stays" (ongoing) so it cannot be missed silently.

### B6. Routine Engine (tiny, flexible, no shame)
- Morning/evening routine checklists with tiny versions.
- "Bad day mode": show only the 1-3 essentials.
- Streaks are kind: freeze/gift-a-day/restart-without-shame; never reset to zero with punishment.
- One-tap "did tiny / did full / skip" with undo.

### B7. Launch Pads (context checklists)
- Pre-made checklists: Leaving home, Bedtime, Before meeting, Before cooking off heat.
- "Launch pad" card on Home at the right time window (rule-based schedule).

### B8. Object & Action Finder (local memory)
- "Where I put it" note/photo: keys/wallet/docs saved locally with timestamp.
- "Did I do it?" quick confirm logs (door locked, stove off, meds taken) with a single tap.

### B9. Decision Reducer
- Constrained choices: pick 1 of 3, not from infinity.
- Defaults/favorites: saved meals, outfits, first steps, "usual" routine.
- "Good enough" prompts (time-boxed choice: 60 seconds to pick).

### B10. Focus Bubble (on-device)
- Silent focus timer (no Pomodoro pressure) + optional ambient sound (offline asset).
- Distraction parking lot: when a thought pops up, capture to B1 without leaving.
- Session end cue (sound/vibration) and "return" nudge after break.

### B11. Transition Bridges
- "Wrap up in 5/2 minutes" warnings before next block.
- "What's next" card shows the single next action after a timer ends.
- Re-entry card: when returning to app, show "You were doing X. Next tiny step is Y."

### B12. Daily/Weekly Review (facts, not judgment)
- Daily: "what got done" (wins) + one small next step for tomorrow.
- Weekly: counts only (wins, check-ins, sessions). No red "missed" charts, no comparison.

### B13. On-device Personalization (learning without cloud)
- Local stats only: average actual duration per task, best completion window, snooze patterns.
- All computation on-device (simple averages/median). Used to suggest better reminders and buffers.
- Explainable: "suggested because it usually takes you 18 min".

### B14. Friction/Environment Helpers (within Android limits)
- Home-screen widget + quick tile for capture/start/done (reduce steps).
- Share-to-capture from any app.
- Persistent/ongoing notification for critical last reminder.
- Optional TTS (on-device) to read the next step aloud.

### B15. Emotion & Energy Safety Rails
- Energy check-in (1-3) -> app shrinks the plan automatically.
- "Reset" micro-step: 60-second grounding/breath timer (offline), then offer one tiny action.
- Self-compassion copy bank (local, neutral). Never guilt, never "streak broken".

### B16. Money/Admin Guardrails (local)
- Bill/reminder items with due date, amount note, and "mark paid" + proof photo/note.
- "Buffer" rule: remind N days before + on due day + overdue nudge.
- Subscription/recurring list (local) with total view.

### B17. Body/Health Gentle Cues (local, no diagnosis)
- Water/meal/meds/movement reminders as opt-in routines (same engine B5/B6).
- "Did I take it?" log (not medical advice). Refill reminder date.
- Bedtime wind-down: dim screen suggestion + step-by-step shutdown checklist.

---
## Part C — Mapping: every S1 problem (1-234) to root cause + solution

Legend: RC = root cause(s) from Part A. SOL = building block(s) from Part B + concrete behavior.

### C1. Morning & waking up (1-14)
- **1. Snooze repeatedly** — RC: 2,8,10. SOL: B5+B6 alarm-style nudge with "wake action" (must tap one action: water/stand/light) to dismiss; B17 bedtime wind-down to improve sleep; B13 learns realistic wake window.
- **2. Many alarms then turn off** — RC: 2,10. SOL: B5 escalating nudges; "last alarm ongoing" (B5); B6 morning launch pad shown on unlock.
- **3. Wake up confused why** — RC: 1,4. SOL: B6 morning card shows "Today's one thing" + first step (set night before).
- **4. Mind awake body not** — RC: 2,10. SOL: B3 2-minute ramp ("sit up for 2 min"), B17 light/movement cue in morning routine.
- **5. Morning phone scrolling** — RC: 8,5. SOL: B6 "phone after step 1" routine; B14 widget shows one next action before unlock-scroll habit; B10 focus timer for first 5 min.
- **6. Small morning decision blocks** — RC: 11,4. SOL: B9 defaults (outfit/meal presets), B6 pre-decided morning checklist.
- **7. Delay shower** — RC: 2,14. SOL: B2 next action "turn on water"; B3 2-minute ramp.
- **8. Forget morning meds/vitamins** — RC: 7,1. SOL: B5 reminder + B8 "did I take it" log + widget quick-tap "Taken".
- **9. Skip breakfast / can't decide** — RC: 11,7. SOL: B9 saved 3 breakfast defaults; B5 gentle morning cue; B17 meal log.
- **10. Underestimate morning time** — RC: 3. SOL: B4 leave-by calculator + B13 personal morning duration.
- **11. Inconsistent morning routine** — RC: 12,4. SOL: B6 routine engine with tiny version; B12 shows what worked.
- **12. One small snag ruins whole day** — RC: 9. SOL: B15 salvage/bad-day mode (shrink to 1 essential) + self-compassion copy.
- **13. Can't get self/kids ready on time** — RC: 3,4,1. SOL: B6 timed launch pad checklist; B4 time anchors; B7 "leaving home" pad.
- **14. Start day exhausted/anxious** — RC: 9,10. SOL: B17 wind-down night routine; B15 60-sec reset; B6 "one small win first".

### C2. Hygiene & getting ready (15-25)
- **15. Forget/delay brushing teeth** — RC: 7,2. SOL: B6 routine checklist + B5 anchored reminder.
- **16. Forget/delay shower** — RC: 2,7. SOL: B6 routine step + B3 2-minute ramp.
- **17. Lose time in shower** — RC: 3,5. SOL: B4 visual timer (waterproof-mode: loud/vibrate end cue) with spoken time.
- **18. Leave wet towel / not use** — RC: 7,14. SOL: B7 bathroom checklist tiny step "hang towel" prompt after shower timer ends.
- **19. Choosing clothes takes long** — RC: 11,4. SOL: B9 outfit presets/favorites; "pick from 2" option.
- **20. Can't find clean clothes** — RC: 12,7. SOL: B6 laundry routine cue; B8 "hamper/laundry day" checklist.
- **21. One shoe missing, time lost** — RC: 7,12. SOL: B8 "where I put it" photo/note; B7 leaving-home checklist.
- **22. Forget keys/bag/phone/wallet location** — RC: 7,1. SOL: B8 object finder + B7 leaving-home launch pad; B14 widget "check keys".
- **23. Leave home forgetting important item** — RC: 1,7. SOL: B7 leaving-home checklist (custom items) shown at leave-by time.
- **24. Check door lock repeatedly** — RC: 1,9. SOL: B8 "did I do it?" one-tap lock confirmation with timestamp.
- **25. Not prepared for appointment/work items** — RC: 4,3. SOL: B7 "before meeting/leave" pad + B4 prep buffer in leave-by calc.

### C3. Time blindness (26-36)
- **26. Can't estimate task duration** — RC: 3. SOL: B4 visual timer + B13 personal duration history ("usually 18 min").
- **27. "5 minutes" becomes 40** — RC: 3. SOL: B4 time anchors + end cue; B13 shows real average.
- **28. Don't notice time passing** — RC: 3,5. SOL: B4 visible ring timer + periodic gentle chime; B10 focus session with anchors.
- **29. Deadline feels far so no action** — RC: 3,8. SOL: B4 break deadline into "start by" milestones; B5 early nudges.
- **30. Always arrive late** — RC: 3,4. SOL: B4 leave-by calculator (prep+travel buffer) + B5 "leave now" nudge.
- **31. Miscalculate wake-up time** — RC: 3. SOL: B4 reverse planner from arrival time; B13 learns buffers.
- **32. Overpack the day** — RC: 3,4. SOL: B9 "today max 3" constraint; B4 shows total estimated time.
- **33. "Still time" then panic** — RC: 3. SOL: B4 milestone anchors at 50/25/10% remaining; B5 warning nudge.
- **34. Hard to remember when things happened** — RC: 1,12. SOL: B12 daily log/wins timeline (automatic timestamps).
- **35. Forget prep/travel time** — RC: 3. SOL: B4 leave-by includes prep/travel buffers (saved defaults).
- **36. Repeated last-minute rush** — RC: 3,2. SOL: B5 staged nudges (T-60/T-15/leave now) + B2 "smallest prep step".

### C4. Task initiation (37-48)
- **37. Can't start even easy task** — RC: 2. SOL: B3 2-minute ramp + B2 one next action.
- **38. Know what to do but body won't move** — RC: 2,13. SOL: B3 commitment ladder; B15 60-sec reset then start.
- **39. Don't know first step** — RC: 4. SOL: B2 Next-Action Breaker templates.
- **40. Task feels too big** — RC: 4,9. SOL: B2 break into tiny steps; show only step 1.
- **41. Wait for perfect mood/time** — RC: 9,2. SOL: B15 "good enough to start" copy; B3 2-minute rule.
- **42. Think/worry instead of starting** — RC: 9,4. SOL: B1 worry dump then B2 convert to one next action.
- **43. Not interesting = no start** — RC: 8. SOL: B3 tiny ramp; B10 body-doubling timer; B15 reward/win after.
- **44. "Not now" repeated** — RC: 2,8. SOL: B5 snooze with limit + "start 2 min instead" option.
- **45. Only urgency makes you start** — RC: 8,3. SOL: B4 artificial milestones + B5 staged nudges create gentle urgency.
- **46. Productive procrastination** — RC: 8,4. SOL: B9 Today-3 (one real priority) + B10 focus bubble on it.
- **47. Opening the task feels hard** — RC: 14,2. SOL: B14 widget/quick tile opens task directly; B2 "open the file" as step 1.
- **48. Avoid opening email/message for weeks** — RC: 9,2. SOL: B2 "open only, don't reply" micro-step; B3 2-minute; B15 shame-free copy.

### C5. Focus & attention (49-60)
- **49. Easily distracted** — RC: 5. SOL: B10 focus bubble; B1 distraction parking lot; B14 quick capture widget.
- **50. Read but not absorb** — RC: 5,1. SOL: B10 short focus blocks + B2 "read one section" step; B12 note key point.
- **51. Mind wanders in meeting/conversation** — RC: 5. SOL: B1 quick capture note; B8 meeting checklist "one key point" (post-meeting).
- **52. Miss end of instructions** — RC: 1,5. SOL: B1 capture immediately (text/voice note) + B2 convert to checklist.
- **53. Re-read same page** — RC: 1,5. SOL: B10 10-min block; B2 "summarize 1 line" step.
- **54. Many tabs/apps, nothing finished** — RC: 5,4. SOL: B9 one-thing mode (Today 1) + B10 session; B11 re-entry card.
- **55. Sound/visual steals attention** — RC: 5. SOL: B10 ambient sound/focus timer; B15 reduce-motion/calm UI (already principle).
- **56. Miss small details/careless errors** — RC: 5,1. SOL: B7 pre-submit checklist; B2 "check 3 things" micro-step.
- **57. Can't sustain focus on boring task** — RC: 8,5. SOL: B3 2-min ramp + B10 short sprints + B15 reward after.
- **58. Hyperfocus on interesting task** — RC: 5,3. SOL: B4 time anchors/end cue + B5 "wrap up" nudge.
- **59. Forget food/bathroom in hyperfocus** — RC: 5,7. SOL: B5 body-care nudges during long focus (water/stand) opt-in.
- **60. Hard to recall after hyperfocus** — RC: 1. SOL: B12 session note "what I did" auto-timestamped.

### C6. Stop / switch / finish (61-70)
- **61. Start one thing, jump to another** — RC: 5,6. SOL: B1 parking lot for new idea; B10 one-thing card.
- **62. Many unfinished projects** — RC: 6,4. SOL: B12 project list with "next step only"; B9 limit active projects.
- **63. Stop at 90%** — RC: 2,9. SOL: B2 define "done = send/upload"; B3 2-minute finish ramp.
- **64. Can't stop (overrun)** — RC: 5,6. SOL: B4 end cue + B11 wrap-up warning; B5 hard nudge.
- **65. Transition is hard** — RC: 6. SOL: B11 transition bridge (5-min warning + next card).
- **66. Feel angry when interrupted** — RC: 9,6. SOL: B1 "parking note" before switching (save state) so nothing is lost.
- **67. Hard to return after interruption** — RC: 1,6. SOL: B11 re-entry card shows last task + next step.
- **68. Finishing harder than starting** — RC: 2,4. SOL: B2 "finish checklist" (3 tiny closing steps).
- **69. Abandon books/courses/projects** — RC: 8,4. SOL: B6 tiny habit ("1 page"); B12 progress wins; B15 restart-without-shame.
- **70. Done but not submitted/sent** — RC: 2,6. SOL: B2 "send it" as explicit final step + B5 follow-up nudge.

### C7. Planning, priority, decisions (71-82)
- **71. Don't know how to start day** — RC: 4. SOL: B9 Today-3 / one next action card on Home.
- **72. Everything feels urgent** — RC: 4,9. SOL: B9 pick 1 must-do + 1 nice-to-do; B15 calm copy.
- **73. Can't prioritize** — RC: 4. SOL: B2 rule: "what hurts if missed today?" simple sorter (local).
- **74. Can't break big task down** — RC: 4. SOL: B2 Next-Action Breaker templates.
- **75. Make to-do list but don't use** — RC: 12,2. SOL: B14 widget shows only next action; B5 nudge to open.
- **76. To-do list too long** — RC: 4,9. SOL: B9 cap visible items (3 today) + hide rest in backlog.
- **77. Waste time deciding where to start** — RC: 11,4. SOL: B9 "start here" button picks top tiny step.
- **78. Stuck on small decisions** — RC: 11. SOL: B9 60-second choice timer + defaults.
- **79. Delay decisions until others decide** — RC: 11,9. SOL: B9 two-option prompt + default.
- **80. Change plans too often** — RC: 5,4. SOL: B12 "plan of day" locked card; changes logged (awareness).
- **81. Set long goals but no steps** — RC: 4,3. SOL: B2 turn goal into weekly tiny step; B6 routine/habit link.
- **82. Plan breaks -> abandon all** — RC: 9. SOL: B15 bad-day mode + "restart at next step" (not from zero).

### C8. Working memory & forgetting (83-96)
- **83. Idea disappears instantly** — RC: 1. SOL: B1 one-tap capture/widget/share.
- **84. Enter room and forget why** — RC: 1. SOL: B1 quick capture before moving; B14 widget note.
- **85. Forget names immediately** — RC: 1. SOL: B1 "person note" quick save after meeting.
- **86. Forget instructions minutes later** — RC: 1. SOL: B1 capture + B2 checklist.
- **87. Lose words mid-sentence** — RC: 1. SOL: B1 quick note to hold thought; (supportive, not a cure).
- **88. Forget meetings/appointments** — RC: 1,3. SOL: B5 scheduled reminders with lead time + ongoing last nudge.
- **89. Promise then forget** — RC: 1. SOL: B1 capture promise -> B5 reminder.
- **90. Forget to pick up/drop child (dangerous)** — RC: 1,3. SOL: B5 high-priority repeating reminder + ongoing persistent notification; B7 leave pad. (Safety-critical: use loud/persistent.)
- **91. Forget food on stove** — RC: 1,7. SOL: B4 timer with loud end cue + B5 ongoing alert; B8 "stove off" confirm.
- **92. Forget boiling water/coffee** — RC: 1. SOL: B4 one-tap timer presets.
- **93. Read message, forget to reply** — RC: 1,2. SOL: B1 capture "reply to X" + B5 follow-up nudge.
- **94. Forget passwords/PINs** — RC: 1. SOL: B8 secure local note hint (not storing actual secrets insecurely); encourage device password manager.
- **95. Forget what you studied** — RC: 1. SOL: B12 quick 1-line summary after session (local).
- **96. Forget borrowed money/item** — RC: 1. SOL: B16/B8 log with reminder.

### C9. Organization & clutter (97-107)
- **97. Desk/room gets messy** — RC: 12,4. SOL: B2 "reset 5 items" micro-clean; B3 2-min timer.
- **98. Keep clutter "for later"** — RC: 11,9. SOL: B9 60-sec decide rule (keep/bin/donate) + B2 tiny area.
- **99. Lose important paper** — RC: 12. SOL: B8 photo+note storage (local) tagged "docs".
- **100. Put item away then forget where** — RC: 7,1. SOL: B8 object finder (photo/note/timestamp).
- **101. Bag/pocket mess** — RC: 12. SOL: B7 daily "empty pockets" mini checklist.
- **102. Can't organize files/phone** — RC: 4,12. SOL: B2 "organize 5 files" tiny step; B9 defaults/folders.
- **103. Buy duplicates because lost** — RC: 7,12. SOL: B8 object finder + B16 simple inventory note.
- **104. Clothes pile up** — RC: 2,14. SOL: B6 laundry routine; B3 2-min pickup.
- **105. Don't return items to place** — RC: 14,7. SOL: B7 "reset room 2 min" end-of-day; B8 home for keys.
- **106. Start cleaning then get sidetracked** — RC: 5,6. SOL: B10 focus timer for cleaning; B1 parking lot for found items.
- **107. Clutter causes stress but hard to start** — RC: 9,2. SOL: B3 2-min ramp + B15 bad-day mode "one surface only".

### C10. Routine & consistency (108-118)
- **108. New habit lasts 2-3 days** — RC: 8,9. SOL: B6 tiny version + B5 cues; B12 wins.
- **109. Miss one day -> quit all** — RC: 9. SOL: B6 never-zero/kind streak + gift day + restart.
- **110. Can't do same thing same time** — RC: 3,10. SOL: B5 flexible window reminders (not rigid) + anchor to existing event.
- **111. Routine collapses after change/travel** — RC: 12,6. SOL: B6 "minimum routine" pack (3 items) + B15 salvage mode.
- **112. Keep switching reminder systems** — RC: 8,12. SOL: B14 one home for capture/reminders; simple, stable.
- **113. Buy tools but don't use them** — RC: 8,2. SOL: B15 no-shame; B9 one tool at a time (core Solnest model).
- **114. Hard to build good habit long-term** — RC: 8. SOL: B6 tiny steps + visible local progress.
- **115. Repeat bad habits despite knowing** — RC: 8,14. SOL: B14 friction helpers (reminders, replacement routine) + B12 awareness; realistic, not moralizing.
- **116. "Start Monday" loop** — RC: 9,2. SOL: B3 start now for 2 min; B15 restart today.
- **117. Can't self-start without external pressure** — RC: 2,8. SOL: B5 nudges + B10 body-doubling timer + accountability to self via B12.
- **118. Burst of motivation then drop** — RC: 8. SOL: B6 system over motivation: tiny defaults + reminders.

### C11. Evening & sleep (119-129)
- **119. Bedtime procrastination** — RC: 8,3. SOL: B17 wind-down alarm + B4 "bed in 30 min" countdown; B6 bedtime routine.
- **120. Racing thoughts at night** — RC: 9,1. SOL: B1 brain dump before bed; B15 60-sec breathing/reset.
- **121. Long phone/TV at night** — RC: 8,5. SOL: B6 bedtime checklist "phone dock" step; B5 wind-down nudge (within app limits).
- **122. No bedtime routine** — RC: 4,12. SOL: B6 bedtime routine template (tiny).
- **123. Forget night meds** — RC: 7. SOL: B5 reminder + B8 taken log.
- **124. Don't prepare for tomorrow** — RC: 2,4. SOL: B6 evening 2-min prep checklist + B9 pick tomorrow's one thing.
- **125. Start work late at night** — RC: 3,2. SOL: B4 time anchors during day; B12 shows pattern; B5 evening cut-off nudge.
- **126. Can't fall asleep on time** — RC: 10,9. SOL: B17 wind-down routine + B15 calming timer; (no medical claim).
- **127. Hard to wake because slept late** — RC: 10. SOL: B17 earlier wind-down cue; B13 realistic wake target.
- **128. Sleep loss worsens focus/mood** — RC: 10. SOL: B12 correlates sleep note with energy (local) to show pattern.
- **129. Inconsistent sleep schedule** — RC: 10,6. SOL: B5 consistent wind-down window; B15 bad-day mode when sleep was poor.

### C12. Work & school (130-145)
- **130. Delay opening/replying emails** — RC: 2,9. SOL: B2 "open 1 email" micro-step; B3 2-min.
- **131. Miss deadlines** — RC: 3,2. SOL: B4 milestones + B5 staged reminders.
- **132. Late to meetings** — RC: 3. SOL: B4 leave-by/join-by nudge.
- **133. Lose focus in meetings** — RC: 5. SOL: B1 capture notes; B10 minimal "meeting mode" note.
- **134. Forget/mix instructions** — RC: 1. SOL: B1 capture -> checklist.
- **135. Careless mistakes** — RC: 5. SOL: B7 pre-submit checklist (3 checks).
- **136. Start big project then stop** — RC: 4,6. SOL: B2 next-step only; B11 re-entry card.
- **137. Messy desk/workspace** — RC: 12. SOL: B3 2-min reset; B7 end-of-day desk reset.
- **138. Lose documents/files** — RC: 12. SOL: B8 local note/photo; consistent naming tip template.
- **139. Can't sit for long task** — RC: 5,8. SOL: B10 short focus sprints; B3 ramp.
- **140. Avoid hard tasks** — RC: 9,2. SOL: B2 smallest step; B3 2-min; B15 no-shame.
- **141. Interrupt others impulsively** — RC: 5 (inhibition). SOL: B1 "hold thought" notepad; B10 meeting capture.
- **142. Get bored quickly while studying** — RC: 8. SOL: B10 short timers + variety breaks; B6 tiny daily.
- **143. Cram homework last minute** — RC: 3,2. SOL: B4 backward plan; B5 milestones.
- **144. Inconsistent performance** — RC: 10,5,9. SOL: B13 pattern view (energy/sleep vs output) local; B15 bad-day mode.
- **145. Job loss / frequent job changes** — RC: cumulative. SOL: B12 evidence of wins; B7 work routines; (support tool, not a job solution).

### C13. Money & admin (146-156)
- **146. Forget bills (rent, internet)** — RC: 7,3. SOL: B16 due-date reminders (N days before + due day) + B5 ongoing.
- **147. Pay late -> fees/interest** — RC: 3,7. SOL: B16 early buffer reminder + "mark paid".
- **148. Don't know account balance** — RC: 12,7. SOL: B16 simple balance/note log (manual, local) + weekly check reminder.
- **149. Impulse buying** — RC: 8 (impulsivity). SOL: B9 24-hour pause list (local) + B16 "want vs need" note; B15 pause timer.
- **150. Small expenses pile up** — RC: 12. SOL: B16 quick expense note + weekly review.
- **151. Make budget but don't follow** — RC: 2,12. SOL: B16 simple caps + B5 check-in reminder; keep tiny.
- **152. Lose receipts/papers** — RC: 12. SOL: B8 photo capture (local).
- **153. Delay tax/forms/admin** — RC: 2,9. SOL: B2 "open form only" step; B3 2-min; B5 deadline nudges.
- **154. Don't read bank notices** — RC: 2,9. SOL: B1 capture + B5 follow-up; B2 next action.
- **155. Can't save for future** — RC: 3,8. SOL: B16 recurring "set aside" reminder + visible progress (local).
- **156. Money anxiety -> avoidance** — RC: 9. SOL: B15 2-min money check ritual; B16 one-number summary (simple).

### C14. Home & chores (157-166)
- **157. Dishes pile up** — RC: 2,14. SOL: B3 2-min dish sprint; B6 evening reset.
- **158. Wash laundry but not dry/fold** — RC: 6,2. SOL: B5 follow-up reminder at cycle end; B2 "fold 5 items".
- **159. Trash not taken out on time** — RC: 7. SOL: B5 recurring reminder anchored to day.
- **160. Delay repairs** — RC: 2,4. SOL: B1 capture issue + B2 next step ("buy tape/measure") + B5.
- **161. Hard to start cooking** — RC: 2,11. SOL: B9 meal defaults; B2 "boil water" first step.
- **162. Shop without list, forget items** — RC: 1,11. SOL: B1 shopping capture list (widget) + B9 default staples.
- **163. Food spoils in fridge** — RC: 7. SOL: B8 fridge note/photo + B5 "use soon" reminder.
- **164. Try to clean all at once then crash** — RC: 4,9. SOL: B2 one-zone cleaning; B10 10-min timer.
- **165. Small chores accumulate** — RC: 2,12. SOL: B6 daily 5-min reset; B12 wins.
- **166. Forget pet/plant care** — RC: 7. SOL: B5 recurring care reminders + B8 done log.

### C15. Food / water / body care (167-174)
- **167. Forget to drink water** — RC: 7. SOL: B5 gentle recurring cue + B8 quick log.
- **168. Forget to eat during hyperfocus** — RC: 5,7. SOL: B5 meal nudge during focus sessions.
- **169. Overeat when finally hungry** — RC: 7,8. SOL: B5 regular meal reminders; B17 simple routine (no diet policing).
- **170. Choose quick junk food** — RC: 11,8. SOL: B9 easy default meals/snacks list.
- **171. No regular meal times** — RC: 10,12. SOL: B6 meal anchors in routine.
- **172. Hard to start exercise** — RC: 2. SOL: B3 2-min start; B6 tiny habit.
- **173. Start gym then stop** — RC: 9,8. SOL: B6 kind streak + restart; B12 wins.
- **174. Notice body signals late** — RC: 7,5. SOL: B5 periodic body-check cue during long sessions.

### C16. Health / meds / appointments (175-181)
- **175. Delay booking doctor** — RC: 2,9. SOL: B2 "call/book" micro-step; B5 reminder.
- **176. Forget/cancel appointments** — RC: 1,3. SOL: B5 lead-time reminders + day-before + ongoing.
- **177. Forget meds on time** — RC: 7. SOL: B5 scheduled reminder + B8 "taken" log + snooze.
- **178. Notice refill late** — RC: 3,7. SOL: B16 refill reminder (days-left count, manual).
- **179. Can't follow health instructions consistently** — RC: 12,8. SOL: B6 tiny routine + B5 cues.
- **180. Ignore symptoms until worse** — RC: 2,9. SOL: B1 symptom note log; B5 "check again" reminder (not diagnosis).
- **181. Delay refill** — RC: 2. SOL: B2 next action + B5 reminder.

### C17. Relationships & social life (182-193)
- **182. See message but reply days later** — RC: 1,2. SOL: B1 "reply later" capture + B5 follow-up.
- **183. Forget/avoid returning calls** — RC: 1,9. SOL: B2 "call back 2 min" script template; B5 reminder.
- **184. Forget to reach out to friends** — RC: 7. SOL: B5 gentle recurring "check in" reminder (opt-in).
- **185. Interrupt / finish sentences** — RC: 5. SOL: B1 hold-thought note; (behavior cue card in-app).
- **186. Look like not listening** — RC: 5. SOL: B1 meeting/convo note-taking mode.
- **187. Forget birthdays/important dates** — RC: 1. SOL: B5 date reminders with lead time.
- **188. Make promises but not keep** — RC: 3,1. SOL: B1 capture + B4 realistic time check + B5 reminder.
- **189. Being late feels disrespectful to others** — RC: 3. SOL: B4 leave-by + B5 "leave now".
- **190. Hard to control words when upset** — RC: 9. SOL: B15 pause timer (60 sec) + draft note before sending.
- **191. Low energy to maintain social ties** — RC: 13,9. SOL: B9 tiny social action ("send one emoji/text"); B6 low-energy mode.
- **192. Others see you as lazy/careless** — RC: 9 (stigma). SOL: B12 wins/evidence log for self; (not to prove to others).
- **193. Repeated conflicts over same issue** — RC: 12. SOL: B1 agreement note + B5 reminders for agreed action.

### C18. Emotions / self-regulation / mental health (194-205)
- **194. Quick frustration/anger** — RC: 9. SOL: B15 60-sec reset (breath/timer) + B1 trigger note.
- **195. Rejection sensitivity** — RC: 9. SOL: B15 pause + reframe prompt (local text) + delay-send note.
- **196. Constant anxiety** — RC: 9,4. SOL: B1 worry dump; B2 next tiny action; B4 make time visible.
- **197. Low self-worth** — RC: 9. SOL: B12 wins log; B15 compassionate copy; no punishment mechanics.
- **198. Comparing self to others** — RC: 9. SOL: B12 personal-only progress (no social comparison features ever).
- **199. Ruminate on mistakes** — RC: 9. SOL: B15 "reset" ritual + B2 one repair step.
- **200. Depression/hopelessness** — RC: 9. SOL: B15 bad-day mode (one tiny action) + B12 wins; **show crisis/support resources note** (static, offline text; not treatment).
- **201. Overthinking** — RC: 9,4. SOL: B1 brain dump + B9 decide in 60 sec / pick default.
- **202. Freeze under stress** — RC: 9,2. SOL: B15 grounding 60 sec + B2 smallest physical action.
- **203. Fast comfort seeking (food/buying/scrolling)** — RC: 8,9. SOL: B15 pause timer + B9 replacement choice ("2-min walk / drink water / tiny task").
- **204. Can't see wins even on good days** — RC: 9,1. SOL: B12 automatic/quick wins capture + daily "finished N things" line.
- **205. Calling self lazy/stupid despite real condition** — RC: 9. SOL: B15 shame-free language everywhere; B12 evidence of effort.

### C19. Impulsivity & risk (206-212)
- **206. Speak without thinking** — RC: impulsivity,5. SOL: B15 pause prompt; B1 draft before send.
- **207. Spend without thinking** — RC: 8,impulsivity. SOL: B16 24-hour pause list + B15 delay timer.
- **208. Quit job/relationship suddenly** — RC: 9,impulsivity. SOL: B15 "wait 24h" note + B1 pros/cons note (local) (support, not control).
- **209. Distracted/fast driving** — RC: 5. SOL: B7 "before driving" checklist; B5 departure reminder so not rushed. (No in-drive blocking claim.)
- **210. Overuse substances (some people)** — RC: 8,9. SOL: B15 urge delay timer + B1 trigger log; show static help resources. (Not treatment.)
- **211. Risky quick decisions** — RC: impulsivity. SOL: B15 10-minute pause rule card + B9 two-option check.
- **212. Choose now-comfort over future result** — RC: 8,3. SOL: B4 make future visible (countdown/milestone) + B16 pause list.

### C20. Big life impacts (213-224)
- **213. Low self-confidence accumulates** — RC: 9. SOL: B12 long-term wins/history (local) shows evidence.
- **214. Potential not realized** — RC: 2,4. SOL: B2 next-action + B3 ramps; small consistent execution.
- **215. Poor school/work outcomes or dropout** — RC: cumulative. SOL: B4/B2/B10 study/work support system; (tool, not guarantee).
- **216. Debt/money trouble** — RC: 3,7,8. SOL: B16 bill guardrails + reminders + pause list.
- **217. Relationships damaged/lost** — RC: 1,3,9. SOL: B5 reminders, B4 leave-by, B1 capture, B15 pause.
- **218. Health worsens (sleep/food/stress)** — RC: 10,7. SOL: B17 gentle routines; B5 cues; B12 patterns.
- **219. Constant feeling of being behind** — RC: 3,9. SOL: B9 Today-3 only; B12 done list; B15 no-shame.
- **220. Feel isolated because others do it easily** — RC: 9. SOL: B15 normalizing, shame-free copy; no comparison.
- **221. Late diagnosis/support** — RC: external. SOL: app provides practical support now; clear "not diagnosis" disclaimer.
- **222. Stop trying after repeated failure** — RC: 9. SOL: B15 restart-without-shame; B6 tiny mode.
- **223. Overall loss of control** — RC: cumulative. SOL: B1+B4+B5+B6 external system = control moved to environment.
- **224. Burnout from overcompensating** — RC: 9,13. SOL: B15 bad-day mode; B9 limit to 3; B12 show enough.

### C21. Meta problems across all areas (225-234)
- **225. Knowing-doing gap** — RC: 2. SOL: B2 next action + B3 2-min ramp + B14 one-tap start.
- **226. Only urgency works** — RC: 8,3. SOL: B4/B5 artificial gentle urgency (milestones, nudges).
- **227. Collapse when external structure disappears** — RC: 12. SOL: B6/B5/B14 app becomes external structure on-device.
- **228. Build complex system then abandon** — RC: 9,4. SOL: Solnest rule: one tool at a time; B6 tiny defaults; no complex setup.
- **229. "Easy for others, hard for me" confusion** — RC: 9. SOL: B15 normalizing language + B12 visible evidence.
- **230. Tool fatigue** — RC: 8,12. SOL: Solnest modular "only what you need"; minimal UI.
- **231. Afraid/late to ask for help** — RC: 9. SOL: B1 prepare help request note/script; B2 smallest ask step.
- **232. System works on good days but not bad days** — RC: 13,9. SOL: B15 bad-day mode auto-shrinks plan.
- **233. One small snag breaks whole system** — RC: 9. SOL: B15 "restart at next step", gift day, never-zero.
- **234. Problems compound into each other** — RC: all. SOL: the combined system B1-B17: capture -> decide next -> start small -> see time -> nudge -> log win. Offline, local, private.

---
## Part D — What Solnest already has vs. what to build next

### Already built (matches building blocks) - updated 2026-12-21
- B1 done: Brain Dump, share to Brain Dump, widget quick actions, parking lot button in timers and Focus Bubble.
- B2 done: First Step with rule-based "Suggest tiny steps" (no AI).
- B3 done: general "Just start 2 minutes" card on Home (reuses the Move ramp).
- B4 done: Visual Timer with end cue and spoken time, Leave-by calculator in Reminders, typical timer length.
- B5 strong: Reminders with snooze/done/nudge/tone/quiet hours/ongoing last nudge.
- B6 strong: Habits with tiny version, freeze/gift day/restart, routines/check-in.
- B7 done: Launch pads mini app (leaving home, going to bed, starting work; editable items, daily reset).
- B8 done: "Did I do it?" mini app (door, stove, medicine, keys).
- B9 done: Decision mini app (60-second good-enough default). A separate "Today-3" list is not built.
- B10 done: Focus Bubble mini app (quiet block, offline ambient sound, parking lot).
- B11 done: re-entry card and transition bridges.
- B12 done: Wins, weekly review with a sentence, daily facts review, today-wins line.
- B13 done: Rhythm mini app and duration memory, on-device only.
- B14 done: widget quick actions, share intent, read-aloud on device, notification actions.
- B15 done: Steady mini app plus no-shame language, gift day, restart, bad-day/low-energy.
- B16 done: Bills mini app (calm status, monthly repeat, remind via Reminders). No proof photo, by design.
- B17 done: Care mini app (gentle body cues, no diagnosis).

### Highest-impact next build order (small, testable, offline)
1. **General "Just Start 2 Minutes" card** on Home for any task (reuse B3 everywhere).
2. **Re-entry card** ("you were doing X") using local last-action state (B11).
3. **Leave-by / prep buffer calculator** inside Reminders (B4).
4. **Personal duration memory** (store actual timer/routine durations locally) (B13).
5. **"Did I do it?" quick confirmations** for door/stove/meds/keys (B8).
6. **Brain Dump -> Next Action templates** (B2) rule-based.
7. **Bills mini app** using reminders engine (B16).
8. **Distraction parking lot button** inside focus/timer screens (B1+B10).

### Genius but realistic rule
The "genius" is not fancy AI. The genius is: **make the right action the easiest action**, at the exact moment, on-device, with zero shame. That directly targets the knowing-doing gap (problem 225), which sits under most of the other 233.
