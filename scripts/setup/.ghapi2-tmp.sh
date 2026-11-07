#!/bin/sh
echo "== Portsmith README"; gh api repos/Chromitsune/Portsmith-iOS/readme --jq .content | base64 -d | head -150
echo "== aloha platforms"; gh api 'repos/Project-Aloha/mu_aloha_platforms/git/trees/main?recursive=1' --jq '.tree[].path' | grep -iE '^Platforms?/[^/]+/[^/]+$' | sort -u | head -80
echo "== aloha sm6/sdm6"; gh api 'repos/Project-Aloha/mu_aloha_platforms/git/trees/main?recursive=1' --jq '.tree[].path' | grep -iE 'sm6125|trinket|sdm660|sm6115|sdm665|6125' | head -20
echo "== Mu-Silicium platforms"; gh api 'repos/Project-Silicium/Mu-Silicium/git/trees/main?recursive=1' --jq '.tree[].path' | grep -E '^Platforms/[^/]+/[^/]+$' | sort -u
echo "== Mu-Silicium silicon"; gh api 'repos/Project-Silicium/Mu-Silicium/git/trees/main?recursive=1' --jq '.tree[].path' | grep -E '^Silicon/[^/]+/[^/]+$' | sort -u
echo "== edk2-msm 6125"; gh api 'repos/edk2-porting/edk2-msm/git/trees/master?recursive=1' --jq '.tree[].path' | grep -iE 'sm6125|trinket|sdm660|sm6115|6125|Platforms/[^/]+$' | sort -u | head -60
echo "== hakios-main tree top"; gh api 'repos/oosexgang/hakios-xnu-kernel/git/trees/main' --jq '.tree[].path'
echo "== hakios-main soc dirs"; gh api 'repos/oosexgang/hakios-xnu-kernel/git/trees/main?recursive=1' --jq '.tree[].path' | grep -iE '^(soc|devices|boards|platform)[^/]*/[^/]+$' | sort -u | head -60
echo "== uefi-clover"; gh api repos/qine233/uefi-clover --jq '[.default_branch,.pushed_at,(.license.spdx_id//"none"),.description]|@tsv'
echo "== hakios-sm7125"; gh api repos/qdizax-w/hakios-sm7125 --jq '[.default_branch,.pushed_at,(.license.spdx_id//"none"),.description]|@tsv'; gh api repos/qdizax-w/hakios-sm7125/readme --jq .content | base64 -d | head -60
echo "== gitlab sm6125-mainline"; curl -fsS 'https://gitlab.com/api/v4/projects/sm6125-mainline%2Flinux' | python3 -I -c 'import json,sys; d=json.load(sys.stdin); print(d["web_url"], d["default_branch"], d["last_activity_at"])'
echo "== gitlab sm6125 topic"; curl -fsS 'https://gitlab.com/api/v4/projects?topic=sm6125&per_page=50' | python3 -I -c 'import json,sys; [print(d["web_url"], d["default_branch"], d["last_activity_at"]) for d in json.load(sys.stdin)]'
echo "== gitlab search sm6125"; curl -fsS 'https://gitlab.com/api/v4/projects?search=sm6125&per_page=50' | python3 -I -c 'import json,sys; [print(d["web_url"], d["default_branch"], d["last_activity_at"]) for d in json.load(sys.stdin)]'
echo "== gitlab search trinket"; curl -fsS 'https://gitlab.com/api/v4/projects?search=trinket-mainline&per_page=50' | python3 -I -c 'import json,sys; [print(d["web_url"], d["default_branch"], d["last_activity_at"]) for d in json.load(sys.stdin)]'
echo "== flop readme"; gh api repos/FlopKernel-Series/flop_trinket-mi_kernel/readme --jq .content | base64 -d | head -60
echo "== IOS-26-Hot readme"; gh api repos/nithinyadavamaraboina-online/IOS-26-Hot/readme --jq .content | base64 -d | head -80
echo "== hakios-mt6768 readme"; gh api repos/oosexgang/hakios-mt6768/readme --jq .content | base64 -d | head -60
echo "== UniXNU-sirius readme"; gh api repos/57UU/UniXNU-sirius/readme --jq .content | base64 -d | head -60
echo "== pixelios readme"; gh api repos/PixOS-Project/pixelios-kernel/readme --jq .content | base64 -d | head -60
