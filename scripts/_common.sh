#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

_dart() {
    ynh_exec_as_app HOME="$install_dir" PUB_CACHE="$install_dir/.pub-cache" "$install_dir/dart-sdk/bin/dart" "$@"
}

# Build the executables from the sources in $install_dir/src
_build_app() {
    mkdir -p "$install_dir/bin"
    chown "$app:$app" "$install_dir/bin"
    pushd "$install_dir/src"
        _dart pub get
        _dart compile exe bin/server.dart -o "$install_dir/bin/server"
        _dart compile exe bin/invite_admin.dart -o "$install_dir/bin/invite_admin"
    popd
}

# The checks run `dart pub get --offline` on copies of the data repository:
# its dependencies must already be in the cache. Needs the app's clone of the
# data repository, made by the app on its first start.
_fill_pub_cache() {
    local tmp_dir
    tmp_dir=$(mktemp -d)
    ynh_exec_as_app git --git-dir="$data_dir/depot.git" archive HEAD pubspec.yaml | tar -x -C "$tmp_dir"
    chown -R "$app:$app" "$tmp_dir"
    pushd "$tmp_dir"
        _dart pub get
    popd
    ynh_safe_rm "$tmp_dir"
}

# The GitHub token is optional: its file is only declared when it exists.
_add_env_config() {
    if [ -s "$data_dir/github_token" ]; then
        github_token_file="$data_dir/github_token"
    else
        github_token_file=""
    fi
    ynh_config_add --jinja --template="env.j2" --destination="$install_dir/.env"
    chmod 400 "$install_dir/.env"
    chown "$app:$app" "$install_dir/.env"
}
