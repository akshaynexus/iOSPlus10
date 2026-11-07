#!/bin/sh
s() { echo "=== $*"; gh search repos "$@" --limit 30 --json fullName,description,pushedAt,stargazersCount,license,isArchived --template '{{range .}}{{.pushedAt}} {{.stargazersCount}} {{.fullName}} [{{.license.key}}]{{if .isArchived}} ARCHIVED{{end}} :: {{.description}}
{{end}}' 2>&1; }
s "sdm660 xnu"; s "UniXNU lavender"; s "ios lavender xiaomi"; s "UniXNU whyred"; s "UniXNU jasmine"; s "kryo 260 uefi"; s "sdm660 edk2"; s "sdm636 edk2"; s "lavender edk2"; s "UniXNU sdm"
s "UniXNU-ginkgo"; s "UniXNU ginkgo"; s "ios ginkgo"; s "hackios ginkgo"; s "UniXNU redmi note 8"; s "ios-ginkgo"; s "redmi note 8 uefi"; s "ginkgo uefi"; s "trinket edk2"; s "sm6125 acpi"
s "mu_aloha"; s "mu_qcom"; s "Project-Silicium"; s "WOA-Project"; s "edk2-msm"; s "Renegade Project"; s "windows on arm xiaomi mi a3"
s "sm6125-mainline"; s "trinket-mainline"; s "pmaports sm6125"; s "ginkgo mainline"; s "sm6125 device tree"
s "UniXNU --sort updated"; s "hakios --sort updated"; s "ios-sweet --sort updated"; s "native ios port xnu --sort updated"
s "xnu adreno"; s "adreno 610"; s "a610 turnip"; s "freedreno ir3 metal"; s "metal shading language vulkan spirv translator"; s "AIR to SPIR-V"; s "metallib spirv"
s "ios haptics port"; s "hapticd"; s "backboardd port"; s "iOS CoreAnimation software rendering"; s "QuartzCore non-apple"
s "qualcomm cpu stall interrupt pending"; s "kryo erratum"; s "qcom lpm psci"; s "sm6125 cpuidle"
