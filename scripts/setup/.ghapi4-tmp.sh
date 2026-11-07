#!/bin/sh
meta() { echo "## $1"; gh api repos/$1 --jq '[.default_branch, .pushed_at, (.license.spdx_id // "none"), .stargazers_count, .fork, .archived, (.description // "")] | @tsv' 2>&1 | head -1; gh api "repos/$1/commits?per_page=1" --jq '.[0] | [.sha, .commit.committer.date] | @tsv' 2>&1 | head -1; }
readme() { echo "### README $1"; gh api repos/$1/readme --jq .content 2>/dev/null | base64 -d 2>/dev/null | head -${2:-70} | cut -c1-240; }
file() { echo "### FILE $1 $2"; gh api "repos/$1/contents/$2" --jq .content 2>/dev/null | base64 -d 2>/dev/null | head -${3:-120} | cut -c1-240; }
log() { echo "### LOG $1 $2..$3"; gh api "repos/$1/compare/$2...$3" --jq '.total_commits, (.commits[] | [.sha[0:9], .commit.committer.date[0:10], .commit.message | split("\n")[0]] | @tsv)' 2>&1 | cut -c1-200; }
meta xVanTuring/UniXNU-tb128fu; readme xVanTuring/UniXNU-tb128fu 140
echo "### tb128fu tree"; gh api 'repos/xVanTuring/UniXNU-tb128fu/git/trees/HEAD?recursive=1' --jq '.tree[].path' | grep -vE '^(\.github|out)/' | grep -E '\.(md|c|h|toml|py|sh|dts)$' | head -150
meta Riceneeder/UniXNU-tb128fu
file gta4lunix/UniXNU-gta4l docs/tb128fu-comparison.md 200
meta xVanTuring/UniXNU-qemu
log AdyaGMD/ios-spes 2cd45c4fb30c9edd3ebc45321d41fce24ad8e0ab spes
log ry-diffusion/bergamota 0826e48c3d3f4bd9b0ab7d5af82ed92dfaeec425 develop
log Chengdong-Yu/UniXNU-pong ab74f075320fe54eee24d5d150386e5b0f0f427f main
log syncmodz/ios-s9 7b72f7c0db34fc396498d71bb7e1af90d6f899f3 HEAD
echo "### UniXNU upstream vs our fork"; gh api 'repos/UniXNU/UniXNU/compare/74aa94d57e1681709b1ba1594522ae9bee2d224f...main' --jq '.status, .total_commits, .ahead_by, .behind_by, (.commits[] | [.sha[0:9], .commit.committer.date[0:10], .commit.message | split("\n")[0]] | @tsv)' 2>&1 | cut -c1-200 | head -120
echo "### hakios docs tree"; gh api 'repos/oosexgang/hakios-xnu-kernel/git/trees/main?recursive=1' --jq '.tree[].path' | grep -E '^docs/' | head -120
echo "### hakios-sm7325 tree"; gh api 'repos/oosexgang/hakios-sm7325/git/trees/main?recursive=1' --jq '.tree[].path' | grep -E '\.(md|c|h|conf)$' | head -80
meta oosexgang/hakios-sm7325
meta Dracen-W/UniXNU-merlinx
