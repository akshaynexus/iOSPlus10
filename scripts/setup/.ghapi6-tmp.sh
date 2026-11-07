#!/bin/sh
meta() { echo "## $1"; gh api repos/$1 --jq '[.default_branch, .pushed_at, (.license.spdx_id // "none"), .stargazers_count, .fork, .archived, (.description // "")] | @tsv' 2>&1 | head -1; gh api "repos/$1/commits?per_page=1" --jq '.[0] | [.sha, .commit.committer.date, (.commit.message|split("\n")[0])] | @tsv' 2>&1 | head -1 | cut -c1-200; }
readme() { echo "### README $1"; gh api repos/$1/readme --jq .content 2>/dev/null | base64 -d 2>/dev/null | grep -v '^\s*$' | head -${2:-70} | cut -c1-240; }
for r in andrecremo/ios-doha HouseOfBalance/ios26-sapphire qine233/UniXNU-clover KernelZero123/UniXNU-xun itsChris122/UniXNU-guamp; do meta $r; readme $r 80; done
echo "## ios-doha tree"; gh api 'repos/andrecremo/ios-doha/git/trees/HEAD?recursive=1' --jq '.tree[].path' | grep -vE '^\.github' | head -100
echo "## sapphire tree"; gh api 'repos/HouseOfBalance/ios26-sapphire/git/trees/HEAD?recursive=1' --jq '.tree[].path' | head -100
echo "## clover tree"; gh api 'repos/qine233/UniXNU-clover/git/trees/HEAD?recursive=1' --jq '.tree[].path' | grep -E '\.(md|c|cpp|h|toml|py)$' | head -100
