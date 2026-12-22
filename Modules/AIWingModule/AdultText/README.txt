HOW TO FILL IN THE ADULT SCENES

Each .txt file here is one scene with the android. The notes at the top of the
file say where it happens, how the player got there and what the subtext is.
Paste the finished text under the notes and save. No code changes are needed.
While a file has no text, the game shows a short fade-out instead.

Only change what's inside the files, not their names.

FORMAT
  Blank line           new paragraph
  ---                  (alone on a line) new page, the player presses Continue
  == ai_vagina ==      starts a section. The game uses the first of these that
                       has text and fits: ai_both, ai_penis, ai_vagina,
                       pc_penis, pc_vagina, default. Text without a section
                       header counts as "default".
  # note               never shown to the player
  @anim Stage action first second
                       (at the top of a page) changes the 3D animation.
                       Example: @anim Hug kiss pc ai

TAGS
  [say=pc]Hello.[/say]        the player speaks
  [say=ai]Hello.[/say]        the android speaks
  {ai.name} {ai.he} {ai.him} {ai.his} {ai.himself}
  {ai.He} {ai.His}            same, with a capital letter
  {ai.verbS('look')}          "looks", or "look" if they go by "they"
  {ai.verbS('reach', 'reaches')}   for verbs that don't just add an "s"
  {ai.isAre}                  "is" or "are"
  Right after {ai.name}, write plain "looks" or "is" instead. Those two tags are
  for sentences that use {ai.he}.
  {pc.name}                   the player's name

The tags matter: the player picks the android's name, body and pronouns.

EXAMPLE
  == default ==
  {ai.He} {ai.verbS('look')} at you.

  [say=ai]Come here.[/say]
  ---
  @anim Hug hug pc ai
  You do.
