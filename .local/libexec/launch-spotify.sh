#!/bin/bash

if not test -d "$XDG_CACHE_HOME/spotify"
then
    cp -r "$XDG_CONFIG_HOME/spotify/cache" "$XDG_CACHE_HOME/spotify"
fi

spotify "$@"
