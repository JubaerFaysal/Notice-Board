# AI prompts log

Built with Claude Code. This file lists every prompt I sent, in order, grouped by the phase it belonged to. Long pasted material (the assignment brief) is summarised; short prompts are verbatim. Notes in *italics* say what the AI got wrong or what I changed.

## Setup

1. **Brief and pairing prompt.** I pasted the assignment brief (the notice board spec, the mock JSON, the palette, the deliverables) together with a working agreement: Flutter 3 with Riverpod codegen, go_router, Dio, freezed, easy_localization, shared_preferences and connectivity_plus; `features/<name>/{data,domain,presentation}`; no hard-coded text, colours or spacing; work in six phases (scaffold, data, list and states, interaction, quality, docs); after each phase run build_runner, `dart format` and `flutter analyze`, summarise, propose a commit message and wait for me. It ended with "Start with Phase 1."

## Phases 1 to 4: scaffold, data, list and states, interaction

2. Continue
3. continue
4. Try to keep it simple, continue

*Prompt 4 was a correction: the AI was adding more structure than the task needs.*

## Shimmer and refresh behaviour

5. When i refresh , show shimmer
6. which package you use for shimmer
7. Use package, and try to keep my project simple
8. Check my shukhee app, how shimmer is used, use here same way
9. when i refresh the page, show only shimmer , don't show the circular progress
10. When i pull that time only show the circular button then show the shimmer

*Prompts 6 to 8: `shimmer` is outside the brief's package list, so I asked first, approved it, and had the AI copy the pattern from my other app. Prompts 9 and 10 settled the final behaviour: spinner only while pulling, then the skeleton. The AI's first version kept showing the previous error or list while reloading; it was rewritten to show the skeleton on every load.*

## Visual design

11. Let's improve the ui, use those color combination as requirement said: #0891B2 #E6F6FA #0F2530 #E5484D / Use a switch button to switch the language
12. Keep the বাং and EN within the language switch button for better understanding
13. Perfect, now can you add some more filter chip like exams, classes etc
14. two chip row is looking awakward, can make it beautiful
15. *(image of a card with a corner category tab)* Let's improve the ui for card, In card show the category similar to this image
16. where did all my data goes
17. Perfect chip, now can you improve the ui for the card
18. remove the icon, it's unnecessary
19. let's improve the chip, when we select a chip its icon is black, keep the text and icon color same as appbar color when it selected
20. keep the icons of the chip, not a tic icon when selected
21. Mark all as read icon in appbar is not visible,
22. Improve the shimmer with the card content
23. *(image of a sample UI)* Here is the sample ui , try to keep the similar ui
24. keep the top right corner chip
25. remove the divider with read section, if there is any link show view attatchment
26. i want to show the view attatchment button without tapping the card

*Prompt 16: I thought my work had disappeared mid-session. The AI checked the project (12 notices, all source files, analyze clean) and confirmed nothing was lost. Several prompts changed earlier decisions (for example the chevron and the selected-chip colour); the latest instruction or sample image won each time. The selected chip's black circle (prompt 19) was the built-in check-mark background and was removed.*

## Splash, commits and docs

27. add a commit with proper message
28. before commit remove all the comments *(interrupted the first commit)*
29. Make suitable splash screen for this project
30. commit it
31. Now complete the final task, complete the readme file in professional way with all the app screenshot

## Corrections I made along the way

- The AI's first mark-all-read refetched the list, adding a second 5-second wait and consuming the "fail next load" flag. I caught it in review; it now takes the unread ids it already has.
- A scripted edit silently missed after `dart format` reflowed the code, so the Unread filter dropped a just-opened notice. A controller test exposed it, and the AI fixed it and added the test.
- The app bar title stayed English after switching to Bangla because the screen did not watch the locale. Found by switching languages on the simulator.
- Dependency conflict between freezed 3 and riverpod_generator 4: the AI proposed the freezed prerelease and flagged the trade-off; I accepted it (see the README).
