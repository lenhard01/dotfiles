#!/bin/bash

bar="▁▂▃▄▅▆▇█"
dict="s/;//g"

bar_length=${#bar}

for ((i = 0; i < bar_length; i++)); do
    dict+=";s/$i/${bar:$i:1}/g"
done

config_file="/tmp/bar_cava_config"
cat >"$config_file" <<EOF
[general]
framerate = 60
autosens = 1
bars = 12
sensitivity = 100
lower_cutoff_freq = 50
higher_cutoff_freq = 10000

[input]
method = pulse
source = auto

[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
channels = stereo
mono_option = average
reverse = 0
show_idle_bar_heads = 1
waveform = 0

[smoothing]
monstercat = 1
waves = 0
noise_reduction = 55

[eq]
1 = 1
2 = 1
3 = 1
4 = 1
5 = 1
EOF

pkill -f "cava -p $config_file"

cava -p "$config_file" | sed -u "$dict"
