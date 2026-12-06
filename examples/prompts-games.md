# Ready-made prompts — games

Copy any request into OpenCode inside your game project folder. Replace the
<details in <angle brackets>>.

## From scratch / idea

- "Come up with an idea for a one-evening mini-game: genre <racing/platformer/shop sim>, engine <Godot>. Give 3 ideas with pros; we'll pick the best and plan it."
- "Build a prototype: an endless runner jumping over obstacles. The hero is a cube. Space to jump. Verify the prototype launches."

## Gameplay and code

- "Make an NPC shopkeeper: walks up to the player, opens a dialogue with a goods list from the config, sells for in-game currency. Test it after implementing."
- "Add a double jump and coyote time to the character controller. Touch nothing else; show me the diff."
- "Why does the enemy get stuck at corners? Study its AI, find the cause from the log, fix it surgically and re-verify."

## Project audit

- "Audit the project: read the Output/console, find script errors and broken references. Report as a list: path · symptom · log · severity. Fix nothing yourself."
- "Map the project: where scenes, gameplay scripts and UI live, and how they're connected. Read-only."

## Balance and economy

- "Check the balance: a player earns <N> currency per hour; shop prices are as follows. Find degenerate strategies (farming one spot) and propose number tweaks."
- "Value the economy: how many hours of play until buying <item for 5000>. Propose 2 pricing variants."

## Levels and content

- "Design the first tutorial level (3 minutes): teaches movement, jumping and combat without text hints."
- "Write 10 item descriptions in a <dark fantasy/space> style: name, rarity, one line of lore."

## Optimization and release

- "Profile scene <name>: what eats the most FPS — top 5 bottlenecks with numbers."
- "Prepare a release checklist for <Steam/itch.io>: build, 512×512 icons, description, tags."

## By engine (over MCP)

- Roblox: "List the open Studio windows and open the main one. Then create a floating platform above spawn and show a place screenshot."
- Unreal: "Place three cubes and a point light above them, take a screenshot."
- Unity: "Create a red, a blue and a yellow cube in the current scene."
- Godot: "Check the project's scripts and run the main scene; show errors from Output."
- GameMaker: "Via gm-cli, compile the project with --errors-only and show only the errors."
