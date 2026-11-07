#!/bin/sh
cd /home/akshay/Documents/GitHub/iOSPlus10
. scripts/lib/env.sh 2>/dev/null
rows() { sed -n "/^TABLE='/,/^'/p" scripts/setup/get-references.sh | sed '1d;$d' | sed '/^[[:space:]]*$/d'; }
# submodules
for p in slop Mu-Silicium-negroni UniXNU ios-flame hackios-xnu-userland metal2vulkan; do
  url=$(git config -f .gitmodules submodule.external/$p.url); br=$(git config -f .gitmodules submodule.external/$p.branch || true)
  pin=$(git ls-tree HEAD external/$p | awk '{print $3}')
  echo "SUB $p $url pin=$pin branch=${br:-?}"
  git ls-remote "$url" HEAD "refs/heads/${br:-master}" "refs/heads/main" 2>&1 | sed "s/^/  /"
done
rows | while read -r name url commit branch; do
  echo "REF $name $url pin=$commit branch=${branch:-?}"
  git ls-remote "$url" HEAD ${branch:+"refs/heads/$branch"} 2>&1 | sed "s/^/  /"
done
