# Fury's Character Toolset: code notes

Longer explanations of how the code works. They used to sit in the code as comments;
the code keeps a short line and the full text lives here. Grouped by file, in file order.

## Core/Board.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
The board's rules, with no drawing in them: what each cell says and how it looks, the sort
order, the totals row, the line above the columns. The game window (UI/Window.lua) and the
offline viewer both draw what this file hands them, so they cannot disagree.

A column (made in Trackers/*.lua) is a table with:
  key      unique name; a tab lists its columns by key (Data/Views.lua)
  title    column title: text, or function() for a title that comes from saved data
  width    in pixels
  align    "left" or "center" (the default)
  head     hover text of the title: what the column is (text or function())
  value    function(e) -> number or text; also what the column sorts by
  max      number or function(e): makes it a progress cell, violet when value >= max
  display  function(value, e) -> the text shown instead of the plain value
  dim      function(value, e) -> true to show the cell dim
  gold     function(value, e) -> true to show the cell as maxed
  warn     function(value, e) -> true to show the cell amber: it wants your attention
  bar      false: no progress bar behind an in-progress value
  tip      hover text of a cell: text or function(e)
  foot     function(entries) -> the text of the bottom row for this column
  sum      true: the totals row adds the column up (total = function(sum) -> text, optional)
  pick     { field =, values = }: click for a dropdown of your own picks
  note     true: click to edit the note
  icon     function(e) -> texture drawn before the text (game only)
`e` is a board entry: { id =, name =, c = saved character, m = your picks }.
```

## Core/Pages.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
What the other windows say, with no drawing in it: the details of one character, the Start here
page, the brag card, the research timers' top line, and the text for "Copy for Discord".
The game windows (UI/) and the offline viewer draw what this file hands them.

A page is a list of sections: { title =, items = { { key, value, done =, dim = } }, lines = { ... } }.
A line is a text, or { text, bold =, gold =, switch = (a switch from Data/Text.lua), url = true }.
```

## Core/Roster.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
The stored roster. One entry per character, saved under the game's character ID:
  data.characters[id]  what was read from the game the last time you logged in on it
  data.manual[id]      what only you know: role, gear, planned race, note
  data.order           the ids in your board order
A board entry `e` is { id =, name =, c = data.characters[id], m = data.manual[id] }.
```

Above `function Roster:Tracked(id, name, data)`:

```text
Characters to track (Settings > Characters to track): a character taken off the
board is turned off. It is not read when you log in on it, so it stays off until you turn it on.
Saved under its ID, or its name for a row read before 1.5.0.
`data`: the saved data of the account (yours when left out). Every account on this
PC is listed; another account's choice is saved in its own data and counts when it logs in.
```

## Core/Trackers.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
The list of tracked things. Each file in Trackers/ calls CT.Track once (or once per part) with:

  id        short name of the part ("riding", "wallet")
  read      function(c, account): reads it from the game into the character's saved table `c`
            (or into `account` for numbers the whole account shares). Game calls go only in here.
  events    game events after which it is read again
  start     function(queue, current): for events that need more care than "read it again".
            queue() asks for a new read in a few seconds (queue(true): at once); current() is the
            saved table of the character you are on.
  columns   board columns (the fields of a column are listed in Core/Board.lua).
            A tab shows a column by naming its key in Data/Views.lua.
  summary   function(e): items for the "Progress" block of the details window
  sections  function(e): its own blocks in the details window
  export    { { "Column title", function(e) return value end }, ... } for the Excel export

`e` is a board entry: { id =, name =, c = saved character, m = your picks }.
To track something new: add a file here, list it in the manifest, and name its column keys in
a tab in Data/Views.lua. Nothing else needs to change, in game or in the offline viewer.
```

Above `Trackers.ALWAYS = { basics = true, picks = true }`:

```text
Tabs to track (Settings > Tabs to track)
CT.sv.tabsOff = { [view id] = true } for the tabs you turned off; nothing saved = every tab on.
A part is read (and its columns shown, on any tab) only while a tab that reads it is on
(`reads` in Data/Views.lua). These parts are always read: they name the rows.
```

## Core/Util.lua

Above `local questVisitors, questsWalked = {}, false`:

```text
One walk over the character's finished quests per login, shared by every tracker that
needs it (companion intro quests, writ certification). Before, each walked the whole list itself.
A tracker registers what it wants to see with CT.OnQuestWalk when its file loads, and calls
CT.WalkQuests() the first time it needs the answer.
```

## Data/Lines.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
The skill lines on the board, grouped.
name: the line's name as the game shows it (English client). max: its top rank.
(Scribing is not here: it has no skill line. It is learned like recipes, so the board counts it.)
short: column title on the board. keepPeak: the game hides the line when you are cured,
so the board keeps the highest rank it has ever seen instead of dropping to nothing.
```

## Data/Views.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
The tabs of the board. Each names its columns by key; the columns themselves are made by the
files in Trackers/. To show a column on a tab, add its key here.
  live      the tab shows timers, so it redraws once a minute while it is open
  totals    label of the bottom row when it adds up instead of counting maxed characters
  reads     the parts (CT.Track ids) this tab needs. A part is read only while a
            tab that reads it is on (Settings > Tabs to track); see CT.Trackers.Reading.
  summary   function(data, now) -> a line for the top of the tab (and its hover text), instead of the usual one
```

## FurysCharacterTracker.lua

Above `FurysCharacterTracker = {}`:

```text
shared
Fury's Character Toolset: the namespace, the saved data and its upgrade steps.

How the addon is laid out:
  Data/        text shown on screen, the skill lines, the tabs of the board
  Core/        helpers, the list of tracked things, the roster, history, the board's rules, the pages
  Trackers/    ONE FILE PER TRACKED THING: how to read it from the game, which game events make
               it stale, its board columns, its details lines, its export columns
  Game/        what only runs in game: reading (Scan), alerts, startup and slash commands
  UI/          the windows

A file whose first line is "-- shared" makes no game calls while it loads. The offline viewer
(Windows tools) runs those same files in the browser, so the viewer shows what the board shows
without a second copy of the rules.
```

Above `CT.UPGRADES = {`:

```text
Saved data version
Each step runs once, in order, on data saved before it existed. A change to the shape of the
saved data is a new step at the end of this list. Steps only look at the data they are given,
so they can run on every account in the file, whoever is logged in.
```

Above `function CT.IsHome() return CT.live and CT.view == CT.home end`:

```text
Other accounts and megaservers
Every account that plays on this PC saves into the same file, so the board can show any of them.
What you see for another account is what it saved the last time it logged out.
CT.home = the account you are logged in on (in the viewer: nobody). CT.view = the one on the board.
```

## Game/Boot.lua

Above `local pr, pg, pb = T.PANEL:UnpackRGB()`:

```text
The brag card is made
for screenshots, so its middle is solid. The edges still fade like every Fury window.
Its whole card also draws above the board: a window's text draws over another window's
background on the same tier, which is how the board's rows showed through.
```

## Game/CommandCenter.lua

Above `local CT = FurysCharacterTracker`:

```text
This addon's tiles in Fury's Command Center (an optional addon): daily crafting writs still
open on your characters, and the account's daily endeavors still to do (on at install), and
since 1.9.7 "Ready for you": free research slots, riding lessons, daily rewards, unspent skill
points and weeklies left, in one number (off until you turn it on). Research and
riding timers of every character for the "Coming up" list on the Command Center's Bridge tab
(at the end of this file). The Command Center
counts them every few seconds and shows them on its strip and on this addon's card.
Without the Command Center installed, nothing here runs.
```

Above `local REWARDS = { { id = "dungeon", what = GetString(SI_FURYSCHARACTERTRACKER_RANDOM_DUNGEON) }, { i`:

```text
"Ready for you", one number for five things, each on its own line in the hover text.
On the account you are logged in on (the one you can act on):
  research   characters with a free research slot (a finished timer frees its slot), the
             same "needs you" as the research timers window
  riding     characters whose next riding lesson can be bought now
  rewards    the daily random rewards (dungeon, battleground, Tales of Tribute) still waiting
             on the character you are on (they only count for the one you play)
  skill pts  characters with skill points not assigned yet
  weeklies   weekly endeavors left, and the weekly trial and arena with no score this week
Starts turned off on the strip.
```

Above `if CC.RegisterTimeline then`:

```text
"Coming up" on the Command Center's Bridge tab: for every character on the account
you are logged in on, the next research to finish in the next 7 days and the next riding
lesson. One line per character and kind, so a few alts can't fill the list. Asked only while
the Bridge is on screen, and worked out at most every 30 seconds. An older Command Center has
no "Coming up" list, so nothing is handed over.
```

## Game/Scan.lua

Above `local CT = FurysCharacterTracker`:

```text
The reader. Reads the character you are logged in on, one tracked thing at a time (the files in
Trackers/). Everything is read once at login. After that each thing is read again only when one
of its own game events fires (a rank up reads skills, a recipe reads recipes...), a few seconds
later and never in combat.
Those reads are done one tracked thing per step by a LibAsync task, which does
as many steps in a frame as this computer has time for (before: all of them in one frame).
/fct scan and the way out (logout, a loading screen) still read in one go.
```

## Trackers/Activities.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
Daily and weekly things outside crafting: the once-a-day reward of the dungeon finder,
battlegrounds and Tales of Tribute, trial quests handed in, and the account's Challenges.
  c.rewardAt = { dungeon =, battleground =, tribute = }   when each daily reward can be earned again
                                                          (0 = it is waiting now)
  c.trials = { "when;quest name", ... }                   trial quests handed in, newest last
  account.challenges = { daily = "done;total;resets at", weekly = "..." }
```

## Trackers/ClassLines.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
Class skill lines. A character uses three: its own class's, or (with subclassing) up to two
swapped for another class's. Other lines it has trained are kept too. Saved one text per line:
  c.classLines = { "skill line id|line name|rank|class id|class name|state", ... }
state: "a" one of the three in use, "t" being trained, "" trained earlier and not in use.
Class mastery is not kept as a line: it is not earned or ranked, it simply comes with using all
three of your own class's lines, so the board only says which build was picked (pure class or
subclassing). 1.5.0 to 1.5.3 saved it with state "m"; those rows are skipped.
```

## Trackers/Companions.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
Companions. The collectible is account-wide, but each character has to finish a companion's
intro quest before it can summon them. So a companion counts for a character when the intro
quest is done on it, or when you have summoned that companion on it (which also covers characters
that skip the quest after you have unlocked a companion on three others).
  c.companions, c.companionsTotal   short names this character can summon, and how many exist
  data.companionSeen[id][name]      companions summoned on that character
  account.companions[name]          "level;rapport;top rapport;when": read while that companion is out
A companion's level and rapport are the same on every character, and the game only tells them
for the companion that is out, so they fill in as you play with each one.
```

Above `local doneByName = {}`:

```text
Intro quests found by name instead of by ID. Walking every finished quest is slow, so it is done
at most once per login, and only when a companion you own is not accounted for by ID.
The walk is shared with the writ tracker (CT.WalkQuests in Core/Util.lua), so the list is
gone through once per login, not once for each.
```

## Trackers/Research.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
Research: traits known and missing per craft, research slots, and timers. Saved per character:
  c.research, c.researchTotal      traits known, and how many exist
  c.researchCrafts = { { craft =, known =, total =, slots =, need =, timers = { { item =, trait =, endsAt = } } }, ... }
`need` is one short text per craft: a group of digits per item in the game's order, one digit per
trait, 1 = known, 0 = missing ("111111110 000000000 ..."). The item and trait names are the same
for every character, so they are saved once per account (data.researchNames).
Timers are saved as the moment they finish, so they count down on whichever character you play.
```

## Trackers/SkillPoints.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
Where the skill points still to earn are: skyshards (three make a point), public dungeons
(each one's group event gives a point) and Alliance War rank (a point per rank).
  c.shards, c.shardsTotal          skyshards collected, and how many exist
  c.shardsMissing                  "Glenumbra 13/16;Stormhaven 15/16": zones with some left
  c.pubDungeons, c.pubDungeonsTotal, c.pubDungeonsMissing ("Group event;Group event")
  c.avaRank                        Alliance War rank, 0 to 50
A public dungeon counts once its group event achievement is earned: that achievement is what
gives the skill point. The zone guide is no use here, it goes by the dungeon's quests.
```

## Trackers/Wallet.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
Money, bag space and Champion Points spent.
  c.gold, c.telvar, c.ap, c.vouchers   what the character carries
  c.bagUsed, c.bagSize
  c.cp = { { name =, spent =, unspent = }, ... }   one per Champion Point tree
  account.bankGold, bankTelvar, bankAP, bankVouchers, bankUsed, bankSize
  account.wallet = { "Transmute Crystals|1234", ... }   what the whole account shares
```

## Trackers/Weekly.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
The weekly leaderboards: the weekly trial, the weekly arena challenge, Infinite
Archive (solo and duo), the battleground leaderboard, and the Cyrodiil campaign reward tier.
Since Update 48 a leaderboard holds one entry per ACCOUNT (its best score) and 500 places, so the
score and place are saved for the account, and each character only keeps whether it ran it.
Everything is saved with the moment its week ends, so it empties by itself at the turnover:
  account.weekly = { trial = "ends at;score;place;state;credited;name", arena =,
                     archiveSolo =, archiveDuo =, battleground = }       place 0 = not on the leaderboard
  c.weekly = { the same texts as read on this character: only state is used (0 = not started,
               1 = started, 2 = completed), and cyrodiil = "ends at;tier;progress;needed;0;campaign" }
```

## Trackers/Writs.lua

Above `local CT = FurysCharacterTracker`:

```text
shared
Daily crafting writs per character: started, ready to deliver, done today.
  c.writs[craft] = { state =, at = }   craft = the game's craft number; at = when it got that state
  c.writCrafts = "1,2,6"              the crafts this character is certified for (can take writs for)
The daily reset is 10:00 UTC on NA and 03:00 UTC on EU (since Update 37).

Which craft a writ is for is found without reading its name, so it works on every game language:
the quest's own "craft this" steps say which craft they need. The quest's ID is remembered with
its craft (data.writQuestIds), because a writ that is ready to deliver has no such step left.
On an English client the quest's name comes first, because it is never wrong.
```

Above `local certifiedByQuests = {}`:

```text
Which crafts this character is certified for. The game has no direct answer, so it is read from
the quests the character has finished: a crafting quest that is a known daily writ (by quest
ID, any language) or, on an English client, is named as a craft's certification or writ. Any
writ seen in the journal counts too. Walking every finished quest is slow: once per login.
The walk is shared with the companion tracker (CT.WalkQuests in Core/Util.lua).
```

## UI/Walkthrough.lua

Above `local CT = FurysCharacterTracker`:

```text
Start here in LibFury's guide window (opts.dots, T.Guide): short steps, one big idea each, at most six real
switches with a plain line under each (hint), and a recap with three things to remember on the last step. It opens
with the board the first time on a new install, with the Start here button, the settings page and /fct start.
Every switch reads and writes the same saved setting as the settings page; nothing turns itself on, and (suggested)
is only a word. T.Guide is made with the theme, so the file-level G is filled in when the guide is first shown.
The color words on the reading step have a second text for the Plain ESO theme (ids ending in _ESO).
"How the board works" (last step, /fct guide) is a page of its own.
```

## UI/Window.lua

Above `local function TipEnter(self)`:

```text
Gives a control a hover text: `tipFn` returns it when the mouse comes in. Other windows of the
addon use this too.
The two handlers are made once and shared by every control (they used to be two new
functions per control).
```

Above `local WARM = CT.name .. "Warm"`:

```text
30 s after login, with the board closed and out of combat, the rows that fit in the window
and their cells are made one row per frame, so the first open only fills them in. Only for
players who have opened the board before. Opening the board stops it at once.
The rows are made by a LibAsync task, one row per step, as many steps in a
frame as this computer has time for (before: one row per frame on every computer).
```

The column widths moved to UI/Columns.lua (Dec 29). Room goes to headers, numbers and the bottom row first (MakeRoom),
then to names.

In UI/Columns.lua, above `local function SpreadColumns(columns)`:

```text
The columns share out the row's
room by what they hold. Each column is measured (its widest cell, its heading with the sort
arrow); a number column too narrow for its text gets the row's unused room first, then
borrows from columns with room to spare, so the board keeps its width. Text columns (names)
may stay cut.
In a window wider than the old one, the extra room is shared out over the columns
in proportion to their widths.
A tab whose
columns add up to more than the row (the Class tab with the Armory build column) shares the
row's room out in proportion too, so the last columns never run past the edge.
```
