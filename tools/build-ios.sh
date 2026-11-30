#!/usr/bin/env bash
# Builds the game for iPhone and iPad, on a Mac with Xcode, from the committed
# checkout:
#
#   tools/build-ios.sh             -> the device archive alone, as:
#   tools/build-ios.sh device      -> build/ios/treasure-island-<commit>.xcarchive
#   tools/build-ios.sh simulator   -> build/ios/treasure-island-simulator-<commit>.app
#   tools/build-ios.sh both        -> both, the device archive first
#
# The device archive needs only Godot's stock iOS template. A simulator build needs
# a Godot library for this Mac's simulator architecture (arm64 on Apple Silicon,
# where the installed simulators run arm64 only). The stock 4.7.2 template's
# simulator slice is labelled ios-arm64_x86_64-simulator but holds x86_64 alone, so
# on Apple Silicon a simulator build needs TI_IOS_SIMULATOR_LIB, the absolute path
# of an arm64 iOS Simulator libgodot.a built from Godot 4.7.2 stable source:
#   scons -j8 platform=ios target=template_release simulator=yes arch=arm64 \
#     vulkan=no metal=no opengl3=yes debug_symbols=no lto=none
# Its arm64 is merged into the exported project's copy of the simulator slice only
# (any x86_64 there is kept); the installed templates and the device slice are not
# touched. Without it, a simulator build uses the stock slice when that holds this
# Mac's architecture and otherwise stops, before the simulator's xcodebuild, saying
# what to do. The simulator app is built for this Mac's architecture alone (ARCHS,
# VALID_ARCHS). In "both" the device archive is built and checked first, so a bad
# simulator input or build leaves it in place. A device-only run ignores
# TI_IOS_SIMULATOR_LIB.
#
# GODOT_BIN must name the Godot 4.7.2 macOS editor binary, with its export
# templates (they include ios.zip) installed where that editor keeps them, such as
#   GODOT_BIN=/Applications/Godot.app/Contents/MacOS/Godot tools/build-ios.sh
# (a self-contained editor keeps them in editor_data beside its Godot.app).
#
# Signing (README "Build for iPhone and iPad"):
#   - the device archive is unsigned unless TI_IOS_TEAM_ID names the 10-character
#     Apple team to sign it with. Signed, it uses Xcode's automatic signing
#     (Apple Development) with only the certificate and provisioning profile
#     already on this Mac: this script never passes -allowProvisioningUpdates, so
#     it never asks Apple to create or change anything, and a missing profile stops
#     the build. An unsigned archive installs on no device until it is signed.
#   - the simulator app is ad-hoc signed ("Sign to Run Locally"): no Apple account.
#
# As tools/build-mac.sh does for the desktop builds, this
#   1. imports the project and bakes the native static world (iOS loads the same
#      baked world as the desktop builds, through the prebuilt_native_world feature),
#   2. exports the "iOS Private" preset as an Xcode project in build/ios/xcode,
#      its pack stamped with this commit's build number and commit,
#   3. checks the pack holds only game files and carries that stamp
#      (game/tests/shared/build_content_audit.gd),
#   4. builds the device archive and/or the simulator app with xcodebuild, and
#      checks each app carries that same audited pack.
# It installs and launches nothing.
#
# The bake is tools/prebuild-static-world.sh native, which on a Mac renders on
# Forward+ with Metal through tools/godot (on the Mac's own screen: it opens a window).
set -euo pipefail
fail() { echo "FAIL: $*" >&2; exit 1; }
usage() { echo "Usage: tools/build-ios.sh [device|simulator|both]" >&2; exit 1; }
[ "$#" -le 1 ] || usage
case "${1:-device}" in
  both) targets="device simulator" ;;
  device|simulator) targets="$1" ;;
  *) usage ;;
esac

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "${root}"
[ "$(uname -s)" = Darwin ] || fail "iOS builds need macOS with Xcode"
command -v xcodebuild >/dev/null || fail "no xcodebuild: install Xcode and select it with xcode-select"
[ -n "${GODOT_BIN:-}" ] || fail "set GODOT_BIN to the Godot 4.7.2 macOS editor binary, such as /Applications/Godot.app/Contents/MacOS/Godot"
[ -x "${GODOT_BIN}" ] || fail "GODOT_BIN (${GODOT_BIN}) is not an executable"
export GODOT_BIN
godot_version="$("${GODOT_BIN}" --headless --version 2>/dev/null | tail -1)"
case "${godot_version}" in
  4.7.2.stable.*) ;;
  *) fail "GODOT_BIN is Godot \"${godot_version}\"; the project pins 4.7.2 stable" ;;
esac
# The iOS export template (ios.zip) is not looked for here: Godot's exporter
# looks for it where this editor keeps its templates.

team="${TI_IOS_TEAM_ID:-}"
if [ -n "${team}" ] && ! [[ "${team}" =~ ^[A-Z0-9]{10}$ ]]; then
  fail "TI_IOS_TEAM_ID (\"${team}\") is not a 10-character Apple team ID"
fi

# The simulator's architecture: arm64 on Apple Silicon (also from a Rosetta shell).
host_arch=x86_64
if [ "$(sysctl -n hw.optional.arm64 2>/dev/null || true)" = 1 ]; then host_arch=arm64; fi
# A device-only run never reads TI_IOS_SIMULATOR_LIB.
sim_lib=""
case " ${targets} " in *" simulator "*) sim_lib="${TI_IOS_SIMULATOR_LIB:-}" ;; esac
# Checks TI_IOS_SIMULATOR_LIB, when given, and sets sim_lib_archs. Run by the
# simulator step, after any device archive of this run; a simulator-only run also
# runs it before the bake, so a wrong library costs no bake.
check_simulator_lib() {
  [ -n "${sim_lib}" ] || return 0
  [ "${host_arch}" = arm64 ] || fail "TI_IOS_SIMULATOR_LIB adds an arm64 simulator library for an Apple Silicon Mac; this Mac's simulator runs ${host_arch}"
  case "${sim_lib}" in /*) ;; *) fail "TI_IOS_SIMULATOR_LIB (${sim_lib}) must be an absolute path" ;; esac
  [ -f "${sim_lib}" ] || fail "TI_IOS_SIMULATOR_LIB (${sim_lib}) is not a file"
  sim_lib_archs="$(lipo -archs "${sim_lib}")" || fail "lipo cannot read TI_IOS_SIMULATOR_LIB (${sim_lib})"
  printf '%s\n' ${sim_lib_archs} | grep -qx arm64 || fail "TI_IOS_SIMULATOR_LIB (${sim_lib}) holds ${sim_lib_archs}, not arm64"
  # Mach-O platform 7 is the iOS Simulator (2 would be a device library).
  sim_lib_platforms="$(otool -arch arm64 -l "${sim_lib}" | awk '$1 == "cmd" && $2 == "LC_BUILD_VERSION" {b = 1} b && $1 == "platform" {print $2; b = 0}' | sort -u | tr '\n' ' ')" \
    || fail "otool cannot read the arm64 objects of TI_IOS_SIMULATOR_LIB (${sim_lib})"
  case "${sim_lib_platforms}" in
    "7 "|"IOSSIMULATOR ") ;;
    *) fail "TI_IOS_SIMULATOR_LIB (${sim_lib})'s arm64 objects are for Mach-O platform(s) ${sim_lib_platforms:-none}, not the iOS Simulator's 7 alone" ;;
  esac
}
if [ "${targets}" = simulator ]; then check_simulator_lib; fi

if [ -n "$(git status --porcelain)" ]; then
  fail "commit or stash your changes first; the build is named after the commit"
fi
revision="$(git rev-parse HEAD)"
commit="$(git rev-parse --short HEAD)"
# The build the pause menu names: the export plugin stamps the pack with this
# commit's build number and commit, and the content audit checks the stamp
# (game/scripts/ui/build_stamp.gd).
TI_BUILD_NUMBER="$(tools/build-number "${revision}")"
TI_BUILD_COMMIT="${revision}"
export TI_BUILD_NUMBER TI_BUILD_COMMIT

out=build/ios
xcode_dir="${out}/xcode"
project="${xcode_dir}/treasure-island.xcodeproj"
derived="${out}/derived"
archive="${out}/treasure-island-${commit}.xcarchive"
simulator_app="${out}/treasure-island-simulator-${commit}.app"
baked=generated/native/static_world.scn
work="$(mktemp -d)"
trap 'rm -rf "${work}"; rm -f "${baked}"' EXIT
mkdir -p "${out}"
touch build/.gdignore

# Optional sounds, as tools/build-mac.sh: with TI_SFX_SOURCE set every sound in the
# catalog must get its takes; without one nothing is fetched and the build plays
# whatever the ignored game/resources/audio/sfx/ holds.
if [ -n "${TI_SFX_SOURCE:-}" ]; then
  tools/fetch-sfx --require-all
else
  takes="$(find game/resources/audio/sfx -maxdepth 1 -name '*.ogg' 2>/dev/null | wc -l | tr -d ' ')"
  echo "tools/build-ios.sh: no TI_SFX_SOURCE, no sounds fetched; game/resources/audio/sfx holds ${takes} takes"
fi
unset TI_SFX_GIT_TOKEN

# Godot can exit 0 after an error, so the import's and export's output is checked
# too, as tools/build-mac.sh checks the import's. The export's matters here: no
# launch check follows it, and the export plugin only reports a missing bake or stamp.
godot_errors='SCRIPT ERROR|Parse Error|Failed to load script|^ERROR'
run_godot() { # step name, then the command
  local log="${work}/$1.log" status=0
  shift
  "$@" >"${log}" 2>&1 || status=$?
  if [ "${status}" -ne 0 ] || grep -qE "${godot_errors}" "${log}"; then
    grep -E "${godot_errors}" "${log}" | head -20 || true
    echo "--- last 20 lines of the $(basename "${log}" .log) log:" >&2
    tail -20 "${log}" >&2
    fail "the $(basename "${log}" .log) exited ${status} or reported engine errors"
  fi
}
run_godot import tools/godot --headless --path . --import
tools/prebuild-static-world.sh native
if [ "$(git rev-parse HEAD)" != "${revision}" ] || [ -n "$(git status --porcelain)" ]; then
  fail "source changed during the import or static-world bake"
fi

# Only the requested targets' outputs are replaced: a device-only run keeps an
# earlier simulator app of this commit, and the other way round. DerivedData is
# made afresh; the Xcode project is refreshed in place (below).
rm -rf "${derived}"
for target in ${targets}; do
  case "${target}" in
    device) rm -rf "${archive}" ;;
    simulator) rm -rf "${simulator_app}" ;;
  esac
done
# Godot exports into a fresh staging folder, then its files replace the old
# export's in build/ios/xcode, keeping what Xcode added there: its user data,
# schemes and workspace settings (only project.pbxproj is replaced in the project).
staging="${out}/xcode-export"
rm -rf "${staging}"
mkdir -p "${staging}"
run_godot export tools/godot --headless --path . --export-release "iOS Private" "${staging}/treasure-island.xcodeproj"
staged_project="${staging}/treasure-island.xcodeproj"
[ -f "${staged_project}/project.pbxproj" ] || fail "the export wrote no ${staged_project}/project.pbxproj"

# Godot 4.7.2 refuses an empty App Store team ID even for a project-only export
# (editor_export_platform_apple_embedded.cpp:1675), so the preset's is the
# placeholder UNSIGNED00. The project Xcode opens gets a real team in its place:
# TI_IOS_TEAM_ID; else the one team already chosen in the previous project (the
# target's DEVELOPMENT_TEAM, then its TargetAttributes); else the one team of this
# Mac's valid Apple Development certificates (their subject's OU); else none, for
# Xcode to ask. This changes only what Xcode shows: the command-line builds below
# set signing themselves, and an unsigned one stays unsigned.
one_team() { # the single valid team ID on stdin, or nothing
  local teams
  teams="$(grep -E '^[A-Z0-9]{10}$' | grep -vx UNSIGNED00 | sort -u || true)"
  if [ "$(printf '%s\n' "${teams}" | grep -c .)" -eq 1 ]; then printf '%s' "${teams}"; fi
}
prior_team() {
  local pbx="${project}/project.pbxproj" team=""
  [ -f "${pbx}" ] || return 0
  team="$(sed -n 's/^[[:space:]]*DEVELOPMENT_TEAM = "\{0,1\}\([A-Z0-9]*\)"\{0,1\};$/\1/p' "${pbx}" | one_team)"
  [ -n "${team}" ] || team="$(sed -n 's/^[[:space:]]*DevelopmentTeam = "\{0,1\}\([A-Z0-9]*\)"\{0,1\};$/\1/p' "${pbx}" | one_team)"
  printf '%s' "${team}"
}
certificate_team() {
  local hash
  for hash in $(security find-identity -v -p codesigning 2>/dev/null | awk '/"Apple Development: /{print $2}'); do
    security find-certificate -a -Z -p -c "Apple Development:" 2>/dev/null \
      | awk -v h="${hash}" '/^SHA-1 hash:/ {on = ($3 == h)} on && /BEGIN CERTIFICATE/, /END CERTIFICATE/' \
      | openssl x509 -noout -subject 2>/dev/null \
      | sed -n 's/.*OU *= *\([A-Z0-9]\{10\}\).*/\1/p' || true
  done | one_team
}
xcode_team="${team}"
[ -n "${xcode_team}" ] || xcode_team="$(prior_team)"
[ -n "${xcode_team}" ] || xcode_team="$(certificate_team)"
sed -E -i '' "s/(DEVELOPMENT_TEAM|DevelopmentTeam) = \"?UNSIGNED00\"?;/\1 = \"${xcode_team}\";/" "${staged_project}/project.pbxproj"
! grep -q UNSIGNED00 "${staged_project}/project.pbxproj" || fail "${staged_project}/project.pbxproj still names the placeholder team UNSIGNED00"
echo "tools/build-ios.sh: Xcode project team: ${xcode_team:-none (Xcode asks)}"

if [ -d "${project}" ]; then
  find "${xcode_dir}" -mindepth 1 -maxdepth 1 ! -name treasure-island.xcodeproj -exec rm -rf {} +
else
  rm -rf "${xcode_dir}"
  mkdir -p "${project}"
fi
# Files of the export's project that Xcode's copy lacks, then the new project.pbxproj.
(cd "${staged_project}" && find . -type f) | while IFS= read -r file; do
  if [ ! -e "${project}/${file}" ]; then
    mkdir -p "$(dirname "${project}/${file}")"
    cp "${staged_project}/${file}" "${project}/${file}"
  fi
done
cp "${staged_project}/project.pbxproj" "${project}/project.pbxproj"
find "${staging}" -mindepth 1 -maxdepth 1 ! -name treasure-island.xcodeproj -exec mv {} "${xcode_dir}/" \;
rm -rf "${staging}"
pck="$(find "${xcode_dir}" -name '*.pck' -not -path '*.xcodeproj/*')"
[ "$(printf '%s\n' "${pck}" | grep -c .)" -eq 1 ] || fail "expected one .pck in ${xcode_dir}, found: ${pck:-none}"
# Run from an empty folder so Godot sees only the pack, not the source project.
(cd "${work}" && "${root}/tools/godot" --headless --main-pack "${root}/${pck}" --script res://game/tests/shared/build_content_audit.gd)

PB=/usr/libexec/PlistBuddy
# Readies the exported project's simulator slice of Godot's library for this Mac's
# simulator, or stops before the simulator's xcodebuild. Only the copy in build/ios/xcode
# changes: the installed templates and the device slice are never written.
prepare_simulator_slice() {
  local fw="${xcode_dir}/treasure-island.xcframework" plist i=0 sim="" count=0 id libpath slice archs listed a parts
  [ -d "${fw}" ] || fail "the export has no ${fw}; its frameworks: $(find "${xcode_dir}" -maxdepth 1 -name '*.xcframework' | tr '\n' ' ')"
  plist="${fw}/Info.plist"
  while "${PB}" -c "Print :AvailableLibraries:${i}:LibraryIdentifier" "${plist}" >/dev/null 2>&1; do
    if [ "$("${PB}" -c "Print :AvailableLibraries:${i}:SupportedPlatformVariant" "${plist}" 2>/dev/null || true)" = simulator ]; then
      sim="${i}"
      count=$((count + 1))
    fi
    i=$((i + 1))
  done
  [ "${count}" -eq 1 ] || fail "${plist} lists ${count} simulator libraries, not one"
  id="$("${PB}" -c "Print :AvailableLibraries:${sim}:LibraryIdentifier" "${plist}")"
  libpath="$("${PB}" -c "Print :AvailableLibraries:${sim}:LibraryPath" "${plist}")"
  slice="${fw}/${id}/${libpath}"
  [ -f "${slice}" ] && [ ! -L "${slice}" ] || fail "${slice} is not a plain file in the exported project"
  listed="$("${PB}" -c "Print :AvailableLibraries:${sim}:SupportedArchitectures" "${plist}" | sed -n 's/^ *\([A-Za-z0-9_]*\)$/\1/p' | tr '\n' ' ')"
  printf '%s\n' ${listed} | grep -qx "${host_arch}" || fail "${plist} lists the simulator slice ${id} for ${listed:-no architectures}, not ${host_arch}"
  archs="$(lipo -archs "${slice}")"
  if [ -n "${sim_lib}" ]; then
    # Keep every other architecture the slice holds; arm64 comes from TI_IOS_SIMULATOR_LIB.
    parts=()
    for a in ${archs}; do
      [ "${a}" = arm64 ] && continue
      if [ "${archs}" = "${a}" ]; then cp "${slice}" "${work}/sim-${a}.a"; else lipo "${slice}" -thin "${a}" -output "${work}/sim-${a}.a"; fi
      parts+=("${work}/sim-${a}.a")
    done
    if [ "${sim_lib_archs}" = arm64 ]; then cp "${sim_lib}" "${work}/sim-arm64.a"; else lipo "${sim_lib}" -thin arm64 -output "${work}/sim-arm64.a"; fi
    parts+=("${work}/sim-arm64.a")
    # A new file, so a link to anything outside the export can't be written through.
    rm -f "${slice}"
    if [ "${#parts[@]}" -eq 1 ]; then cp "${parts[0]}" "${slice}"; else lipo -create "${parts[@]}" -output "${slice}"; fi
    echo "tools/build-ios.sh: simulator slice ${id}: held ${archs}, now $(lipo -archs "${slice}") (arm64 from ${sim_lib})"
  fi
  lipo -archs "${slice}" | tr ' ' '\n' | grep -qx "${host_arch}" || fail "Godot's simulator library ${slice} holds ${archs} only, and this Mac's simulator runs ${host_arch}. Build Godot 4.7.2 stable's arm64 iOS Simulator library (scons -j8 platform=ios target=template_release simulator=yes arch=arm64 vulkan=no metal=no opengl3=yes debug_symbols=no lto=none) and run again with TI_IOS_SIMULATOR_LIB=/absolute/path/to/libgodot.a, or build only for a device: tools/build-ios.sh device"
}

# The one .app under $1, carrying the audited pack.
check_app() {
  local apps app app_pck
  apps="$(find "$1" -maxdepth 1 -name '*.app')"
  [ "$(printf '%s\n' "${apps}" | grep -c .)" -eq 1 ] || fail "expected one .app in $1, found: ${apps:-none}"
  app="${apps}"
  app_pck="$(find "${app}" -name '*.pck')"
  [ "$(printf '%s\n' "${app_pck}" | grep -c .)" -eq 1 ] || fail "expected one .pck in ${app}, found: ${app_pck:-none}"
  cmp -s "${pck}" "${app_pck}" || fail "${app_pck} is not the audited ${pck}"
  echo "${app}: $("${PB}" -c 'Print :CFBundleIdentifier' "${app}/Info.plist"), carries the audited pack"
  checked_app="${app}"
}
xcode=(-project "${project}" -scheme treasure-island -configuration Release -derivedDataPath "${derived}" -quiet)
results=()
for target in ${targets}; do
  case "${target}" in
    device)
      if [ -n "${team}" ]; then
        signing=(DEVELOPMENT_TEAM="${team}" CODE_SIGN_STYLE=Automatic CODE_SIGN_IDENTITY="Apple Development" PROVISIONING_PROFILE_SPECIFIER= PROVISIONING_PROFILE=)
      else
        signing=(CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY= DEVELOPMENT_TEAM=)
      fi
      xcodebuild "${xcode[@]}" -sdk iphoneos -destination 'generic/platform=iOS' \
        -archivePath "${archive}" archive "${signing[@]}"
      check_app "${archive}/Products/Applications"
      if [ -n "${team}" ]; then
        codesign --verify --deep --strict "${checked_app}"
        results+=("${archive} (signed, team ${team})")
      else
        results+=("${archive} (unsigned)")
      fi
      ;;
    simulator)
      # A device archive made earlier in this run stays whatever happens here; after a
      # simulator failure, run tools/build-ios.sh simulator alone.
      check_simulator_lib
      prepare_simulator_slice
      xcodebuild "${xcode[@]}" -sdk iphonesimulator -destination 'generic/platform=iOS Simulator' build \
        ARCHS="${host_arch}" VALID_ARCHS="${host_arch}" ONLY_ACTIVE_ARCH=NO EXCLUDED_ARCHS= \
        CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- DEVELOPMENT_TEAM= PROVISIONING_PROFILE_SPECIFIER= PROVISIONING_PROFILE=
      check_app "${derived}/Build/Products/Release-iphonesimulator"
      exe_archs="$(lipo -archs "${checked_app}/$("${PB}" -c 'Print :CFBundleExecutable' "${checked_app}/Info.plist")")"
      [ "${exe_archs}" = "${host_arch}" ] || fail "the simulator app's executable is ${exe_archs}, not ${host_arch}"
      codesign --verify --deep --strict "${checked_app}"
      ditto "${checked_app}" "${simulator_app}"
      results+=("${simulator_app} (ad-hoc signed)")
      ;;
  esac
done
printf 'PASS: build %s (%s): %s\n' "${TI_BUILD_NUMBER}" "${commit}" "$(printf '%s; ' "${results[@]}")"
