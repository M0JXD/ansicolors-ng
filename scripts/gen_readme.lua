-- Fetch any updates to the LDoc Markdown filter.
local cmd = 'curl -L -s -O https://raw.githubusercontent.com/orbitalquark/textadept/refs/heads/default/scripts/markdowndoc.lua'
os.execute(cmd)
-- Generate README.md
cmd = '	ldoc --boilerplate --filter markdowndoc.ldoc ../ansicolors.lua -- --title="ansicolors" --single > ../README.md'
os.execute(cmd)
