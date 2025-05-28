#!/bin/bash

if pgrep -i slack > /dev/null 2>&1
then
    firefox -P Wazuh "$@"
else
    firefox "$@"
fi
