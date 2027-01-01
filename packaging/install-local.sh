#!/bin/bash
set -euo pipefail

die() { printf '%s\n' "$*" >&2; exit 1; }

[[ $# -le 1 ]] || die "Usage: packaging/install-local.sh [compiled-engineering-slicer]"
[[ $(uname -s) == Darwin ]] || die "This installer requires macOS."
repo=$(cd -- "$(dirname -- "$0")/.." && pwd -P)
binary=${1:-"$repo/build/development/engineering-slicer"}
[[ -f "$binary" && -x "$binary" ]] || die "Build the executable first: $binary"
[[ -n ${HOME:-} && "$HOME" == /* ]] || die "An absolute HOME is required."

identifier=org.engineering-slicer.desktop
executable=engineering-slicer
plist="$repo/packaging/Info.plist"
read_plist() { /usr/libexec/PlistBuddy -c "Print :$1" "$2"; }
numeric_build() { [[ "$1" =~ ^[1-9][0-9]{0,8}$ ]]; }
build=$(read_plist CFBundleVersion "$plist") || die "Missing CFBundleVersion."
numeric_build "$build" || die "Expected a positive integer CFBundleVersion."
[[ $("$binary" --desktop-build) == "$build" ]] || die "The compiled executable does not match build $build."
[[ $(read_plist CFBundleIdentifier "$plist") == "$identifier" ]] || die "Unexpected source bundle identifier."
[[ $(read_plist CFBundleExecutable "$plist") == "$executable" ]] || die "Unexpected source bundle executable."

apps="$HOME/Applications"
[[ ! -L "$apps" ]] || die "Applications is a symlink: $apps"
mkdir -p -- "$apps"
lock="$apps/.engineering-slicer-install.lock"
mkdir -- "$lock" || die "Another install may be active. Check $lock."
stage=
previous=
destination="$apps/Engineering Slicer.app"
cleanup() {
    local status=$?
    trap - EXIT
    # When the final rename fails, move the parked app back. Keep the
    # staging directory as a recovery path if the destination is occupied.
    if [[ -n "$previous" && -d "$previous" ]]; then
        if [[ ! -e "$destination" && ! -L "$destination" ]]; then
            mv -n -- "$previous" "$apps/" || true
        fi
        if [[ -d "$previous" ]]; then
            printf 'Prior app retained at %s\n' "$previous" >&2
            stage=
            status=1
        fi
    fi
    [[ -z "$stage" ]] || rm -rf -- "$stage"
    rmdir -- "$lock" || true
    exit "$status"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

verify_bundle() {
    local app=$1 info="$1/Contents/Info.plist" version
    [[ -d "$app" && ! -L "$app" && -d "$app/Contents" && ! -L "$app/Contents" &&
       -d "$app/Contents/MacOS" && ! -L "$app/Contents/MacOS" &&
       -f "$info" && ! -L "$info" && -f "$app/Contents/MacOS/$executable" &&
       -x "$app/Contents/MacOS/$executable" && ! -L "$app/Contents/MacOS/$executable" ]] || return 1
    [[ $(read_plist CFBundleIdentifier "$info") == "$identifier" &&
       $(read_plist CFBundleExecutable "$info") == "$executable" ]] || return 1
    version=$(read_plist CFBundleVersion "$info") || return 1
    numeric_build "$version" || return 1
    /usr/bin/codesign --verify --strict -R="identifier \"$identifier\"" "$app" || return 1
    printf '%s\n' "$version"
}

running() {
    # An executing native binary appears with its bundle path in comm.
    # lsof also detects the executable if a launch used another path spelling.
    local process="$1/Contents/MacOS/$executable"
    printf '%s\n' "$processes" | /usr/bin/grep -Fxq -- "$process" ||
        /usr/sbin/lsof -t "$process" >/dev/null 2>&1
}

stage=$(mktemp -d "$apps/.engineering-slicer-stage.XXXXXXXX")
candidate="$stage/Engineering Slicer.app"
resources="$candidate/Contents/Resources"
mkdir -p -- "$candidate/Contents/MacOS" "$resources"
install -m 755 -- "$binary" "$candidate/Contents/MacOS/$executable"
cp -- "$plist" "$candidate/Contents/Info.plist"
cp -- "$repo/packaging/EngineeringSlicer.icns" "$repo/examples/coupon.stl" "$repo/LICENSE" "$repo/NOTICE.md" "$resources/"
cp -R -- "$repo/notices" "$resources/"
/usr/bin/codesign --force --sign - "$candidate"
[[ $(verify_bundle "$candidate") == "$build" ]] || die "The staged app failed signature or build verification."
(cd -- "$repo" && "$candidate/Contents/MacOS/$executable" preflight)

old_build=
if [[ -e "$destination" || -L "$destination" ]]; then
    old_build=$(verify_bundle "$destination") || die "Refusing to replace an unrelated or unverifiable app: $destination"
    if (( old_build == build )); then
        printf 'Build %s is already installed at %s\n' "$build" "$destination"
        exit 0
    elif (( old_build > build )); then
        die "Build $old_build is already installed. Refusing to downgrade it to $build."
    fi
    processes=$(/bin/ps -axo comm=) || die "Could not check whether the installed app is running."
    if running "$destination"; then
        printf 'The installed app is in use. Leaving it in place.\n'
        destination="$apps/Engineering Slicer Build $build.app"
        old_build=
        if [[ -e "$destination" || -L "$destination" ]]; then
            existing=$(verify_bundle "$destination") || die "Refusing to replace an unrelated app: $destination"
            [[ "$existing" == "$build" ]] || die "Unexpected build at $destination."
            printf 'Build %s is already installed at %s\n' "$build" "$destination"
            exit 0
        fi
    fi
fi

if [[ -n "$old_build" ]]; then
    mkdir -p -- "$repo/build"
    backup_dir=$(mktemp -d "$repo/build/install-backup-$old_build.XXXXXXXX")
    backup="$backup_dir/Engineering Slicer.app"
    /usr/bin/ditto "$destination" "$backup"
    [[ $(verify_bundle "$backup") == "$old_build" ]] || die "The backup failed verification: $backup"
    printf 'Prior build backed up to %s\n' "$backup"

    # Check again after copying the backup, which may take a while.
    processes=$(/bin/ps -axo comm=) || die "Could not recheck whether the installed app is running."
    if running "$destination"; then
        printf 'The installed app is now in use. Leaving it in place.\n'
        destination="$apps/Engineering Slicer Build $build.app"
        if [[ -e "$destination" || -L "$destination" ]]; then
            existing=$(verify_bundle "$destination") || die "Refusing to replace an unrelated app: $destination"
            [[ "$existing" == "$build" ]] || die "Unexpected build at $destination."
            printf 'Build %s is already installed at %s\n' "$build" "$destination"
            exit 0
        fi
    else
        [[ $(verify_bundle "$destination") == "$old_build" ]] || die "The installed app changed during staging."
        mkdir -- "$stage/rollback"
        previous="$stage/rollback/${destination##*/}"
        mv -n -- "$destination" "$stage/rollback/"
        [[ -d "$previous" && ! -e "$destination" && ! -L "$destination" ]] || die "Could not park the previous app."
    fi
fi

if [[ ${candidate##*/} != "${destination##*/}" ]]; then
    renamed="$stage/${destination##*/}"
    mv -- "$candidate" "$renamed"
    candidate=$renamed
fi
# Move by basename into a known parent so a concurrent app directory
# cannot accidentally receive the candidate as a nested bundle.
mv -n -- "$candidate" "$apps/"
[[ ! -e "$candidate" ]] || die "The destination appeared during installation: $destination"
previous=
printf 'Installed Build %s at %s\n' "$build" "$destination"
