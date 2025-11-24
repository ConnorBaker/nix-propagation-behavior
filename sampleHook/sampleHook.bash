# shellcheck shell=bash

# if [[ -n ${sampleHookOnce-} ]]; then
#   nixLog "skipping sourcing sampleHook.bash (hostOffset=${hostOffset:-0}) (targetOffset=${targetOffset:-0})" \
#     "because it has already been sourced"
#   return 0
# elif [[ -n ${strictDeps:-} ]] && ((${hostOffset:-0} != -1 || ${targetOffset:-0} != -1)); then
#   nixLog "skipping sourcing sampleHook.bash (hostOffset=${hostOffset:-0}) (targetOffset=${targetOffset:-0})" \
#     "because it is not in depsBuildBuild"
#   return 0
# fi

# declare -g sampleHookOnce=1

nixLog "sourcing sampleHook.bash (hostOffset=${hostOffset:-0}) (targetOffset=${targetOffset:-0}) from ${name:?}"

appendToVar postFixupHooks sampleHookInfo

sampleHookInfo() {
  nixLog "from ${name:?}: $(type -a patchelf)"
}
