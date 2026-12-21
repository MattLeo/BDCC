HOW TO FILL IN THE ADULT SCENES

Each .txt file here is one scene. The notes at the top of the file say who is in
it, where it happens, how the player got there and what the subtext is. Paste the
finished text under the notes and save. No code changes are needed. While a file
has no text, the game shows a short fade-out instead.

Only change what's inside the files, not their names.

FORMAT
  Blank line           new paragraph
  ---                  (alone on a line) new page, the player presses Continue
  == open ==           starts a section. The game picks the section that fits the
                       characters' bodies or mind, and uses "default" if none does.
                       Text without a section header counts as "default".
  # note               never shown to the player
  @anim Stage action first second
                       (at the top of a page) changes the 3D animation.
                       Example: @anim Hug hug pc ellis

TAGS
  [say=pc]Hello.[/say]        the player speaks
  [say=npc]Hello.[/say]       the other character speaks (use "ellis" in his scenes)
  {npc.name} {npc.he} {npc.him} {npc.his} {npc.himself}
  {npc.He} {npc.His}          same, with a capital letter
  {npc.verbS('look')}         "looks", or "look" if they go by "they"
  {npc.isAre}                 "is" or "are"
  {pc.name}                   the player's name

The tags matter: ferals and clones can have any body or gender.

EXAMPLE
  == default ==
  {npc.He} {npc.verbS('look')} at you.

  [say=npc]Come here.[/say]
  ---
  @anim Hug hug pc npc
  You do.
