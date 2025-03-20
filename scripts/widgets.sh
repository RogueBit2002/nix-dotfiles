#!/usr/bin/env bash

#TODO: Only quit and run our own widgets (currently only "bar")
if [[ $(ags list) ]]; then ags quit; fi

ags run & disown