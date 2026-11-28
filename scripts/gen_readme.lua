-- Fetch any updates to the LDoc Markdown filter
local cmd = 'curl -L -s -O https://raw.githubusercontent.com/orbitalquark/textadept/refs/heads/default/scripts/markdowndoc.lua'
os.execute(cmd)
-- Generate README.md
cmd = '	ldoc --boilerplate --filter markdowndoc.ldoc ../ansicolors.lua -- --title="ANSI Colors" --single > ../README.md'
os.execute(cmd)
-- Clean up trailing newlines
local file = io.open('../README.md')
local cleaned = file:read('*all'):gsub("^%s*(.-)%s*$", "%1") .. '\n'
file:close()
io.open('../README.md', 'w'):write(cleaned):close()
