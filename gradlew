#!/usr/bin/env sh
set -eu
GRADLE_VERSION=8.13
BASE="${GRADLE_USER_HOME:-$HOME/.gradle}/wicketverse"
GRADLE_HOME="$BASE/gradle-$GRADLE_VERSION"
if [ ! -x "$GRADLE_HOME/bin/gradle" ]; then
  mkdir -p "$BASE"
  ARCHIVE="$BASE/gradle-$GRADLE_VERSION-bin.zip"
  echo "WicketVerse needs Gradle $GRADLE_VERSION. Downloading the pinned distribution..."
  if command -v curl >/dev/null 2>&1; then
    curl -fL "https://services.gradle.org/distributions/gradle-$GRADLE_VERSION-bin.zip" -o "$ARCHIVE"
  else
    echo "curl is required to bootstrap Gradle." >&2
    exit 1
  fi
  unzip -oq "$ARCHIVE" -d "$BASE"
fi
exec "$GRADLE_HOME/bin/gradle" "$@"
