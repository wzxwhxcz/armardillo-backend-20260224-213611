#!/usr/bin/env sh
set -eu

APP_HOME="/opt/armadillo"
SEED_DIR="$APP_HOME/app-data-seed"
DATA_DIR="${ARM_DATA_DIR:-/app/data}"
RSA_DIR="$DATA_DIR/res/static/rsa"

copy_if_missing() {
  src="$1"
  dst="$2"
  if [ ! -e "$dst" ]; then
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
  fi
}

write_env_if_set() {
  var_name="$1"
  file_path="$2"
  val="$(printenv "$var_name" 2>/dev/null || true)"
  if [ -n "$val" ]; then
    printf "%s" "$val" > "$file_path"
  fi
}

gen_rsa_pair() {
  prefix="$1"
  tmp_dir="$(mktemp -d)"
  openssl genrsa -out "$tmp_dir/private.pem" 1024 >/dev/null 2>&1
  openssl pkcs8 -topk8 -inform PEM -in "$tmp_dir/private.pem" -outform DER -nocrypt -out "$tmp_dir/private.der" >/dev/null 2>&1
  openssl rsa -in "$tmp_dir/private.pem" -pubout -outform DER -out "$tmp_dir/public.der" >/dev/null 2>&1
  base64 "$tmp_dir/private.der" | tr -d '\n' > "$RSA_DIR/${prefix}_private.txt"
  base64 "$tmp_dir/public.der" | tr -d '\n' > "$RSA_DIR/${prefix}_public.txt"
  rm -rf "$tmp_dir"
}

mkdir -p \
  "$DATA_DIR/config/handle" \
  "$DATA_DIR/language" \
  "$DATA_DIR/res/static/rsa" \
  "$DATA_DIR/res/icon" \
  "$DATA_DIR/cache" \
  "$DATA_DIR/task" \
  "$DATA_DIR/tmp" \
  "$DATA_DIR/plugin"

copy_if_missing "$SEED_DIR/config/config.properties" "$DATA_DIR/config/config.properties"
copy_if_missing "$SEED_DIR/config/default.help" "$DATA_DIR/config/default.help"
copy_if_missing "$SEED_DIR/config/china.help" "$DATA_DIR/config/china.help"
copy_if_missing "$SEED_DIR/config/russia.help" "$DATA_DIR/config/russia.help"
copy_if_missing "$SEED_DIR/config/handle/default.json" "$DATA_DIR/config/handle/default.json"
copy_if_missing "$SEED_DIR/config/handle/china.json" "$DATA_DIR/config/handle/china.json"
copy_if_missing "$SEED_DIR/config/handle/russia.json" "$DATA_DIR/config/handle/russia.json"

copy_if_missing "$SEED_DIR/language/default.properties" "$DATA_DIR/language/default.properties"
copy_if_missing "$SEED_DIR/language/zh.properties" "$DATA_DIR/language/zh.properties"
copy_if_missing "$SEED_DIR/language/ru.properties" "$DATA_DIR/language/ru.properties"

copy_if_missing "$APP_HOME/framework.jar" "$DATA_DIR/res/static/framework.jar"

if [ -d "$APP_HOME/plugins" ]; then
  for plugin_jar in "$APP_HOME"/plugins/*.jar; do
    [ -f "$plugin_jar" ] || continue
    copy_if_missing "$plugin_jar" "$DATA_DIR/plugin/$(basename "$plugin_jar")"
  done
fi

write_env_if_set ARM_RSA_EN_PRIVATE_B64 "$RSA_DIR/en_private.txt"
write_env_if_set ARM_RSA_EN_PUBLIC_B64 "$RSA_DIR/en_public.txt"
write_env_if_set ARM_RSA_SIGN_PRIVATE_B64 "$RSA_DIR/sign_private.txt"
write_env_if_set ARM_RSA_SIGN_PUBLIC_B64 "$RSA_DIR/sign_public.txt"

if [ ! -s "$RSA_DIR/en_private.txt" ] || [ ! -s "$RSA_DIR/en_public.txt" ]; then
  echo "Generating rsa/en_* keypair ..."
  gen_rsa_pair "en"
fi

if [ ! -s "$RSA_DIR/sign_private.txt" ] || [ ! -s "$RSA_DIR/sign_public.txt" ]; then
  echo "Generating rsa/sign_* keypair ..."
  gen_rsa_pair "sign"
fi

ARM_PROFILE_VAL="${ARM_PROFILE:-docker}"
HTTP_PORT="${ARM_HTTP_PORT:-8000}"
TCP_START="${ARM_TCP_START:-8080}"
TCP_END="${ARM_TCP_END:-8080}"
SHELL_PORT="${ARM_SHELL_PORT:-15000}"
XPOSED_PORT="${ARM_XPOSED_PORT:-16000}"
IO_THREADS="${ARM_IO_THREADS:-256}"

echo "Starting Armadillo profile=$ARM_PROFILE_VAL data_dir=$DATA_DIR"
exec java ${JAVA_OPTS:-} \
  -Dproject.dir="$DATA_DIR" \
  -Darm.profile="$ARM_PROFILE_VAL" \
  -jar "$APP_HOME/Ultima.jar" \
  -http "$HTTP_PORT" \
  -sp "$TCP_START" \
  -ep "$TCP_END" \
  -s "$SHELL_PORT" \
  -x "$XPOSED_PORT" \
  -io "$IO_THREADS"
