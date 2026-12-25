#!/usr/bin/env bash
# Export the tutorial's draw.io diagrams. Run with Git Bash on Windows.
set -euo pipefail

# Configuration. DRAWIO can also be supplied as an environment variable.
DRAWIO=${DRAWIO:-'/c/Program Files/draw.io/draw.io.exe'}
REQUIRED_DRAWIO_VERSION=32.7.4
EXPORT_OPTIONS=(
    --format svg
    --border 0
    --transparent
    --svg-theme light
    --embed-svg-fonts false
)
EXPORT_TIMEOUT=60  # Seconds to wait for a detached Windows export.

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
cd -- "$repo_dir"

die() { printf 'Error: %s\n' "$*" >&2; exit 1; }
usage() {
    cat <<'HELP'
Usage: bash scripts/export-diagrams.sh [--dry-run] [NAME ...]

With no NAME, export all .drawio files in diagrams/.
With NAME, export matching source files (exact name or prefix).
Examples:
  bash scripts/export-diagrams.sh part1-ch06
  bash scripts/export-diagrams.sh part1-ch06 app-git-index
  bash scripts/export-diagrams.sh --dry-run
HELP
}

dry_run=false
selectors=()
while (($#)); do
    case $1 in
        --dry-run) dry_run=true ;;
        -h|--help) usage; exit 0 ;;
        --*) die "Unknown option: $1" ;;
        *) selectors+=("${1%.drawio}") ;;
    esac
    shift
done

# Read diagram page names in XML order. This handles ordinary draw.io XML,
# compressed or uncompressed, with either quote style or multiline tags.
# It is deliberately not a general-purpose XML parser.
page_names() {
    awk 'BEGIN { RS="<" }
        /^diagram[[:space:]]/ {
            tag=$0
            sub(/>.*/, "", tag)
            if (match(tag, /[[:space:]]name[[:space:]]*=[[:space:]]*"[^"]*"/)) {
                name=substr(tag,RSTART,RLENGTH)
                sub(/^[^"]*"/, "", name); sub(/"$/, "", name)
            } else if (match(tag, /[[:space:]]name[[:space:]]*=[[:space:]]*\047[^\047]*\047/)) {
                name=substr(tag,RSTART,RLENGTH)
                sub(/^[^\047]*\047/, "", name); sub(/\047$/, "", name)
            } else { exit 1 }
            if (name == "" || name ~ /[\r\n]/) exit 1
            print name
        }' "$1"
}

# Build the complete export plan before changing any output files.
shopt -s nullglob
sources=(diagrams/*.drawio)
((${#sources[@]})) || die 'No .drawio files found in diagrams/.'
selected=()
if ((${#selectors[@]} == 0)); then
    selected=("${sources[@]}")
else
    declare -A matched=()
    for source in "${sources[@]}"; do
        stem=${source##*/}; stem=${stem%.drawio}
        include=false
        for selector in "${selectors[@]}"; do
            [[ -n $selector ]] || die 'Empty source name.'
            if [[ $stem == "$selector"* ]]; then
                matched["$selector"]=1
                include=true
            fi
        done
        if $include; then selected+=("$source"); fi
    done
    for selector in "${selectors[@]}"; do
        [[ ${matched[$selector]:-0} == 1 ]] || die "No source matches '$selector'."
    done
fi

plan_sources=(); plan_pages=(); plan_outputs=()
declare -A owners=()
for source in "${selected[@]}"; do
    stem=${source##*/}; stem=${stem%.drawio}
    prefix=${stem%-diagrams}
    names=$(page_names "$source") || die "Cannot read page names in $source."
    [[ -n $names ]] || die "No named pages in $source."
    mapfile -t pages <<< "$names"
    for i in "${!pages[@]}"; do
        page=${pages[$i]}
        if ((${#pages[@]} == 1)) && [[ $page == 'Page-1' || $page == "$stem" ]]; then
            output_stem=$stem
        elif [[ $page =~ ^[0-9]+$ ]]; then
            output_stem=$prefix-$page
        elif [[ $page == "$prefix"* && $page =~ ^[A-Za-z0-9_-]+$ ]]; then
            # Legacy multi-page files with the full filename as page name.
            output_stem=$page
        elif ((${#pages[@]} == 1)); then
            # Older standalone diagrams use the source filename.
            output_stem=$stem
        else
            die "Unexpected page name '$page' in $source; use a numeric page name (e.g. 01)."
        fi
        [[ $output_stem =~ ^[A-Za-z0-9_-]+$ ]] || die "Invalid output name '$output_stem'."
        output=diagrams/$output_stem.drawio.svg
        legacy=diagrams/$output_stem.svg
        # Preserve existing plain .svg filenames and Quarto references.
        if [[ -e $legacy && -e $output ]]; then
            die "Both $legacy and $output exist; resolve the ambiguity first."
        elif [[ -e $legacy ]]; then
            output=$legacy
        fi
        # Windows filenames are case-insensitive.
        key=${output,,}
        [[ -z ${owners[$key]:-} ]] || die "Output collision: $output (${owners[$key]} and $source)."
        owners[$key]=$source
        plan_sources+=("$source")
        plan_pages+=("$((i + 1))")
        plan_outputs+=("$output")
    done
done

if $dry_run; then
    for i in "${!plan_outputs[@]}"; do
        printf '%s (page %s) -> %s\n' "${plan_sources[$i]}" "${plan_pages[$i]}" "${plan_outputs[$i]}"
    done
    printf 'Would export %s diagram(s) from %s source file(s).\n' "${#plan_outputs[@]}" "${#selected[@]}"
    exit 0
fi

command -v "$DRAWIO" >/dev/null 2>&1 || die "draw.io not found: $DRAWIO. Set DRAWIO to the executable path."

# Windows draw.io may print a leading blank line and CRLF line endings.
# Reject a mismatch before creating temporary exports or replacing SVGs.
drawio_version=$("$DRAWIO" --version | awk '{ sub(/\r$/, ""); if (NF) print }') \
    || die "Cannot determine draw.io version: $DRAWIO."
[[ $drawio_version == "$REQUIRED_DRAWIO_VERSION" ]] \
    || die "draw.io version '${drawio_version:-unknown}' does not match required version $REQUIRED_DRAWIO_VERSION."

# Export to a fresh temporary directory on the same filesystem. Existing
# SVGs are replaced only after a new, nonempty SVG has been produced.
tmp_dir=$(mktemp -d diagrams/.export-diagrams.XXXXXXXX)
trap 'rm -rf -- "$tmp_dir"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

for i in "${!plan_outputs[@]}"; do
    source=${plan_sources[$i]}
    index=${plan_pages[$i]}
    output=${plan_outputs[$i]}
    tmp=$tmp_dir/$i.svg
    printf 'Exporting %s (page %s) -> %s\n' "$source" "$index" "$output"
    "$DRAWIO" --export "${EXPORT_OPTIONS[@]}" --page-index "$index" --output "$tmp" "$source" \
        || die "draw.io failed for $source (page $index)."

    # Some Windows versions return control before the export finishes.
    # Wait until a complete SVG is visible, rather than accepting stale output.
    deadline=$((SECONDS + EXPORT_TIMEOUT))
    until [[ -s $tmp ]] && grep -q '<svg[[:space:]>]' "$tmp" && grep -q '</svg>[[:space:]]*$' "$tmp"; do
        ((SECONDS < deadline)) || die "Timed out waiting for a complete SVG: $output."
        sleep 0.25
    done
    mv -f -- "$tmp" "$output" || die "Cannot replace $output."
done

printf 'Exported %s diagram(s) from %s source file(s).\n' "${#plan_outputs[@]}" "${#selected[@]}"
