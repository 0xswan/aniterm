# Experimental synchronous ZLE adapter. Source after completion initialization.
[[ -o interactive ]] || return 0
[[ -z ${_aniterm_loaded-} ]] || return 0
(( $+commands[aniterm] )) || return 0
zmodload zsh/zselect || return 0
typeset -g _aniterm_loaded=1
typeset -gA _aniterm_kinds
_aniterm_play() {
  local before=$1 kind=$2 final=$BUFFER point=$CURSOR
  local output frame c b delay line
  integer budget=12 ticks
  [[ $before != "$final" && $before != *[[:cntrl:]]* && $final != *[[:cntrl:]]* ]] || return 0
  (( ${#before} + ${#final} <= 500 && ! PENDING && ! KEYS_QUEUED_COUNT )) || return 0
  output=$(printf '%s\n%s\n%s\n' "$before" "$final" "$point" | command aniterm frames "$kind" 2>/dev/null) || return 0
  {
    for frame in "${(@f)output}"; do
      (( PENDING || KEYS_QUEUED_COUNT || budget <= 0 )) && break
      [[ $frame == *$'\t'* ]] || continue
      c=${frame%%$'\t'*}; frame=${frame#*$'\t'}
      b=${frame%%$'\t'*}; frame=${frame#*$'\t'}
      delay=${frame%%$'\t'*}; line=${frame#*$'\t'}
      [[ $c == <-> && $b == <-> && $delay == <-> ]] || continue
      (( delay > 0 )) || break
      BUFFER=$line
      CURSOR=$(( c > ${#BUFFER} ? ${#BUFFER} : c ))
      zle -R
      ticks=$(( (delay + 9) / 10 ))
      (( ticks > budget )) && ticks=$budget
      zselect -t "$ticks" -r 0 2>/dev/null
      (( budget -= ticks ))
    done
  } always {
    BUFFER=$final
    CURSOR=$point
    zle -R
  }
}
_aniterm_widget() {
  local before=$BUFFER widget=$WIDGET
  zle "_aniterm_original_$widget" -- "$@"
  local rc=$?
  (( rc == 0 )) && _aniterm_play "$before" "${_aniterm_kinds[$widget]}"
  return $rc
}
_aniterm_wrap() {
  local widget=$1 kind=$2
  zle -l -a "$widget" || return 0
  zle -A "$widget" "_aniterm_original_$widget" || return 0
  _aniterm_kinds[$widget]=$kind
  zle -N "$widget" _aniterm_widget
}
_aniterm_wrap self-insert typing
_aniterm_wrap backward-delete-char backspace
_aniterm_wrap backward-kill-word backspace
_aniterm_wrap expand-or-complete completion
_aniterm_wrap complete-word completion
_aniterm_wrap up-line-or-history history
_aniterm_wrap down-line-or-history history
_aniterm_wrap history-substring-search-up history
_aniterm_wrap history-substring-search-down history
