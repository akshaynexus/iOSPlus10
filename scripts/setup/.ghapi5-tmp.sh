#!/bin/sh
meta() { echo "## $1 ${2:-}"; gh api repos/$1 --jq '[.default_branch, .pushed_at, (.license.spdx_id // "none"), .stargazers_count, .fork, .archived, (.description // "")] | @tsv' 2>&1 | head -1; gh api "repos/$1/commits?per_page=1${2:+&sha=$2}" --jq '.[0] | [.sha, .commit.committer.date, (.commit.message|split("\n")[0])] | @tsv' 2>&1 | head -1 | cut -c1-200; }
meta xVanTuring/ArmCpu tb128fu; meta xVanTuring/Adreno610 tb128fu; meta xVanTuring/AdrenoMetal tb128fu; meta xVanTuring/ArmSmmu4K tb128fu; meta xVanTuring/uefi-tb128fu tb128fu; meta xVanTuring/Tb128fuUfs tb128fu; meta gta4lunix/UniXNU-sm6115-common; meta UniXNU/ArmCpu; meta UniXNU/Adreno740; meta Dracen-W/UniXNU-merlinx
echo "## ArmCpu tb128fu tree"; gh api 'repos/xVanTuring/ArmCpu/git/trees/tb128fu?recursive=1' --jq '.tree[].path' | grep -vE '^\.github' | head -80
echo "## ArmCpu tb128fu branches"; gh api 'repos/xVanTuring/ArmCpu/branches' --jq '.[].name'
echo "## ArmCpu SGI code search"; gh api 'search/code?q=repo:xVanTuring/ArmCpu+SGI1R' --jq '.items[].path' 2>&1 | head; sleep 3
echo "## ArmCpu spi-ipi search"; gh api 'search/code?q=repo:xVanTuring/ArmCpu+spi-ipi' --jq '.items[].path' 2>&1 | head; sleep 3
echo "## ArmCpu tb128fu log"; gh api 'repos/xVanTuring/ArmCpu/commits?sha=tb128fu&per_page=40' --jq '.[] | [.sha[0:9], .commit.committer.date[0:10], .commit.message | split("\n")[0]] | @tsv' | cut -c1-200
echo "## Adreno610 tb128fu log"; gh api 'repos/xVanTuring/Adreno610/commits?sha=tb128fu&per_page=40' --jq '.[] | [.sha[0:9], .commit.committer.date[0:10], .commit.message | split("\n")[0]] | @tsv' | cut -c1-200
echo "## Adreno610 tree"; gh api 'repos/xVanTuring/Adreno610/git/trees/tb128fu?recursive=1' --jq '.tree[].path' | grep -E '\.(c|cpp|h|md|py)$' | head -60
echo "## AdrenoMetal tb128fu log"; gh api 'repos/xVanTuring/AdrenoMetal/commits?sha=tb128fu&per_page=30' --jq '.[] | [.sha[0:9], .commit.committer.date[0:10], .commit.message | split("\n")[0]] | @tsv' | cut -c1-200
echo "## UniXNU/AdrenoMetal vs our pin e82788dd"; gh api 'repos/UniXNU/AdrenoMetal/compare/e82788dd367753802ec2e00476ab27addfb46834...main' --jq '.total_commits, (.commits[] | [.sha[0:9], .commit.committer.date[0:10], .commit.message | split("\n")[0]] | @tsv)' | cut -c1-200 | head -40
echo "## tb128fu board.toml"; gh api repos/xVanTuring/UniXNU-tb128fu/contents/board.toml --jq .content | base64 -d | grep -n -i -B2 -A2 'ipi\|sgi\|timer\|intid\|pan\|boot-args\|bootargs' | cut -c1-200 | head -80
echo "## tb128fu defconfig"; gh api repos/xVanTuring/UniXNU-tb128fu/contents/configs/tb128fu_defconfig --jq .content | base64 -d | grep -n -i -B3 'PAN\|IPI\|SGI\|TIMER\|LSE\|ATOMIC' | cut -c1-200 | head -60
