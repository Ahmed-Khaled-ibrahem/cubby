#!/bin/bash
# Creates the key that signs Android releases, and android/key.properties, which
# tells Gradle where it is. Neither goes into git. Run it once.
set -euo pipefail
cd "$(dirname "$0")/../.."
key="$HOME/cubby-upload-key.jks"
properties="android/key.properties"

for file in "$key" "$properties"; do
  if [ -e "$file" ]; then
    echo "$file already exists, so nothing was changed."
    exit 1
  fi
done

# Java comes with Android Studio if it isn't installed separately.
if ! keytool -help >/dev/null 2>&1; then
  export PATH="/Applications/Android Studio.app/Contents/jbr/Contents/Home/bin:$PATH"
fi

read -rsp "Choose a password (at least 6 characters, no backslash): " password; echo
read -rsp "Type it again: " again; echo
[ "$password" = "$again" ] || { echo "The passwords differ."; exit 1; }

export KEY_PASSWORD="$password"
keytool -genkeypair -keystore "$key" -alias upload -storetype PKCS12 \
  -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Cubby" \
  -storepass:env KEY_PASSWORD -keypass:env KEY_PASSWORD

umask 077
printf 'storeFile=%s\nstorePassword=%s\nkeyAlias=upload\nkeyPassword=%s\n' \
  "$key" "$password" "$password" > "$properties"
chmod 600 "$key"
echo "Done. Back up $key and the password somewhere safe, such as a password manager."
