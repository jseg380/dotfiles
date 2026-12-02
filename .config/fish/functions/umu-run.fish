function umu-run --wraps umu-run --description "umu-run with predefined env variables"
    # Store the previous WINEPREFIX before using the custom one
    set old_wineprefix "$WINEPREFIX"

    # Set umu-run environment variables, see umu(1) or
    # https://github.com/Open-Wine-Components/umu-launcher/blob/main/docs/umu.1.scd
    set -gx WINEPREFIX "$HOME/Projects/Games/WineGamePrefix"
    set -gx PROTONPATH "GE-Proton10-4"
    set -gx WINEARCH "win64"

    command umu-run $argv

    # Restore previuos value of WINEPREFIX
    set -gx WINEPREFIX "$old_wineprefix"

    # Restore variables that are unset by default
    set -eg PROTONPATH
    set -eg WINEARCH
end
