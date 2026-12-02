#!/usr/bin/env bash
# Render a project's README images into <project>/renders/, from the camera
# angles recorded in <project>/renders.conf. Unlike exports/, renders/ is
# committed: the images are what the README shows.
#
# Usage: scripts/render.sh <project|file.scad> [view ...]
#        scripts/render.sh <project> --list
#
#   scripts/render.sh lego-duplo-bakfiets              # every view in the conf
#   scripts/render.sh lego-duplo-bakfiets assembled-v2 # just that one
#   scripts/render.sh projects/lego-duplo-bakfiets/lego-duplo-bakfiets.scad
#
# renders.conf is three |-separated fields per line; # starts a comment:
#
#   <name> | <openscad options> | <parameter overrides>
#
#   name       output file, <project>/renders/<name>.png. Put the design
#              version in it (assembled-v2) so a reshoot after a change does
#              not silently replace the picture of the old one.
#   options    passed to openscad as written, split on whitespace --
#              --imgsize=W,H, --camera=tx,ty,tz,rx,ry,rz,dist, --projection=o,
#              --colorscheme=..., anything else. They come after this script's
#              defaults, so they win.
#   overrides  model parameters, ;-separated, each passed as -D 'name=value'.
#              Values may contain spaces: part="assembled"; badge_text="Two words"
#
# SPDX-License-Identifier: CC-BY-NC-SA-4.0
set -eu

ROOT="$(cd "$(dirname "$0")/.." && pwd)"

# Defaults, overridable per view in the conf (and by the environment).
IMGSIZE="${OPENSCAD_IMGSIZE:-1600,900}"
COLORSCHEME="${OPENSCAD_COLORSCHEME:-Tomorrow}"

usage() {
  echo "Usage: $0 <project|file.scad> [view ...]" >&2
  echo "       $0 <project> --list" >&2
  exit 2
}

[ $# -ge 1 ] || usage
target="$1"; shift

# Accept a project name, a project directory or the model file itself.
if [ -d "$ROOT/projects/$target" ]; then
  dir="$ROOT/projects/$target"
elif [ -d "$target" ]; then
  dir="$(cd "$target" && pwd)"
elif [ -f "$target" ]; then
  dir="$(cd "$(dirname "$target")" && pwd)"
else
  echo "✘ no such project, directory or file: $target" >&2
  usage
fi

model="$dir/$(basename "$dir").scad"
conf="$dir/renders.conf"
[ -f "$model" ] || { echo "✘ no model at $model" >&2; exit 1; }
[ -f "$conf" ] || { echo "✘ no $conf — see the format in $0" >&2; exit 1; }

list_only=0
views=()
for arg in "$@"; do
  case "$arg" in
    --list) list_only=1 ;;
    -*)     echo "✘ unknown option: $arg" >&2; usage ;;
    *)      views+=("$arg") ;;
  esac
done

bin="$(command -v openscad || true)"
[ -z "$bin" ] && [ -x /Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD ] && bin=/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD
if [ -z "$bin" ]; then "$ROOT/scripts/check-openscad.sh"; exit 1; fi

# Prefer the Manifold backend when supported (much faster).
backend=()
"$bin" --help 2>&1 | grep -q -- '--backend' && backend=(--backend=manifold)

export OPENSCADPATH="$ROOT/libs${OPENSCADPATH:+:$OPENSCADPATH}"
mkdir -p "$dir/renders"

wanted() { # no view names given = all of them
  [ ${#views[@]} -eq 0 ] && return 0
  for v in "${views[@]}"; do [ "$v" = "$1" ] && return 0; done
  return 1
}

found=0
rendered=0
while IFS='|' read -r name opts overrides; do
  name="$(printf '%s' "${name:-}" | tr -d '[:space:]')"
  case "$name" in ''|\#*) continue ;; esac
  found=$((found + 1))

  if [ "$list_only" -eq 1 ]; then
    printf '%s\n' "$name"
    continue
  fi
  wanted "$name" || continue

  # Options are flags, so whitespace-splitting them is the point.
  # shellcheck disable=SC2086
  set -- ${opts:-}
  opt_args=("$@")

  # OpenSCAD refuses an option given twice, so only fill in a default the
  # view has not set itself.
  default_args=(--render --hardwarnings)
  # The model's echo lines are not what a reshoot is about; validate.sh prints them.
  case " ${opts:-} " in *" -q"*|*" --quiet"*) ;; *) default_args+=(--quiet) ;; esac
  case " ${opts:-} " in *" --imgsize"*) ;; *) default_args+=(--imgsize="$IMGSIZE") ;; esac
  case " ${opts:-} " in *" --colorscheme"*) ;; *) default_args+=(--colorscheme="$COLORSCHEME") ;; esac

  # Overrides are ;-separated so a value may contain spaces.
  def_args=()
  rest="${overrides:-}"
  while [ -n "$rest" ]; do
    case "$rest" in
      *\;*) one="${rest%%;*}"; rest="${rest#*;}" ;;
      *)    one="$rest";       rest="" ;;
    esac
    # trim
    one="$(printf '%s' "$one" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')"
    [ -n "$one" ] && def_args+=(-D "$one")
  done

  out="$dir/renders/$name.png"
  echo "Rendering $name -> ${out#"$ROOT"/}"
  "$bin" ${backend[@]+"${backend[@]}"} \
    ${default_args[@]+"${default_args[@]}"} \
    ${opt_args[@]+"${opt_args[@]}"} \
    ${def_args[@]+"${def_args[@]}"} \
    -o "$out" "$model" >/dev/null
  rendered=$((rendered + 1))
done < "$conf"

[ "$found" -eq 0 ] && { echo "✘ no views in $conf" >&2; exit 1; }
[ "$list_only" -eq 1 ] && exit 0
if [ "$rendered" -eq 0 ]; then
  echo "✘ no view matched: ${views[*]-}" >&2
  exit 1
fi
echo "Done: $rendered image(s) in ${dir#"$ROOT"/}/renders/"
